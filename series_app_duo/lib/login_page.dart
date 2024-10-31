import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'user_registration_model.dart';
import 'sign_up_page.dart';
import 'homepage_test_page.dart';

Future<void> saveLoginState() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isLoggedIn', true);
}

class LoginPage extends StatefulWidget {
  late UserRegistration userRegistration; // Receive registration data from the previous screen

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final FirebaseAuth _auth = FirebaseAuth.instance; // create an instance of the Firebase SDK
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance; // Firestore instance
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passController = TextEditingController();

  String _email = "";
  String _password = "";


  // create a new user with email and password as the authentication methods
  void _handleLogin() async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(email: _email, password: _password);
      print("User logged in successfully: ${userCredential.user!.email}");

      // Navigate to the test homepage
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => HomepageTestPage(), // !!! replace here with the real one
        ),
      );
    }
    catch(e) {
      print("Error during sign in: $e");
    }
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [

                const Text("Login", 
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
                ),

                const SizedBox(height: 20),

                // Email field
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Email",
                  ),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return "Please enter your email";
                    }
                    return null;
                  },
                  onChanged: (value) {
                    setState((){
                      _email = value;
                    });
                  },
                ),

                const SizedBox(height: 20),

                // Password field
                TextFormField(
                  controller: _passController,
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Password",
                  ),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return "Please enter a password";
                    }
                    return null;
                  },
                  onChanged: (value) {
                    setState((){
                      _password = value;
                    });
                  },
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {
                    if(_formKey.currentState!.validate()) {
                      _handleLogin();
                    }
                  },
                  child: Text("Login"),
                ),

                Row(
                  children: [
                    const Text("Don't have an account?"),

                    const SizedBox(width: 5),

                    TextButton(
                      onPressed: () {
                        // Navigate to the login page
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignUpPage(),
                          ),
                        );
                      },
                      child: const Text('Sign up.'),
                    ),
                  ]
                  
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}