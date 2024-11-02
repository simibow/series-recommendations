import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:series_app_duo/steps.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'firebase_options.dart';
import 'database_test_page.dart';
import 'sign_up_page.dart';
import 'login_page.dart';
import 'time.dart';
import 'wheel.dart';
import 'steps.dart';
import 'homepage_test_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

// Check whether the user has already logged in
Future<bool> getLoginState() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getBool('isLoggedIn') ?? false;
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Watch me',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff3B4AEE)),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false, // hide the checkered banner at the top right corner
      home: MyHomePage(title: "Watch me"),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      //   title: Text(widget.title),
      // ),
      body: Container(
        // background gradient color
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFDEECFB), Color(0xFFF1F2B5)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        // page content
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 60),
              Image.asset('assets/video-icon.png', width: 100),
              const SizedBox(height: 20),
              Text('WatchMe', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w600), textAlign: TextAlign.center),
              const SizedBox(height: 30),
              const SizedBox(
                width: 300, // Adjust width to fit the text within the layout
                child: Text(
                  "Find what to watch among 100000+ movies and series available",
                  textAlign: TextAlign.center, 
                  style: TextStyle(fontSize: 16), 
                ),
              ),
              const SizedBox(height: 150),
              TextButton(
                onPressed: () async {
                  final isLoggedIn = await getLoginState(); // Check login state
                  if (isLoggedIn) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MyTimeOfDay(), // Go to homepage if logged in
                      ),
                    );
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LoginPage(), // Go to login page if not logged in
                      ),
                    );
                  }
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all<Color>(const Color(0xff3B4AEE)),
                  padding: WidgetStateProperty.all<EdgeInsets>(
                    EdgeInsets.symmetric(vertical: 16, horizontal: 32), 
                  ),
                  shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8), 
                    ),
                  ),
                ),
                child: const Text(
                  'Get started',
                  style: TextStyle(color: Colors.white), 
                ),
              ),
        
              const SizedBox(height: 20),
        
              // ElevatedButton(
              //   child: const Text(
              //     'Sign up'
              //   ),
              //   onPressed: () {
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(
              //         builder: (context) => SignUpPage(),
              //       ),
              //     );
              //   },
              // ),
        
              // const SizedBox(height: 20),
        
              // ElevatedButton(
              //   child: const Text(
              //     'Log in'
              //   ),
              //   onPressed: () {
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(
              //         builder: (context) => LoginPage(),
              //       ),
              //     );
              //   },
              // ),
              // ElevatedButton(
              //   child: const Text(
              //     'Time of day'
              //   ),
              //   onPressed: () {
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(
              //         builder: (context) => MyTimeOfDay(),
              //       ),
              //     );
              //   },
              // ),
              // ElevatedButton(
              //   child: const Text(
              //     'Wheel'
              //   ),
              //   onPressed: () {
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(
              //         builder: (context) => MyWheel(),
              //       ),
              //     );
              //   },
              // ),
              ElevatedButton(
                child: const Text(
                  'Steps'
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MyPhysicalActivity(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
