import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:app_links/app_links.dart';
// import 'package:flutter_appauth/flutter_appauth.dart';
import 'dart:async';
import 'firebase_options.dart';
import 'database_test_page.dart';
import 'pulse_measurement_page.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  late AppLinks _appLinks;
  StreamSubscription<Uri>? _linkSubscription;

  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  String? code;
  String? state;

  @override
  void initState() {
    super.initState();
    initDeepLinks();
  }

  @override
  void dispose() {
    _linkSubscription?.cancel();
    super.dispose();
  }

  Future<void> initDeepLinks() async {
    _appLinks = AppLinks();

    // Subscribe to deep link events
    _linkSubscription = _appLinks.uriLinkStream.listen((Uri? uri) {
      if (uri != null) {
        print('Received deep link: $uri');
        handleDeepLink(uri);
      }
    }, onError: (err) {
      print('Failed to receive deep link: $err');
    });
  }

  void handleDeepLink(Uri uri) {
    print("Received deep link in main.dart: $uri");
    if (uri.queryParameters['code'] != null) {
      code = uri.queryParameters['code'];
      state = uri.queryParameters['state'];
      if (code != null && state != null) {
        print("Received code: $code, state: $state");
        // Navigate to the FitbitPulsePage and pass the code and state
        _navigatorKey.currentState?.pushReplacement(
            MaterialPageRoute(
                builder: (context) => FitbitPulsePage(code: code, state: state), // Pass the code and state
            ),
        );
        // if (uri.host == 'fitbit' && uri.path == '/auth') {
        //   _navigatorKey.currentState?.push(MaterialPageRoute(
        //     builder: (context) => FitbitPulsePage(), // Your Fitbit page
        //   ));
        // } else {
        //   print("Unrecognized deep link: $uri");
        // }
      } else {
        print("No code or state found in the deep link.");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      navigatorKey: _navigatorKey,
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // database test
            ElevatedButton(
              child: const Text(
                'Database test'
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DatabaseTestPage(),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            // pulse measurement test
            ElevatedButton(
              child: const Text(
                'Pulse measurement'
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FitbitPulsePage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
