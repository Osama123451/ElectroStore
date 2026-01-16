import 'package:electro_world/MyStorePage.dart';
import 'package:electro_world/constants.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primaryColor: kprimaryColor, hintColor: kprimaryColor),

      home: MyStorePage(),
    );
  }
}
