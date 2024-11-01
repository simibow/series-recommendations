import 'dart:math';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'dart:async';
import 'package:http/http.dart' as http;
import 'main.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

// This widget will display if it's evening to reccommend more relaxing/evening movies.

class MyTimeOfDay extends StatefulWidget {
  const MyTimeOfDay({super.key});

  @override
  State<MyTimeOfDay> createState() => _MyTimeOfDayState();
}

class _MyTimeOfDayState extends State<MyTimeOfDay> {

  Timer? _timer;
  bool _hasNavigated = false; // Flag to track if we've already navigated
  bool _isColumn1Visible = false; // To track the visibility of the column
  bool _Column2 = false; // To track if the other column should be shown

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
      _isColumn1Visible = true;  // Make the column visible by default

  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancel the timer when the widget is disposed
    super.dispose();
  }

   // Function to toggle the visibility of the column
  void _toggleColumnVisibility() {
    setState(() {
      _isColumn1Visible = !_isColumn1Visible;
      _Column2 = false; // Hide the other column
    });
  }

  // Function to show the image column
  void _showOtherColumn() {
    setState(() {
      _Column2 = true;
      _isColumn1Visible = false; // Hide the previous column
    });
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
                        Container(
                          height: 100,
                          width: 100,
                          
                          decoration: BoxDecoration(
                             border: Border.all(color: Colors.black, width: 1), 
                              borderRadius: BorderRadius.circular(50.0), 
                          ), 
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(50.0),
                            
                            child: Image.asset(
                              "assets/random.avif",
                              width: 100,
                              height: 100,
                              
                            ),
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
                        TextButton(onPressed: _toggleColumnVisibility,
                                         
                        child: 
                          Opacity(
                            opacity: _isColumn1Visible ? 1.0 : 0.5, // Full opacity if column 1 is visible, else 0.5
                            child: Text('Decide what\n to watch',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white,
                            fontSize: 18,
                            ),
                            ),
                          )),
                        Opacity(
                          opacity: _Column2 ? 1.0 : 0.5, // Full opacity if column 2 is visible, else 0.5
                          child: TextButton(onPressed: _showOtherColumn
                          , child: 
                            Text('Watched',
                            style: TextStyle(color: Colors.white,
                            fontSize: 18),
                            )),
                        )
                      ],
                    ),

// If visible then display it
                  if (_isColumn1Visible) ... [
                    Column(
                    
                      children: [
                        GestureDetector(
                          onTap: (){}, // The opening of page functionality will be here
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Color(0xFFDEECFB),
                                borderRadius: BorderRadius.circular(10), // Set the border radius here
                              ),
                              height: 100,
                              
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:MainAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex:8,
                                      child: Column(
                                        children: [
                                          Text('Recommendation Test', style: TextStyle(fontWeight: FontWeight.bold),),
                                          Text('Let [character/assistant name] help you decide what to watch next!')
                                        ],
                                      ),
                                    ),
                                                        
                                    Expanded(
                                      flex:2,
                                      child: Icon(Icons.face_2_outlined)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        
                        GestureDetector(
                          onTap: (){}, // The opening of page functionality will be here
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Color(0xFFDEECFB),
                                borderRadius: BorderRadius.circular(10), // Set the border radius here
                              ),
                              height: 100,
                              
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:MainAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex:8,
                                      child: Column(
                                        children: [
                                          Text('Spin the wheel', style: TextStyle(fontWeight: FontWeight.bold),),
                                          Text('Feeling experimental? Let luck decide for you!')
                                        ],
                                      ),
                                    ),
                                                        
                                    Expanded(
                                      flex:2,
                                    child: Icon(Icons.face_2_outlined)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  ],

                  if (_Column2) ... [
                    Column(
                      children: [
                        SizedBox(height: 25,), // Center the content a bit more
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Row(

                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: SizedBox(
                                    height: 190,
                                    width: 90,
                                    child: ElevatedButton(onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => addToWatchList()),
                                      );
                                    }, 
                                    style: ElevatedButton.styleFrom(
                                      side: BorderSide(color: Colors.black, width: 0.5),
                                      backgroundColor: Color(0xFF3B4AEE),
                                      elevation: 10,
                                       shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20.0), // Set the desired radius here
                                    ),),
                                      child: Text('+', 
                                      style: TextStyle(
                                        fontSize: 27,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold
                                      ),)),
                                    ),
                                ),

                                Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: Material(
                                     elevation: 10,
                                    borderRadius: BorderRadius.circular(20.0), // Match the ClipRRect's border radius
                                    child: ClipRRect( 
                                          borderRadius: BorderRadius.circular(20.0),
                                          child: Image.asset(
                                            "assets/title2.jpg",
                                            height: 190,
                                            width: 90,
                                            fit: BoxFit.cover,
                                        ),
                                      ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right:8.0),
                                  child: Material(
                                    elevation: 10,
                                    borderRadius: BorderRadius.circular(20.0), // Match the ClipRRect's border radius
                                    child: ClipRRect( 
                                          borderRadius: BorderRadius.circular(20.0),
                                          child: Image.asset(
                                            "assets/title3.jpg",
                                            height: 190,
                                            width: 90,
                                            fit: BoxFit.cover,
                                        ),
                                      ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: GestureDetector(
                                    onTap: () {
                                      // ADD NAVIGATION HERE
                                        // Navigator.push(
                                        //   context,
                                        //   MaterialPageRoute(builder: (context) => MoviePage()), 
                                        // );
                                      },
                                    child: Material(
                                       elevation: 10,
                                      borderRadius: BorderRadius.circular(20.0), // Match the ClipRRect's border radius
                                      child: ClipRRect( 
                                            borderRadius: BorderRadius.circular(20.0),
                                            child: Image.asset(
                                              "assets/title6.jpg",
                                              height: 190,
                                              width: 90,
                                              fit: BoxFit.cover,
                                          ),
                                        ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: Material(
                                     elevation: 10,
                                    borderRadius: BorderRadius.circular(20.0), // Match the ClipRRect's border radius
                                    child: ClipRRect( 
                                          borderRadius: BorderRadius.circular(20.0),
                                          child: Image.asset(
                                            "assets/title7.jpg",
                                            height: 190,
                                            width: 90,
                                            fit: BoxFit.cover,
                                        ),
                                      ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
// Open the add to watch list 
                      //   ElevatedButton(onPressed: () {
                      //     // Navigate to the addToWatchList widget
                      //     Navigator.push(
                      //       context,
                      //       MaterialPageRoute(builder: (context) => addToWatchList()),
                      //     );
                      //   }, 
                      //   style: ElevatedButton.styleFrom(
                      //   side: BorderSide(color: Colors.black, width: 0.5),
                      //   backgroundColor: Color(0xFF3B4AEE),
                      //   elevation: 4
                      // ),
                      //   child: Text('Add to watched', 
                        
                      //   style: TextStyle(
                      //     fontSize: 14,
                      //     color: Colors.white,
                      //     fontWeight: FontWeight.w300
                      //   ),))

                      ],
                    )
                  ]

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

// The popup window that shows up when the night time condition is met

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
//UI element to add movies/series to watched list
class addToWatchList extends StatelessWidget {
  const addToWatchList({super.key});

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
                      padding: const EdgeInsets.all(20.0),
                      child: TextField(
                        
                        decoration: InputDecoration(
                          hintText: 'Title, genre, actor..',
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(),
                          fillColor: Colors.white,
                          filled: true,
                        ),
                        onChanged: (text) {
                          print('Entered value: $text');
                        },
                      ),
                    ),

                    Text('Add to "have watched"', style: TextStyle(fontWeight: FontWeight.bold,
                    color:Colors.black,
                    fontSize: 18),),

                    Expanded( // To be able to use listview u must use expanded
                      child: ListView(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Color(0xFFEEEFED)
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Image.asset("assets/title8.png",
                                    height: 100,
                                    width: 100,),
                                  ),
                            
                                  Column(
                                    children: [
                                      Text('Mean Girls', style: TextStyle(fontWeight: FontWeight.bold),),
                                      Text('2004')
                                    ],
                                  ),
                            
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle, 
                                        color: Colors.white,
                                                              
                                      ),
                                      
                                      child: IconButton(onPressed: (){}, icon: Icon(Icons.add_rounded,))),
                                  )
                                ],
                              ),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Color(0xFFEEEFED)
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      // ADD NAVIGATION HERE
                                      // Navigator.push(
                                      //   context,
                                      //   MaterialPageRoute(builder: (context) => MoviePage()), 
                                      // );
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Image.asset("assets/title6.jpg",
                                      height: 100,
                                      width: 100,),
                                    ),
                                  ),
                            
                                  Column(
                                    children: [
                                      Text('Mamma Mia', style: TextStyle(fontWeight: FontWeight.bold),),
                                      Text('2008')
                                    ],
                                  ),
                            
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle, 
                                        color: Colors.white,
                                                              
                                      ),
                                      
                                      child: IconButton(onPressed: (){}, icon: Icon(Icons.add_rounded,))),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
          ],)
        ),
      ),
    );
  }
}

//UI of the single movie page
class MoviePage extends StatefulWidget {

  final String title;
  final int id;
  const MoviePage({required this.title, required this.id});

  @override
  State<MoviePage> createState() => _MoviePageState();
}
  bool isWatched = false; // Tracks if "Watched" is selected
class _MoviePageState extends State<MoviePage> {
  late YoutubePlayerController _controller;
  // Map to store the title details
  Map<String, dynamic>? titleDetails;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchTitleDetails(widget.id);
    _controller = YoutubePlayerController(
      initialVideoId: '8RBNHdG35WY', // Trying to embedd the ID of the mamma mia trailer, can be populated with API after ?
      flags: YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
        enableCaption: false,
      
      ),
    );
  }

  Future<void> fetchTitleDetails(int id) async {

    final String apiKey = 'GcTk6X8lq019Wa80cY5DUgYYlc0dfiu4BFL8RQVd'; 
    final String apiUrl = "https://api.watchmode.com/v1/title";
    // final details = await fetchMovieDetailsApi(id);
    print("Fetching title details for id: $id");
    // Constructing the URL with parameters
    final url = Uri.parse(
      '$apiUrl/$id/details/?apiKey=$apiKey',
    );
    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        // Decode the JSON response
        final data = json.decode(response.body);
        print("Fetched title details: $data");

        setState(() {
          titleDetails = data;
          isLoading = false;
        });
      }
      else {
        print('Failed to fetch title details. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error occurred fetching title details: $e');
    }
    // setState(() {
    //   titleDetails = details;
    //   isLoading = false;
    // });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            decoration: const BoxDecoration(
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
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFCA1),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [ BoxShadow( 
                          color: Colors.black26, 
                          offset: Offset(0, 3), 
                          blurRadius: 10, // Shadow blur effect
                          spreadRadius: 1,) 
                        ]
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(18.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                        
                             Icon(Icons.face_2_outlined),
                                          
                            Text('I think you will love this one!',
                            style: TextStyle(
                              fontWeight: FontWeight.bold
                            ),),
                          ],
                        ),
                      ),
                    ),
                  ),
          
                  isLoading
                  ? Center(child: CircularProgressIndicator())
                  : Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 20.0, bottom: 20.0),
                        child: Text(titleDetails!['title'] ?? 'Title not available', 
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3B4AEE)
                        ),),
                      ), //title
          
                      // Image.asset("assets/Mamma.jpeg",
                      // height: 180,
                      // width: MediaQuery.of(context).size.width,), //space for trailer
                      
                      // REPLACE POSTER WITH COMMENTED TRAILER
                      // YoutubePlayer( //Embedded the 
                      //   controller: _controller,
                      //   showVideoProgressIndicator: true,
                      //   progressIndicatorColor: Color(0xFF3B4AEE),
                      //   progressColors: const ProgressBarColors(
                      //     playedColor: Color(0xFFFFFCA1),
                      //     handleColor: Color(0xFFFFFCA1),
                      //   ),
                      //   width: MediaQuery.of(context).size.width,
                      // ),
                      Image.network(
                        titleDetails!['poster'], // Use the youtube trailer instead
                        height: 250,
                        fit: BoxFit.cover,
                        width: MediaQuery.of(context).size.width,
                      ),
          
                      Padding(
                        padding: const EdgeInsets.only(top:2.0, bottom: 2.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [

                          TextButton(
                            onPressed: (){
                              setState(() {
                                isWatched = true;
                              });
                            },
                            child: Text('Watched', style: TextStyle(
                            color: Color(0xFF3B4AEE).withOpacity(isWatched ? 1.0 : 0.3), // By default its not watched
                            fontWeight: FontWeight.w700
                          ),),),  // trigger watched vs not watched

                          TextButton(
                            onPressed: (){
                              setState(() {
                                isWatched = false;
                              });
                            },
                            child: Text('Not Watched', style: TextStyle(
                            color: Color(0xFF3B4AEE).withOpacity(isWatched ? 0.3 : 1.0),
                            fontWeight: FontWeight.w700
                          ),),),

                        ],
                       ),
                      ),
          
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(titleDetails!['plot_overview'] ?? 'Plot overview not available',
                      textAlign: TextAlign.justify,),
                    ),
                    
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row( 
                        mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                          Padding(
                            padding: const EdgeInsets.only(right:8.0),
                            child: Text('Where to watch?', style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16
                            ),),
                          ),
                          // REPLACE WITH SOURCES
                          Image.asset("assets/netflix.png", width: 20, height: 20,)
                                
                        ],),
                    ),
          
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row( 
                        mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                          Padding(
                            padding: const EdgeInsets.only(right:8.0),
                            child: Text('Rating', style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16
                            ),),
                          ),

                          Container(
                            
                            width: 30,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(3),
                              color: Color(0xFFFFFCA1)
                            ),
                            child: Center(child: Text('${titleDetails!['user_rating'] ?? 'N/A'}')))
                                
                        ],),
                    ),
          
                    // Padding(
                    //   padding: const EdgeInsets.all(8.0),
                    //   child: Row( 
                    //     mainAxisAlignment: MainAxisAlignment.start,
                    //       children: [
                    //       Padding(
                    //         padding: const EdgeInsets.only(right: 8.0),
                    //         child: Text('Genres', style: TextStyle(
                    //           fontWeight: FontWeight.bold,
                    //           fontSize: 16
                    //         ),),
                    //       ),

                    //       Padding(
                    //         padding: const EdgeInsets.only(right:8.0),
                    //         child: Container(
                    //           decoration: BoxDecoration(
                    //             borderRadius: BorderRadius.circular(3),
                    //             color: Color(0xFFFFFCA1)
                    //           ),
                    //           child: Center(child: Padding(
                    //             padding: const EdgeInsets.all(3.0),
                    //             child: Text('Musical'),
                    //           ))),
                    //       ),

                    //       Container(
                    //         decoration: BoxDecoration(
                    //           borderRadius: BorderRadius.circular(3),
                    //           color: Color(0xFFFFFCA1)
                    //         ),
                    //         child: Center(child: Padding(
                    //           padding: const EdgeInsets.all(3.0),
                    //           child: Text('Feel good'),
                    //         ))),
                                
                    //     ],),
                    // ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: Text(
                              'Genres',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ),
                          // Display each genre
                          for (var genre in titleDetails!['genre_names'] ?? [])
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3),
                                  color: Color(0xFFFFFCA1),
                                ),
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(3.0),
                                    child: Text(genre),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
          
                    Row( 
                      mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.favorite_outline), 
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.add_circle), 
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.share), 
                        ),
                      ],),
          
                      Text('Reviews', 
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        
                      ),),

                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: Container(
                                width: 300,
                                height: 150,
                                decoration: BoxDecoration(
                                  color: Color(0xFFDEECFB),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all( 
                                    color: Colors.black, 
                                    width: 1,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text('48holly_mo', style: TextStyle(fontWeight: FontWeight.bold),)),
                                                          
                                      Text('This movie changed my life. I got so moved by the amazing story that I left the job I hated! YOLO ')
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            
                            Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: Container(
                                width: 300,
                                height: 150,
                                decoration: BoxDecoration(
                                  color: Color(0xFFDEECFB),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all( 
                                    color: Colors.black, 
                                    width: 1,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text('grandeMovieFan', style: TextStyle(fontWeight: FontWeight.bold),)),
                                                          
                                      Text('Absolutely love this movie, you have to see it!!!! <3')
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
          
          
                      Text('More like this', style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16
                      ),),
          
                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Row(children: [
                          Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Material(
                                  elevation: 10,
                                borderRadius: BorderRadius.circular(20.0), // Match the ClipRRect's border radius
                                child: ClipRRect( 
                                      borderRadius: BorderRadius.circular(20.0),
                                      child: Image.asset(
                                        "assets/title8.png",
                                        height: 180,
                                        width: 90,
                                        fit: BoxFit.cover,
                                    ),
                                  ),
                              ),
                            ),
                        ],),
                      )
                    ],
          
          
                  )
                  
          
                      
            ],)
          ),
        ),
      ),
    );
  }
}