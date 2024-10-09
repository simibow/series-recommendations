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
                    Text('Hi Alex, it seems that you haven’t been active today..',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                      
                    ),),

                    Text('Your step count indicates you haven’t left the house today.. Would you like to watch something to boost your energy?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400
                    ),),
                    
                    Text('Here are some options', 
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18
                    ),),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal, // Scroll the movies horizontally
                    child: 
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Space the images evenly
                        
                        children: [
                        ClipRRect( 
                          borderRadius: BorderRadius.circular(20.0),
                          child: Image.asset(
                            "assets/200w.gif",
                            height: 150,
                            width: 150,
                            fit: BoxFit.cover,
                        ),
                      ),                  
                        ClipRRect( 
                          borderRadius: BorderRadius.circular(20.0),
                          child: Image.asset(
                            "assets/200w.gif",
                            height: 150,
                            width: 150,
                            fit: BoxFit.cover,
                        ),
                      ),                  
                        ClipRRect( 
                          borderRadius: BorderRadius.circular(20.0),
                          child: Image.asset(
                            "assets/200w.gif",
                            height: 150,
                            width: 150,
                            fit: BoxFit.cover,
                        ),
                      ),                  
                        ClipRRect( 
                          borderRadius: BorderRadius.circular(20.0),
                          child: Image.asset(
                            "assets/200w.gif",
                            height: 150,
                            width: 150,
                            fit: BoxFit.cover,
                        ),
                      ),                  
                                      ],),
                    
                  ),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      side: BorderSide(width: 0.5, color: Colors.black), 
                      elevation: 3,
                      backgroundColor: Color(0xFFFFFCA1)),
                    onPressed: (){}, 
                    child: 
                      Text('No, I want to browse myself', 
                      style: TextStyle(
                        color: Colors.black,
                      ),))
          ],)
        ),
      ),
    );
  }
}

