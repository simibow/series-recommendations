import 'package:cloud_firestore/cloud_firestore.dart';

// Class representing a user
class User {
  final String username;
  final String name;
  final String password;
  final List<String> genres;
  final List<String> platforms;

  User({
    required this.username,
    required this.name,
    required this.password,
    required this.genres,
    required this.platforms,
  });

  factory User.fromFirestore(Map<String, dynamic> data, String id) {
    return User(
      username: data['username'],
      name: data['name'],
      password: data['password'],
      genres: List<String>.from(data['genres']),
      platforms: List<String>.from(data['platforms']),
    );
  }
}