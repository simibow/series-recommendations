import 'package:flutter/material.dart';
import 'user_registration_model.dart';
import 'sign_up_genres_page.dart';

class SignUpNamePage extends StatefulWidget {
  final UserRegistration userRegistration; // Receive registration data from the previous screen

  SignUpNamePage({required this.userRegistration});

  @override
  _SignUpNamePageState createState() => _SignUpNamePageState();
}

class _SignUpNamePageState extends State<SignUpNamePage> {

  final _formKey = GlobalKey<FormState>();
  TextEditingController _nameController = TextEditingController();

  void _handleDisplayName() {
    if (_formKey.currentState!.validate()) {
      // Update the userRegistration model with the display name
      widget.userRegistration.displayName = _nameController.text;

      // Navigate to the next screen, passing along the updated registration data
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SignUpGenresPage(userRegistration: widget.userRegistration),
        ),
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
                        color: Colors.grey,
                        border: Border.all(width: 1, color: Colors.grey),
                      ),
                      child: const Center(
                        child: Text(
                          '1',
                          style: TextStyle(color: Color.fromARGB(255, 42, 40, 40), fontWeight: FontWeight.bold),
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

                const Text("Getting started", 
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 32),
                ),
      
                const SizedBox(height: 20),
      
                const Text("How would you like to be called?", 
                  style: TextStyle(fontSize: 16),
                ),
      
                const SizedBox(height: 80),
      
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Name",
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your name";
                    }
                    return null;
                  },
                ),
      
                // ElevatedButton(
                //   onPressed: _handleDisplayName,
                //   child: Text("Next"),
                // ),
      
                const SizedBox(height: 200),
      
                // Next Page Button
                TextButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _handleDisplayName();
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
              ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}