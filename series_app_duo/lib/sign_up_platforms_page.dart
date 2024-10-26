import 'package:flutter/material.dart';
import 'user_registration_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'homepage_test_page.dart';

class SignUpPlatformsPage extends StatefulWidget {
  final UserRegistration userRegistration; // Receive registration data from the previous screen

  SignUpPlatformsPage({required this.userRegistration});

  @override
  _SignUpPlatformsPageState createState() => _SignUpPlatformsPageState();
}

class _SignUpPlatformsPageState extends State<SignUpPlatformsPage> {

  final List<String> platforms = ["Netflix", "Hulu", "Max", "Prime Video", "Disney+", "AppleTV+", "BBC iPlayer", "Hayu", "Paramount+", "Showtime", "Youtube Premium", "Crunchyroll Premium", "Crunchyroll", "Funimation", "TLC GO"];
  List<String> selectedPlatforms = [];

  Future<void> _handlePlatforms() async {

    // widget.userRegistration.streamingPlatforms = selectedPlatforms;
    // print("User registration complete with data: ${widget.userRegistration}");

    // // Navigate to the test homepage
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //     builder: (context) => HomepageTestPage(),
    //   ),
    // );

    // the data can later be accessed with this function:
    // Future<void> getUserProfileData() async {
    //   String uid = FirebaseAuth.instance.currentUser!.uid;
    //   DocumentSnapshot userDoc = await FirebaseFirestore.instance.collection('users').doc(uid).get();

    //   if (userDoc.exists) {
    //     print("User profile data: ${userDoc.data()}");
    //   }
    // }
    
    try {
      // Create Firebase user with email and password
      UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: widget.userRegistration.email,
        password: widget.userRegistration.password,
      );

      // Retrieve the UID of the new user
      String uid = userCredential.user!.uid;

      // Store user data in Firestore under 'users' collection with the UID as the document ID
      // Use the uid from Firebase Authentication so it directly maps to the authorized users
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'username': widget.userRegistration.username,
        'email': widget.userRegistration.email,
        'displayName': widget.userRegistration.displayName ?? '',
        'favoriteGenres': widget.userRegistration.favoriteGenres,
        'streamingPlatforms': selectedPlatforms,
      });

      print("User registration complete and saved to Firestore with data: ${widget.userRegistration}.");

      // Navigate to the test homepage
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => HomepageTestPage(), // !!! replace here with the real one
        ),
      );
    } catch (e) {
      print("Error completing registration: $e");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Registration failed. Please try again."),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
          
              const Text("Streaming platforms", 
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
              ),
          
              const SizedBox(height: 20),

              const Text("Select all the platforms that you use.", 
                style: TextStyle(fontSize: 16),
              ),
          
              const SizedBox(height: 20),
          
              Expanded(
                child: ListView(
                  children: platforms.map((platform) {
                    return CheckboxListTile(
                      title: Text(platform),
                      value: selectedPlatforms.contains(platform),
                      onChanged: (bool? selected) {
                        setState(() {
                          if (selected == true) {
                            selectedPlatforms.add(platform);
                          } else {
                            selectedPlatforms.remove(platform);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
          
              const SizedBox(height: 20),
          
              ElevatedButton(
                onPressed: _handlePlatforms,
                child: Text("Finalize"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}