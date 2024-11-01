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
      // save the login state so that the user doesn't have to login every time
      saveLoginState();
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
      resizeToAvoidBottomInset: false, // prevent bottom overflow when you open the keyboard
      appBar: AppBar(backgroundColor: const Color(0xFFDEECFB),),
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
            child: Form(
              key: _formKey,
              child: Column(
                children: [
        
                  const Text("Login", 
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 32),
                  ),
        
                  const SizedBox(height: 60),
        
                  // Email field
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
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
        
                  const SizedBox(height: 40),
        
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
        
                  const SizedBox(height: 40),
              
                  TextButton(
                    onPressed: () {
                      if(_formKey.currentState!.validate()) {
                        _handleLogin();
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
                      'Login',
                      style: TextStyle(color: Colors.white), 
                    ),
                  ),
        
                  const SizedBox(height: 40),
        
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account?"),
        
                      const SizedBox(width: 1),
        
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
      ),
    );
  }
}