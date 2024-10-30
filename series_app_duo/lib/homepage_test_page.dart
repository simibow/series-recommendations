import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_page.dart';
import 'quiz_first_page.dart';
import 'user_quiz_answers_model.dart';

// THIS IS A TEST HOMEPAGE 

class HomepageTestPage extends StatefulWidget {

  const HomepageTestPage({super.key});

  @override
  _HomepageTestPageState createState() => _HomepageTestPageState();
}

class _HomepageTestPageState extends State<HomepageTestPage> {

  final UserQuizAnswers quizAnswers = UserQuizAnswers (
    genres: [],
    contentType: [],
  );
  Map<String, dynamic>? userData; // Variable to store user data
  final FirebaseAuth _auth = FirebaseAuth.instance; // create an instance of the Firebase SDK

  @override
  void initState() {
    super.initState();
    getUserProfileData(); // Fetch user data on initialization
  }

  Future<void> getUserProfileData() async {
    String uid = FirebaseAuth.instance.currentUser!.uid;
    DocumentSnapshot userDoc = await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (userDoc.exists) {
      setState(() {
        userData = userDoc.data() as Map<String, dynamic>?; // Store the data and trigger rebuild
      });
    }
  }

  // Function for signing out the user
  void _signOut() async {

    await _auth.signOut();

    Navigator.push( // once signed out, navigate to the login page
      context,
      MaterialPageRoute(
        builder: (context) => LoginPage()
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          // Create a dropdown menu for the settings
          // Log out button
          PopupMenuButton<String>(
            icon: Icon(Icons.settings, color: Colors.black, size: 24.0),
            onSelected: (value) {
              if (value == 'sign_out') {
                _signOut();
              }
            },
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem<String>(
                value: 'sign_out',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: Colors.black),
                    SizedBox(width: 10),
                    Text("Sign Out"),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("User details:"),

              const SizedBox(height: 10),

              userData != null
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Username: ${userData!['username']}"),
                      Text("Email: ${userData!['email']}"),
                      Text("Display Name: ${userData!['displayName']}"),
                      Text("Favorite Genres: ${userData!['favoriteGenres']?.join(', ') ?? 'N/A'}"),
                      Text("Streaming Platforms: ${userData!['streamingPlatforms']?.join(', ') ?? 'N/A'}"),
                    ],
                  )
                : CircularProgressIndicator(), // Show a loading indicator while data is being fetched

              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QuizFirstPage(quizAnswers: quizAnswers,), 
                    ),
                  );
                }, 
                child: Text('Recommendation quiz')
              )
            ],
          )
        )
      )
    );
  }

}