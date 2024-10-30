import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

final List<String> allGenres = ["Action", "Action & Adventure", "Adult", "Adventure", "Animation", "Anime", "Biography", "Comedy", "Crime", "Documentary", "Drama", "Family", "Fantasy", "Food", "Game Show", "History", "Horror", "Kids", "Music", "Musical", "Mystery", "Nature", "News", "Reality", "Romance", "Sci-Fi & Fantasy", "Science Fiction", "Soap", "Sports", "Supernatural", "Talk", "Thriller", "Travel", "TV Movie", "War", "War & Politics", "Western"];

class UserQuizAnswers {
  List<String> genres; // the genres the user's answers are mapped to
  List<String> contentType; // e.g. movie, tv series

  UserQuizAnswers({
    this.genres = const [],
    this.contentType = const []
  });

  // In case the user wants to watch their favorite genres, this function is called
  // It populates the UserQuizAnswers's genres array with the currently authenticated user's favorite genres by fetching them from Firebase
  Future<void> userChoosesFavoriteGenres() async {
    String uid = FirebaseAuth.instance.currentUser!.uid;
    DocumentSnapshot userDoc = await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (userDoc.exists && userDoc.data() != null) {
      final favoriteGenres = List<String>.from(userDoc['favoriteGenres'] ?? []);
      this.genres = favoriteGenres; 
    }
  }

  // In case the user wants to try a new genre, call this function
  // Returns all genres, except the user's favorites
  Future<List<String>> getFilteredGenres() async {
    String uid = FirebaseAuth.instance.currentUser!.uid;
    DocumentSnapshot userDoc = await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (userDoc.exists && userDoc.data() != null) {
      List<String> favoriteGenres = List<String>.from(userDoc['favoriteGenres'] ?? []);
      
      // Filter out favorite genres from the allGenres list
      List<String> filteredGenres = allGenres.where((genre) => !favoriteGenres.contains(genre)).toList();
      return filteredGenres;
    }
    return allGenres; // Return all genres if no favorites are found
  }
}