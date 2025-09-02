import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:test_app/views/home_page.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName:".env");
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        textTheme: TextTheme(
          headlineLarge: TextStyle(
            fontSize: 75,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).primaryColor,
          ),
          headlineMedium: TextStyle(
             fontSize: 30, 
             color: Theme.of(context).primaryColorDark
          ),
          headlineSmall: TextStyle(
            fontSize: 20,
            fontStyle: FontStyle.italic
          )
        )
        ),
      home: HomePage(),
    );
  }
}

