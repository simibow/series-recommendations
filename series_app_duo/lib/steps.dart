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
  late Stream<StepCount> _stepCountStream;
  int _steps = 0; // Holds value of steps since last reboot, initially it's nothing
  int _stepsToday = 0; // Steps of just today
  int _stepsAtStartOfDay = 0; // For measuring todays steps
  DateTime _currentDay = DateTime.now(); // Holds todays date and then can compare it with next date

  @override
  void initState() {
    super.initState();
    initPlatformState(); // Permission checks
    _startDailyCheck();
  }

  void onStepCount(StepCount event) { // Whenever new data is available (new steps are measured) it updates the UI

    DateTime now = DateTime.now(); // Define the current time
    print(_steps); // prints only the number of steps
    print(_stepsToday); // prints only the number of steps from today
     
    setState(() {
      _steps = event.steps;
      
      
      // assessActivity(); TEST


      if (_currentDay.day != DateTime.now().day) {
        // New day detected, reset daily steps
        resetSteps(DateTime.now());
      } else {
        // Calculate today's steps
        _stepsToday = event.steps - _stepsAtStartOfDay; 
      }
      }
    );
  }

  void onStepCountError(error) { //Currently I am not using the error messages
    print('onStepCountError: $error');
    setState(() {
      // _steps = 'Step Count not available'; // In case it's not working/no permission etc. it displays this message
    });
  }

Future<bool> _checkActivityRecognitionPermission() async {
    bool granted = await Permission.activityRecognition.isGranted; // Checks whether permission was given by user and if not then requests it
    if (!granted) {
      granted = await Permission.activityRecognition.request() == PermissionStatus.granted;
    }
    return granted;
  }

  Future<void> initPlatformState() async {
    bool granted = await _checkActivityRecognitionPermission();
    if (!granted) {
      print('We didn’t receive permission'); // tell user, the app will not work
      return;
    }
    _stepCountStream = Pedometer.stepCountStream; // If permission granted then listen for steps
    _stepCountStream.listen(onStepCount).onError(onStepCountError);

    if (!mounted) return;
  }

// Track if it's a new day already

void _startDailyCheck() {
  Timer.periodic(Duration(minutes: 1), (timer) { // Every minute check if the current day is same as the one stored in the variable
      DateTime now = DateTime.now();
      if (now.day != _currentDay.day) {
        _currentDay = now; // Update the current day
        resetSteps(now); // Reset the steps
      }
    });
  }

void resetSteps(DateTime now) {
  _stepsAtStartOfDay = _steps; // Save the current step count as the start of the new day
  _stepsToday = 0; // Start from 0 for each day
}

// The function that will display the alert in case the user wasn't very active today. Let's put 200 as "lazy day"
void assessActivity() {
  DateTime now = DateTime.now(); // Get the current date and time

  if (_stepsToday < 200 && now.hour >= 17) { // Fulfill both conditions (only 200 steps and past 5pm)
    print('You have been not so active today.');
  }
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
                      child: Text('Hi Alex, it seems that you haven’t been active today..',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                        
                      ),),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Text('Your step count indicates you haven’t left the house today.. Would you like to watch something to boost your energy?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400
                      ),),
                    ),
                    
                    Padding(
                      padding: const EdgeInsets.only(top:20.0, bottom: 10.0),
                      child: Text('Here are some options', 
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18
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
                                "assets/title2.jpg",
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
                                "assets/title3.jpg",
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
                                "assets/title4.jpg",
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
                                "assets/title5.jpg",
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
                                "assets/title1.avif",
                                height: 200,
                                width: 150,
                                fit: BoxFit.cover,
                            ),
                                                    ),
                          ),                  
                                        ],),
                      ),
                    
                  ),

                  SizedBox(height: 100,),
                  Text('$_steps for testing'),
                  Text('$_stepsToday today'),
                  

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      side: BorderSide(width: 0.5, color: Colors.black), 
                      elevation: 3,
                      backgroundColor: Color(0xFFFFFCA1)),
                    onPressed: (){
                      resetSteps(DateTime.now());
                    },
                    child: 
                      Text('RESTART DAY', 
                      style: TextStyle(
                        color: Colors.black,
                      ),)),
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

