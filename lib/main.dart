import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:responsive_app/pages/home.dart';

void main()=>runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Responsive App',
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        textTheme: TextTheme(bodyMedium: TextStyle(fontSize: 24))
      ),
      home: HomePage(),
    );
  }
}

//DEVICE PREVIEW 
/* 
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  DevicePreview(
    enabled: !kReleaseMode,builder: (context) =>  MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Responsive App',
       useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        textTheme: TextTheme(bodyMedium: TextStyle(fontSize: 24))
      ),
      home: HomePage(),
    ));
  }
} */