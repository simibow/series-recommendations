import 'package:flutter/material.dart';
import 'user_registration_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'homepage_test_page.dart';

Future<void> saveLoginState() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isLoggedIn', true);
}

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

      // save the login state so that the user doesn't have to login every time
      saveLoginState();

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
      resizeToAvoidBottomInset:
          false, // prevent bottom overflow when you open the keyboard
      appBar: AppBar(
        backgroundColor: const Color(0xFFDEECFB),
        scrolledUnderElevation: 0, // Prevent elevation changes when scrolling so that the app bar does not change color
      ),
      body: Container(
        // background color
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFDEECFB), Color(0xFFF1F2B5)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        // page content
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                // Progress bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 25,
                      height: 25,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey,
                        border: Border.all(width: 1, color: Colors.grey),
                      ),
                      child: const Center(
                        child: Text(
                          '1',
                          style: TextStyle(color: Color(0xFF2A2828), fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    Container(
                      width: 40, 
                      height: 1, 
                      color: Colors.grey,
                    ),
                    Container(
                      width: 25,
                      height: 25,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey,
                        border: Border.all(width: 1, color: Colors.grey),
                      ),
                      child: const Center(
                        child: Text(
                          '2',
                          style: TextStyle(color: Color(0xFF2A2828), fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    Container(
                      width: 40, 
                      height: 1, 
                      color: Colors.grey,
                    ),
                    Container(
                      width: 25,
                      height: 25,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey,
                        border: Border.all(width: 1, color: Colors.grey),
                      ),
                      child: const Center(
                        child: Text(
                          '3',
                          style: TextStyle(color: Color(0xFF2A2828), fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    Container(
                      width: 40, 
                      height: 1, 
                      color: Colors.grey,
                    ),
                    Container(
                      width: 25,
                      height: 25,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xffEEE83F),
                        border: Border.all(width: 1, color: Colors.grey),
                      ),
                      child: const Center(
                        child: Text(
                          '4',
                          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
        
                const SizedBox(height: 70),
        
                const Text("Streaming platforms", 
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
                ),
            
                const SizedBox(height: 20),
        
                const Text("Select all the platforms that you use.", 
                  style: TextStyle(fontSize: 16),
                ),
            
                const SizedBox(height: 40),
            
                // Expanded(
                //   child: ListView(
                //     children: platforms.map((platform) {
                //       return CheckboxListTile(
                //         title: Text(platform),
                //         value: selectedPlatforms.contains(platform),
                //         onChanged: (bool? selected) {
                //           setState(() {
                //             if (selected == true) {
                //               selectedPlatforms.add(platform);
                //             } else {
                //               selectedPlatforms.remove(platform);
                //             }
                //           });
                //         },
                //       );
                //     }).toList(),
                //   ),
                // ),
        
                Wrap(
                  spacing: 10, // Space between buttons horizontally
                  runSpacing: 10, // Space between buttons vertically
                  children: platforms.map((platform) {
                    bool isSelected = selectedPlatforms.contains(platform);
                    
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (isSelected) {
                            selectedPlatforms.remove(platform);
                          } else {
                            selectedPlatforms.add(platform);
                          }
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xff3B4AEE) : Colors.transparent,
                          border: Border.all(
                            color: isSelected ? const Color(0xff3B4AEE) : Colors.grey,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min, // Make button width based on content
                          children: [
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isSelected ? Colors.black : Colors.transparent,
                                border: Border.all(
                                  color: isSelected ? Colors.black : Colors.grey,
                                  width: 2,
                                ),
                              ),
                              child: isSelected
                                ? const Icon(
                                    Icons.check,
                                    size: 16,
                                    color: Colors.white,
                                  )
                                : null,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              platform,
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
            
                const SizedBox(height: 30),
            
                // ElevatedButton(
                //   onPressed: _handlePlatforms,
                //   child: Text("Finalize"),
                // ),
        
                // Finalize Button
                TextButton(
                  onPressed: _handlePlatforms,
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
                    'Finalize',
                    style: TextStyle(color: Colors.white), 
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