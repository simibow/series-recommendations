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
  bool _hasNavigated = false; // Flag to track if we've already navigated

void checkHour() {
  DateTime now = DateTime.now(); // Define the current time

  if (now.hour >= 19 && !_hasNavigated) { // If the hour is 19 or later and we aren't in the page
    _hasNavigated = true;
      // Display the new window if it is after 19:00
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const WindowGettingDark()),
      );
    }
}

void checkHourTimer() {
  _timer = Timer.periodic(Duration(minutes:1), (timer) {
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

  // UI design of the homepage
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
          child: Column(
            children: [
              // Top Container
              Container(
                
                height: 150,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFDEECFB), Color(0xFFF1F2B5)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30), // Rounded bottom left corner
                    bottomRight: Radius.circular(30), // Rounded bottom right corner
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26, 
                      offset: Offset(0, 3), 
                      blurRadius: 10, // Shadow blur effect
                      spreadRadius: 1, 
                    ),
                  ],
                ),
                child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center, // Centers the texts inside the Column

                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(50.0),
                          child: Image.asset(
                            "assets/random.avif",
                            width: 100,
                            height: 100,
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center, // Centers the texts inside the Column
                          children: [
                            Text(
                              'John',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontSize: 20,
                              ),
                            ),
                            Text(
                              '@johnhotcool',
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 30), 

              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    ElevatedButton(
                      
                      style: ElevatedButton.styleFrom(
                        side: BorderSide(color: Colors.black, width: 0.5),
                        backgroundColor: Color(0xFFFFFCA1),
                        elevation: 4
                      ),
                      onPressed: () {
                      },
                      child: Text('All Content', style: TextStyle(color: Colors.black, fontSize: 20),),
                    ),
                    SizedBox(height: 30), 

                  ],
                ),
              ),

              // Expanded widget to take remaining space
            Expanded(
              child: Container(
                width: MediaQuery.of(context).size.width,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      
                      SizedBox(height: 10), 
                    ],
                  ),
                ),
              ),
            ),

              Container(
                height: 380,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: Color(0XFF3B4AEE).withOpacity(0.3),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(60), // Rounded bottom left corner
                    topRight: Radius.circular(60), // Rounded bottom right corner
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0XFF3B4AEE).withOpacity(0.6), 
                      offset: Offset(3, 5), 
                      blurRadius: 3, // Shadow blur effect
                      spreadRadius: 15, 
                    ),
                  ],
                ),
                child: Column(
                  children: [

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        TextButton(onPressed: (){}, child: 
                          Text('Decide what to watch',
                          style: TextStyle(color: Colors.white,
                          fontSize: 18),
                          )),
                        TextButton(onPressed: (){}, child: 
                          Text('Watched',
                          style: TextStyle(color: Colors.white,
                          fontSize: 18),
                          ))
                      ],
                    ),

                    Container(
                      child: Row(
                        children: [
                          Column(
                            children: [
                              Text('Recommendation Test'),
                              Text('Let [character/assistant name] help you decide what to watch next!')
                            ],
                          )
                        ],
                      ),
                    )

                    
                  ],
                ),
              ),


            ],
          ),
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
                      child: Text('It’s getting dark.. I suggest you watch something relaxing to unwind..',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                        
                      ),),
                    ),
                    
                    Padding(
                      padding: const EdgeInsets.only(top:30.0, bottom: 40.0),
                      child: Text('Here are some options for relaxing and chill feel good movies..',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w300,
                        fontSize: 17,
                        
                      ),),
                    ),

                    SingleChildScrollView(
                    scrollDirection: Axis.horizontal, // Scroll the movies horizontally
                    child: 
                      Padding(
                        padding: const EdgeInsets.only(left:20.0, right: 20.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Space the images evenly
                          
                          children: [
                          Padding(
                            padding: const EdgeInsets.only(right:8.0),
                            child: ClipRRect( 
                              borderRadius: BorderRadius.circular(20.0),
                              child: Image.asset(
                                "assets/title6.jpg",
                                height: 200,
                                width: 150,
                                fit: BoxFit.cover,
                            ),
                                                    ),
                          ),      
                          Padding(
                            padding: const EdgeInsets.only(right:8.0),
                            child: ClipRRect( 
                              borderRadius: BorderRadius.circular(20.0),
                              child: Image.asset(
                                "assets/title7.jpg",
                                height: 200,
                                width: 150,
                                fit: BoxFit.cover,
                            ),
                                                    ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right:8.0),
                            child: ClipRRect( 
                              borderRadius: BorderRadius.circular(20.0),
                              child: Image.asset(
                                "assets/title8.png",
                                height: 200,
                                width: 150,
                                fit: BoxFit.cover,
                            ),
                                                    ),
                          ),   
                          Padding(
                            padding: const EdgeInsets.only(right:8.0),
                            child: ClipRRect( 
                              borderRadius: BorderRadius.circular(20.0),
                              child: Image.asset(
                                "assets/title9.jpg",
                                height: 200,
                                width: 150,
                                fit: BoxFit.cover,
                            ),
                                                    ),
                          ),                  
                          Padding(
                            padding: const EdgeInsets.only(right:8.0),
                            child: ClipRRect( 
                              borderRadius: BorderRadius.circular(20.0),
                              child: Image.asset(
                                "assets/title10.jpg",
                                height: 200,
                                width: 150,
                                fit: BoxFit.cover,
                            ),
                                                    ),
                          ),                  
                                        ],),
                      ),
                  ),

                    Padding(
                    padding: const EdgeInsets.only(bottom:20.0, top: 50.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Center the buttons 
                    
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            side: BorderSide(width: 0.5, color: Colors.black), 
                            backgroundColor: Color(0xFFFFFCA1)),
                          onPressed: () {},
                          
                        child: Text('Regenerate ideas', style: TextStyle(color: Colors.black),)),
                        
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(                  
                            side: BorderSide(width: 0.5, color: Colors.black), 
                            backgroundColor: Color(0xFF3B4AEE )),
                          onPressed: () {
                          // Navigator.push(
                          //   context, MaterialPageRoute(
                          //     builder: (context) => WheelResult()));
                        }, 
                        child: Text('Open homepage', style: TextStyle(color: Colors.white,),)),
                      ],
                    ),
                  ),
                  
          ],)
        ),
      ),
    );
  }
}

