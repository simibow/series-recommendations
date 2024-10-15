import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'user.dart';

class DatabaseTestPage extends StatefulWidget {
  @override
  _DatabaseTestPageState createState() => _DatabaseTestPageState();
}

class _DatabaseTestPageState extends State<DatabaseTestPage> {
  // Method to fetch the user data from Firestore
  Future<User?> fetchUser() async {
    try {
      DocumentSnapshot userDoc =
          await FirebaseFirestore.instance.collection('users').doc('admin').get();
      if (userDoc.exists) {
        // Convert Firestore data into a User object
        return User.fromFirestore(userDoc.data() as Map<String, dynamic>, userDoc.id);
      }
    } catch (e) {
      print("Error fetching user: $e");
    }
    return null; // Return null if no data found or error occurred
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User Details'),
      ),
      body: FutureBuilder<User?>(
        future: fetchUser(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data == null) {
            return Center(child: Text("No user data found"));
          }

          // Display user data
          User user = snapshot.data!;
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Username: ${user.username}', style: TextStyle(fontSize: 18)),
                Text('Name: ${user.name}', style: TextStyle(fontSize: 18)),
                Text('Password: ${user.password}', style: TextStyle(fontSize: 18)),
                SizedBox(height: 10),
                Text('Genres:', style: TextStyle(fontSize: 18)),
                ...user.genres.map((genre) => Text(genre, style: TextStyle(fontSize: 18))).toList(),
                SizedBox(height: 10),
                Text('Platforms:', style: TextStyle(fontSize: 18)),
                ...user.platforms.map((platform) => Text(platform, style: TextStyle(fontSize: 18))).toList(),
              ],
            ),
          );
        },
      ),
    );
  }
}