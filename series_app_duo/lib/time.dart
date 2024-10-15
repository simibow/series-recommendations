import 'package:flutter/material.dart';
import 'dart:async';
import 'main.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';


// This widget will display if it's evening to reccommend more relaxing/evening movies.

class MyTimeOfDay extends StatefulWidget {
  const MyTimeOfDay({super.key});

  @override
  State<MyTimeOfDay> createState() => _MyTimeOfDayState();
}

class _MyTimeOfDayState extends State<MyTimeOfDay> {

   Timer? _timer;

void checkHour() {
  DateTime now = DateTime.now(); // Define the current time

  if (now.hour >= 8) { // If the hour is 19 or later
      // Display the new window if it is after 19:00
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const WindowGettingDark()),
      );
    }
}

void checkHourTimer() {
  _timer = Timer.periodic(Duration(seconds:5), (timer) {
    checkHour(); // Check every minute and perform the action
  });
}

  @override
  void initState() {
    super.initState();
    checkHourTimer();
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancel the timer when the widget is disposed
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
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top:40.0,),
                      child: Text('HOMESCREEN',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                        
                      ),),
                    ),

                  
          ],)
        ),
      ),
    );
  }
}

class WindowGettingDark extends StatelessWidget {
  const WindowGettingDark({super.key});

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
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top:40.0,),
                      child: Text('It is getting dark',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                        
                      ),),
                    ),

                  
          ],)
        ),
      ),
    );
  }
}

