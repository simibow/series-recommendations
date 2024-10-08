import 'package:flutter/material.dart';
import 'dart:async';
import 'main.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';


// This widget uses the package to create a wheel with different titles from this package https://pub.dev/packages/flutter_fortune_wheel
class MyWheel extends StatefulWidget {
  const MyWheel({super.key});

  @override
  State<MyWheel> createState() => _MyWheelState();
}

class _MyWheelState extends State<MyWheel> {
  StreamController<int> selected = StreamController<int>();

  @override
  void dispose() {
    selected.close();
    super.dispose();
  }

// UI design 

   @override
  Widget build(BuildContext context) {
    final items = <String>[ // List of movies we have, change into API data
      'Eat, Pray Love',
      'Anyone but you',
      'Titanic',
      'Fifty shades of Grey',
      'Challengers',
      'The Notebook',
      'Notting Hill',
      'Someone like you',
    ];

    return SafeArea(
      child: 
        Scaffold(
          body: Container(
             decoration: BoxDecoration(
              gradient: LinearGradient(
              colors: [Color(0xFFDEECFB), Color(0xFFF1F2B5)], // Define the colors for the gradient
              begin: Alignment.topCenter, // Where it starts and ends
              end: Alignment.bottomCenter, 
              ),
            ),
            child: GestureDetector( 
              onTap: () {
                setState(() {
                  selected.add(
                    Fortune.randomInt(0, items.length),
                  );
                });
              },
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left:20.0, right: 20.0, top: 40.0, bottom: 14.0),
                    child: Center(
                      child: Text('Are you ready for us to decide for you?',
                      textAlign: TextAlign.center,
                      style: 
                      TextStyle(
                        fontWeight:FontWeight.bold,
                        fontSize:23,
                        ),
                      ),
                    ),
                  ),

                  Center(
                    child: Text('Click on the wheel', 
                    textAlign: TextAlign.center,
                    style: TextStyle
                    (fontWeight:FontWeight.w300,
                    fontSize: 18),),
                  ),
        
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left:10.0, right: 10.0),
                      child: Container( // Extra shadow in the back
                        width: 300,
                        height: 300,
                        decoration: BoxDecoration(
                        shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              spreadRadius: 3, 
                              blurRadius: 5, 
                              offset: Offset(0, 3), // Shadow position (x, y)
                            ),
                          ],
                        ),
                        child: FortuneWheel( // This is the code from the package fortune wheel
                          selected: selected.stream,
                            styleStrategy: UniformStyleStrategy(
                            color: Color(0xFFEEE83F), 
                            borderColor: Colors.white,  
                            borderWidth: 1,
                          ), 
                          indicators: <FortuneIndicator>[
                            FortuneIndicator(
                              alignment: Alignment.topCenter, // <-- changing the position of the indicator
                              child: TriangleIndicator(
                                color: Color(0xFF3B4AEE), // <-- changing the color of the indicator
                                width: 30.0, // <-- changing the width of the indicator
                                height: 30.0, // <-- changing the height of the indicator
                                elevation: 1, 
                              ),
                            ),
                          ],
                          items: [
                            for (var it in items) FortuneItem(child: Text(it)), // Display list items
                          ],
                        ),
                      ),
                    ),
                  ),
                  ClipRRect( // Make it circular
                    borderRadius: BorderRadius.circular(20.0), // Adjust the radius as needed
                    child: Image.asset(
                      "assets/200w.gif",
                      height: 150, 
                      width: 150, 
                      fit: BoxFit.cover, // Ensures the image covers the clipped area
                    ),
                  ),

                  SizedBox(height: 20,),
                  ElevatedButton(
                    onPressed: () {
                    Navigator.push(
                      context, MaterialPageRoute(
                        builder: (context) => WheelResult()));
                  }, 
                  child: Text('Open Result page')) // Jusr for test
                ],
                
              ),
            ),
          ),
        ),

    );
  }
}

// The result of which movie was chosen in the Spin the wheel game
class WheelResult extends StatelessWidget {
  const WheelResult({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: 
        Scaffold(
          body: Container(
             decoration: BoxDecoration(
              gradient: LinearGradient(
              colors: [Color(0xFFDEECFB), Color(0xFFF1F2B5)], // Define the colors for the gradient
              begin: Alignment.topCenter, // Where it starts and ends
              end: Alignment.bottomCenter, 
              ),
            ),
            
          
        ),
      ),
    );
  }
}