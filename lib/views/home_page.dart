import 'package:flutter/material.dart';
import 'package:test_app/models/apiResponse.dart';
import 'package:test_app/models/geo_position.dart';
import 'package:test_app/services/apiService.dart';
import 'package:test_app/services/dataService.dart';
import 'package:test_app/services/locationService.dart';
import 'package:test_app/views/addCityButton.dart';
import 'package:test_app/views/addCityView.dart';
import 'package:test_app/views/forcastVIew.dart';
import 'package:test_app/views/myDrawer.dart';
import 'package:test_app/views/noDataView.dart';

class HomePage extends StatefulWidget{

  const HomePage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState(){
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage>{
  GeoPosition? userPosition;
  ApiResponse? apiResponse;
  List<String> cities = [];
  GeoPosition? positionTocall;
  OverlayEntry? _overlayEntry;

  @override
  void initState(){
    getUserLocation();
    updateCities();
    super.initState();
  }

  //show add city form as modal
  void _showAddCityOverlay(){
    _overlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: _removeOverlay,
              child: Container(color: Colors.blue.withOpacity(0.2),),
            )
          ),

          AddCityView(onAddCity: onAddCity, onClose: _removeOverlay)
        ],
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }


  // Build the main UI
  @override
  Widget build(BuildContext context){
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
      body: Stack(
        children: [
          Column(
          children: [
            Expanded(
              child: (
                apiResponse == null)
                ? Nodataview() 
                : Forcastview(response: apiResponse!)
            ),
          ],
        ),
        AddCityButton(onPressed: _showAddCityOverlay),
        ],    
      )
    );
  }



  // Get user location
  getUserLocation() async{
    final loc = await Locationservice().getCity();
    if (loc !=null){
      setState(() {
        userPosition = loc;
        positionTocall = loc;
      });
      callApi();
    }
  }

  // remove the overlay
  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  //call api
  callApi() async{
    if(positionTocall ==null) return;
    apiResponse = await Apiservice().callApi(positionTocall!);
    setState(() {
    });
  }

  //remove keyboard
  removeKeboard(){
    FocusScope.of(context).requestFocus(FocusNode());
  }

  // Handle drawer item tap
  onTap(String string) async{
    Navigator.of(context).pop();
    removeKeboard();
    if(string == userPosition?.city){
      positionTocall = userPosition;

      callApi();
    } else {
      positionTocall = await Locationservice().getCoordFromCity(string);
      callApi();
    }

  }

  // Handle add city
  onAddCity(String string) async{
    await Dataservice().addCity(string);
     await updateCities();
     setState(() {
       
     });
  }

  //remove city
  removeCity(String string) async{
    Dataservice().removeCity(string).then((onSucces) => updateCities());
    removeKeboard();
  }

  //update cities
  updateCities() async{
    cities = await Dataservice().getCities();
    setState(() {});
  }
}