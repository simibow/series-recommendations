import 'package:flutter/material.dart';
import 'dart:async';
import 'main.dart';
import 'dart:math';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:vibration/vibration.dart';
import 'package:confetti/confetti.dart';
import 'package:sensors_plus/sensors_plus.dart';

// Because the "shake" package threw error I looked for an alternative, I found https://stackoverflow.com/questions/58905928/how-to-detect-phone-shakes-in-flutter 
// where someone explained how to use the same function by incorporating the sensors plus package
typedef PhoneShakeCallback = void Function();
/// ShakeDetector class for phone shake functionality
class ShakeDetector {
  /// User callback for phone shake
  final PhoneShakeCallback onPhoneShake;

  /// Shake detection threshold
  final double shakeThresholdGravity;

  /// Minimum time between shake
  final int shakeSlopTimeMS;

  /// Time before shake count resets
  final int shakeCountResetTime;

  /// Number of shakes required before shake is triggered
  final int minimumShakeCount;

  int mShakeTimestamp = DateTime.now().millisecondsSinceEpoch;
  int mShakeCount = 0;

  /// StreamSubscription for Accelerometer events
  StreamSubscription? streamSubscription;

  /// This constructor waits until [startListening] is called
  ShakeDetector.waitForStart({
    required this.onPhoneShake,
    this.shakeThresholdGravity = 2.7,
    this.shakeSlopTimeMS = 500,
    this.shakeCountResetTime = 3000,
    this.minimumShakeCount = 1,
  });

  /// This constructor automatically calls [startListening] and starts detection and callbacks.
  ShakeDetector.autoStart({
    required this.onPhoneShake,
    this.shakeThresholdGravity = 2.7,
    this.shakeSlopTimeMS = 500,
    this.shakeCountResetTime = 3000,
    this.minimumShakeCount = 1,
  }) {
    startListening();
  }

  /// Starts listening to accelerometer events
  void startListening() {
    streamSubscription = accelerometerEventStream().listen(
      (AccelerometerEvent event) {
        double x = event.x;
        double y = event.y;
        double z = event.z;

        double gX = x / 9.80665;
        double gY = y / 9.80665;
        double gZ = z / 9.80665;

        // gForce will be close to 1 when there is no movement.
        double gForce = sqrt(gX * gX + gY * gY + gZ * gZ);

        if (gForce > shakeThresholdGravity) {
          var now = DateTime.now().millisecondsSinceEpoch;
          // ignore shake events too close to each other (500ms)
          if (mShakeTimestamp + shakeSlopTimeMS > now) {
            return;
          }

          // reset the shake count after 3 seconds of no shakes
          if (mShakeTimestamp + shakeCountResetTime < now) {
            mShakeCount = 0;
          }

          mShakeTimestamp = now;
          mShakeCount++;

          if (mShakeCount >= minimumShakeCount) {
            onPhoneShake();
          }
        }
      },
    );
  }

  void stopListening() {
    streamSubscription?.cancel();
  }
}

// This widget uses the package to create a wheel with different titles from this package https://pub.dev/packages/flutter_fortune_wheel

class MyWheel extends StatefulWidget {
  const MyWheel({super.key});

  @override
  State<MyWheel> createState() => _MyWheelState();
}

class _MyWheelState extends State<MyWheel> {
  late AudioPlayer _audioPlayer;
  final _controllerConfetti = ConfettiController(duration: const Duration(seconds: 5)); // Set the duration of the confetti

  StreamController<int> selected = StreamController<int>();
  
  List<String> items = [ // Need to add API instead of this after
    'Eat, Pray Love',
    'Anyone but you',
    'Titanic',
    'Fifty shades of Grey',
    'Challengers',
    'The Notebook',
    'Notting Hill',
    'Someone like you',
  ];

    @override
    void initState() {
    super.initState();

    ShakeDetector detector = ShakeDetector.autoStart( //Listen for shaking and spin the wheel when detected
        onPhoneShake: () {
          startSpinning();
          print('Shaking worked');
        }
    );

    _audioPlayer = AudioPlayer();
  }

  @override
  void dispose() {
    selected.close();
    _audioPlayer.dispose();
    _controllerConfetti.dispose();
    super.dispose();
  }

  void startSpinning() {
// Start spinning the wheel
    int selectedIndex = Fortune.randomInt(0, items.length); //Generate random number between 0 and the amount of movies we have
    selected.add(selectedIndex); // It will rotate to arrive at the index we provided here
    _playSpinSound();
    _vibrate();
    // After a delay, navigate to the ResultPage with the selected title (to not display before it's done turning)
    Future.delayed(Duration(seconds: 6), () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => WheelResult(title: items[selectedIndex], confettiController: _controllerConfetti), // Pass the selected title and open new result page

        ),
      );
    });
  }

  Future<void> _playSpinSound() async {
    // await _audioPlayer.setSource(AssetSource('sound.mp3'));
    // await _audioPlayer.resume();
  }

   Future<void> _vibrate() async {
    // Check if the device can vibrate
   
      Vibration.vibrate(duration: 2000, pattern: [ // Simulate some pattern for the spinning
        50, // Vibrate for 50 ms
        50, // Vibrate for 50 ms
        100,
        100, // Vibrate for 100 ms
        100, // Vibrate for 100 ms
        100, // Vibrate for 100 ms
        100, // Vibrate for 100 ms
        100, // Vibrate for 100 ms
        100, // Vibrate for 100 ms
        100, // Vibrate for 100 ms
        100, // Vibrate for 100 ms
        100, // Wait for 100 ms
        150, // Vibrate for 150 ms
        150, // Vibrate for 150 ms
        150, // Vibrate for 150 ms
        150, // Vibrate for 150 ms
        150, // Vibrate for 150 ms
        200, 
        200, 
        200, 
        200, 
        300,
        300,
        300,
        400
        ]);
    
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
          child: GestureDetector(
            onTap: () {
              startSpinning();
            },
            
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 40.0, bottom: 14.0),
                  child: Center(
                    child: Text(
                      'Are you ready for us to decide for you?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 23,
                      ),
                    ),
                  ),
                ),

                Center(
                  child: Text(
                    'Click on the wheel',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.w300, fontSize: 18),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                    child: Container(
                      width: 300,
                      height: 300,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [ //Added some background shadow to look more modern
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            spreadRadius: 3,
                            blurRadius: 5,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: FortuneWheel( // Styling of the fortune wheel
                        selected: selected.stream,
                        animateFirst: false, // Needed to prevent from spinning at the app refresh
                        styleStrategy: UniformStyleStrategy(
                          color: Color(0xFFEEE83F),
                          borderColor: Colors.white,
                          borderWidth: 1,
                        ),
                        indicators: <FortuneIndicator>[
                          FortuneIndicator(
                            alignment: Alignment.topCenter,
                            child: TriangleIndicator(
                              color: Color(0xFF3B4AEE),
                              width: 30.0,
                              height: 30.0,
                              elevation: 1,
                            ),
                          ),
                        ],
                        items: [
                          for (var it in items) FortuneItem(child: Text(it)), //Display each title 
                        ],
                      ),
                    ),
                  ),
                ),
                ClipRRect( // Gif with rounded borders
                  borderRadius: BorderRadius.circular(20.0),
                  child: Image.asset(
                    "assets/200w.gif",
                    height: 150,
                    width: 150,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// The result of which movie was chosen in the Spin the wheel game
class WheelResult extends StatefulWidget {
  final String title;
  final ConfettiController confettiController; 

  const WheelResult({Key? key, required this.title, required this.confettiController}) : super(key: key); // Pass the title and the confetti
  @override
  State<WheelResult> createState() => _WheelResultState();

}

class _WheelResultState extends State<WheelResult> {
 @override
  void initState() {
    super.initState();
    widget.confettiController.play(); // Play confetti when the page opens
  }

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

            child: GestureDetector( 
              onTap: () {
                // setState(() {
                //   selected.add(
                //     Fortune.randomInt(0, items.length),
                //   );
                // });
              },
              child: Column(
                children: [
                   // Add the ConfettiWidget to display confetti
                  ConfettiWidget(
                    confettiController: widget.confettiController,
                    blastDirectionality: BlastDirectionality.explosive,
                    shouldLoop: false, // Ensure it only plays once
                    colors: const [Colors.yellow, Colors.deepOrange, Colors.blue, Colors.deepPurple, Colors.purple], // Add your desired colors
                  ),

                  Padding(
                    padding: const EdgeInsets.only(left:20.0, right: 20.0, top: 40.0, bottom: 14.0),
                    child: Center(
                      child: Text('Our pick is..',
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
                    child: Text('"${widget.title}"', // Display the selected title from the previous page
                    textAlign: TextAlign.center,
                    style: TextStyle
                    (fontWeight:FontWeight.w600,
                    color: Colors.blue.shade900,
                    fontSize: 35),),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 70.0, bottom: 70.0),
                    child: ClipRRect( // Gif with rounded borders
                    borderRadius: BorderRadius.circular(20.0),
                    child: Image.asset(
                      "assets/giphy.webp",
                      height: 200,
                      width: 300,
                      fit: BoxFit.cover,
                    ),
                                    ),
                  ),
        
                  // Expanded(
                  //   child: Padding(
                  //     padding: const EdgeInsets.only(left:10.0, right: 10.0),
                  //     child: Container( // Extra shadow in the back
                  //       width: 300,
                  //       height: 300,
                  //       decoration: BoxDecoration(
                  //       shape: BoxShape.circle,
                  //         boxShadow: [
                  //           BoxShadow(
                  //             color: Colors.black.withOpacity(0.3),
                  //             spreadRadius: 3, 
                  //             blurRadius: 5, 
                  //             offset: Offset(0, 3), // Shadow position (x, y)
                  //           ),
                  //         ],
                  //       ),
                        // child: FortuneWheel( // This is the code from the package fortune wheel
                        //   selected: selected.stream,
                        //     styleStrategy: UniformStyleStrategy(
                        //     color: Color(0xFFEEE83F), 
                        //     borderColor: Colors.white,  
                        //     borderWidth: 1,
                        //   ), 
                        //   indicators: <FortuneIndicator>[
                        //     FortuneIndicator(
                        //       alignment: Alignment.topCenter, // <-- changing the position of the indicator
                        //       child: TriangleIndicator(
                        //         color: Color(0xFF3B4AEE), // <-- changing the color of the indicator
                        //         width: 30.0, // <-- changing the width of the indicator
                        //         height: 30.0, // <-- changing the height of the indicator
                        //         elevation: 1, 
                        //       ),
                        //     ),
                        //   ],
                        //   items: [
                        //     for (var it in items) FortuneItem(child: Text(it)), // Display list items
                        //   ],
                        // ),
                  //     ),
                  //   ),
                  // ),

                   Center(
                    child: Text('Are you happy with this result?', 
                    textAlign: TextAlign.center,
                    style: TextStyle
                    (fontWeight:FontWeight.w300,
                    fontSize: 18),),
                  ),
               
                  SizedBox(height: 20,),

                  Padding(
                    padding: const EdgeInsets.only(bottom:20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Center the buttons 
                    
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
                          onPressed: () {
                          Navigator.push(
                            context, MaterialPageRoute(
                              builder: (context) => MyWheel())); // Go back to wheel window
                        }, 
                        child: Text('SPIN AGAIN', style: TextStyle(color: Colors.black),)),
                        
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF3B4AEE)),
                          onPressed: () {
                          // Navigator.push(
                          //   context, MaterialPageRoute(
                          //     builder: (context) => WheelResult()));
                        }, 
                        child: Text('WATCH THIS', style: TextStyle(color: Colors.white,),)),
                      ],
                    ),
                  ),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFFFFCA1), 
                      side: BorderSide(
                      color: Colors.black, // Border color
                      width: 0.5, // Border width
                  ),),
                    onPressed: () {
                    // Navigator.push(
                    //   context, MaterialPageRoute(
                    //     builder: (context) => WheelResult()));
                  }, 
                  child: Text('Go back to homepage', style: TextStyle(color: Colors.black,))),

                  SizedBox(height: 20,)
                ],
                
              ),
            ),
            
          
        ),
      ),
    );
  }
}