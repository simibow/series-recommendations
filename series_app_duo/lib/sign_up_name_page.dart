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
      appBar: AppBar(),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [

                const Text("Getting started", 
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
                ),

                const SizedBox(height: 20),

                const Text("We would like to get to know you first.", 
                  style: TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 20),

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

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: _handleDisplayName,
                  child: Text("Next"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}