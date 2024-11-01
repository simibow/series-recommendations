import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'user_registration_model.dart';
import 'sign_up_name_page.dart';
import 'login_page.dart';

class SignUpPage extends StatefulWidget {
  final UserRegistration userRegistration =
      UserRegistration(username: '', email: '', password: '');

  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final FirebaseAuth _auth =
      FirebaseAuth.instance; // create an instance of the Firebase SDK
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance; // Firestore instance
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passController = TextEditingController();
  TextEditingController _repeatPassController = TextEditingController();
  TextEditingController _usernameController = TextEditingController();

  String _email = "";
  String _password = "";
  String _repeatPassword = "";
  String _username = "";

  // Function to check if username already exists in Firestore
  Future<bool> _isUsernameUnique(String username) async {
    final QuerySnapshot result = await _firestore
        .collection('users')
        .where('username', isEqualTo: username)
        .limit(1)
        .get();

    return result.docs.isEmpty; // Return true if no documents found
  }

  // create a new user with email and password as the authentication methods
  void _handleSignup() async {
    if (await _isUsernameUnique(_username)) {
      // Store data in the UserRegistration instance
      widget.userRegistration.email = _email;
      widget.userRegistration.password = _password;
      widget.userRegistration.username = _username;

      // Navigate to the next screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              SignUpNamePage(userRegistration: widget.userRegistration),
        ),
      );
    } else {
      // Username is not unique, show an error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content:
                Text("Username already exists. Please choose another one.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset:
          false, // prevent bottom overflow when you open the keyboard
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
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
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
                            color: const Color(0xffEEE83F),
                            border: Border.all(width: 1, color: Colors.grey),
                          ),
                          child: const Center(
                            child: Text(
                              '1',
                              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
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
                            color: Colors.white,
                            border: Border.all(width: 1, color: Colors.grey),
                          ),
                          child: const Center(
                            child: Text(
                              '2',
                              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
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
                            color: Colors.white,
                            border: Border.all(width: 1, color: Colors.grey),
                          ),
                          child: const Center(
                            child: Text(
                              '3',
                              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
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
                            color: Colors.white,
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

                    const Text(
                      "Sign Up",
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 32),
                    ),
        
                    const SizedBox(height: 20),
        
                    // Username Field
                    TextFormField(
                      controller: _usernameController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "Username",
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter a username";
                        }
                        return null;
                      },
                      onChanged: (value) {
                        setState(() {
                          _username = value;
                        });
                      },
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
                        if (value == null || value.isEmpty) {
                          return "Please enter your email";
                        }
                        return null;
                      },
                      onChanged: (value) {
                        setState(() {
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
                        if (value == null || value.isEmpty) {
                          return "Please enter a password";
                        }
                        return null;
                      },
                      onChanged: (value) {
                        setState(() {
                          _password = value;
                        });
                      },
                    ),
        
                    const SizedBox(height: 20),
        
                    // Repeat password field
                    TextFormField(
                      controller: _repeatPassController,
                      obscureText: true,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "Repeat Password",
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please re-enter your password";
                        } else if (value != _password) {
                          return "Passwords do not match";
                        }
                        return null;
                      },
                      onChanged: (value) {
                        setState(() {
                          _repeatPassword = value;
                        });
                      },
                    ),
        
                    const SizedBox(height: 30),

                    // Next Page Button
                    TextButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          _handleSignup();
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
                        'Next',
                        style: TextStyle(color: Colors.white), 
                      ),
                    ),

                    const SizedBox(height: 20),
        
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                      const Text("Already have an account?"),
                      const SizedBox(width: 5),
                      TextButton(
                        onPressed: () {
                          // Navigate to the login page
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginPage(),
                            ),
                          );
                        },
                        child: const Text("Sign in"),
                      ),
                    ])
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
