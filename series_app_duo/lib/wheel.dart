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
                  Text('Are you ready for us to decide for you?', style: TextStyle(fontWeight:FontWeight.bold),),
                  Text('Click on the wheel', style: TextStyle(fontWeight:FontWeight.w300),),
        
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left:10.0, right: 10.0),
                      child: Container(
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
                        child: FortuneWheel(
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
                            for (var it in items) FortuneItem(child: Text(it)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

    );
  }
}