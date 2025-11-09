import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'views/validate_view.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'QR Code Validator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: ValidateView(),
      debugShowCheckedModeBanner: false,
    );
  }
}