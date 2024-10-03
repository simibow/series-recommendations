import 'package:flutter/material.dart';
import 'dart:async';
import 'main.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';


// This widget uses the package to create a wheel with different titles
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
      'Obi-Wan Kenobi',
      'Han Solo',
      'Luke Skywalker',
      'Darth Vader',
      'Yoda',
      'Ahsoka Tano',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Spin the Wheel'),
      ),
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
              Expanded(
                child: FortuneWheel(
                  selected: selected.stream,
                  items: [
                    for (var it in items) FortuneItem(child: Text(it)),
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