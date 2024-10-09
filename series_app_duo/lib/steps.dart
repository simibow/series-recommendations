import 'package:flutter/material.dart';
import 'dart:async';
import 'main.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';


// This widget uses the pedometer package to see how active the user was that day and displays movies to motivate them in case
// they haven't moved much.

class MyPhysicalActivity extends StatefulWidget {
  const MyPhysicalActivity({super.key});

  @override
  State<MyPhysicalActivity> createState() => _MyPhysicalActivityState();
}

class _MyPhysicalActivityState extends State<MyPhysicalActivity> {
  

  @override
  void dispose() {
    super.dispose();
  }

  // UI design
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFDEECFB), Color(0xFFF1F2B5)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: 
                ClipRRect( // Gif with rounded borders
                  borderRadius: BorderRadius.circular(20.0),
                  child: Image.asset(
                    "assets/200w.gif",
                    height: 150,
                    width: 150,
                    fit: BoxFit.cover,
                  ),
                ),
            ),
        ),
      );
  }
}

