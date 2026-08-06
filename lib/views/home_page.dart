import 'package:flutter/material.dart';
import 'package:cloudify/models/apiResponse.dart';
import 'package:cloudify/models/geo_position.dart';
import 'package:cloudify/services/apiService.dart';
import 'package:cloudify/services/dataService.dart';
import 'package:cloudify/services/locationService.dart';
import 'package:cloudify/views/addCityButton.dart';
import 'package:cloudify/views/addCityView.dart';
import 'package:cloudify/views/forcastVIew.dart';
import 'package:cloudify/views/myDrawer.dart';
import 'package:cloudify/views/noDataView.dart';
import 'package:permission_handler/permission_handler.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {
  GeoPosition? userPosition;
  ApiResponse? apiResponse;
  List<String> cities = [];
  GeoPosition? positionTocall;
  OverlayEntry? _overlayEntry;
  bool _isLoading = true;
  bool _permissionDeniedForever = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Attendre que le premier frame soit rendu avant de demander la permission
    // Sinon l'activité Android n'est pas encore focusée et le dialog ne s'affiche pas
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getUserLocation();
    });
    updateCities();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Auto-retry quand l'utilisateur revient dans l'app (ex: après avoir accordé la permission dans les paramètres)
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed &&
        apiResponse == null &&
        !_isLoading) {
      getUserLocation();
    }
  }

  //show add city form as modal
  void _showAddCityOverlay() {
    _overlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: _removeOverlay,
              child: Container(color: Colors.blue.withOpacity(0.2)),
            ),
          ),
          AddCityView(onAddCity: onAddCity, onClose: _removeOverlay),
        ],
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  // Build the main UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(positionTocall?.city ?? "Cloudify"),
        backgroundColor: Colors.lightBlueAccent,
        centerTitle: true,
      ),
      drawer: Mydrawer(
        myPosition: userPosition,
        cities: cities,
        onTap: onTap,
        onDelete: removeCity,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: _isLoading
                      ? const Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircularProgressIndicator(),
                              SizedBox(height: 16),
                              Text("Récupération de votre position..."),
                            ],
                          ),
                        )
                      : (apiResponse == null)
                          ? Nodataview(
                              onRetry: getUserLocation,
                              onOpenSettings: _permissionDeniedForever
                                  ? () => openAppSettings()
                                  : null,
                            )
                          : RefreshIndicator(
                              onRefresh: () async => await callApi(),
                              child: Forcastview(response: apiResponse!),
                            ),
                ),
              ],
            ),
            if (!_isLoading) AddCityButton(onPressed: _showAddCityOverlay),
          ],
        ),
      ),
    );
  }

  // Get user location
  getUserLocation() async {
    try {
      setState(() {
        _isLoading = true;
        _permissionDeniedForever = false;
      });
      final loc = await Locationservice().getCity();
      if (loc != null) {
        setState(() {
          userPosition = loc;
          positionTocall = loc;
        });
        await callApi();
      } else {
        setState(() {
          _isLoading = false;
        });
      }
    } on LocationPermissionPermanentlyDeniedException {
      // Permission bloquée → afficher le bouton "Ouvrir les paramètres"
      setState(() {
        _permissionDeniedForever = true;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      print("Erreur getUserLocation : $e");
    }
  }

  // remove the overlay
  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  //call api
  callApi() async {
    if (positionTocall == null) return;
    try {
      apiResponse = await Apiservice().callApi(positionTocall!);
    } catch (e) {
      print("Erreur callApi : $e");
    }
    setState(() {
      _isLoading = false;
    });
  }

  //remove keyboard
  removeKeboard() {
    FocusScope.of(context).requestFocus(FocusNode());
  }

  // Handle drawer item tap
  onTap(String string) async {
    Navigator.of(context).pop();
    removeKeboard();
    if (string == userPosition?.city) {
      positionTocall = userPosition;
      callApi();
    } else {
      positionTocall = await Locationservice().getCoordFromCity(string);
      callApi();
    }
  }

  // Handle add city
  onAddCity(String string) async {
    await Dataservice().addCity(string);
    await updateCities();
    setState(() {});
  }

  //remove city
  removeCity(String string) async {
    Dataservice().removeCity(string).then((onSucces) => updateCities());
    removeKeboard();
  }

  //update cities
  updateCities() async {
    cities = await Dataservice().getCities();
    setState(() {});
  }
}
