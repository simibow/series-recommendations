import 'package:flutter/material.dart';
import 'user_registration_model.dart';
import 'sign_up_platforms_page.dart';

class SignUpGenresPage extends StatefulWidget {
  final UserRegistration userRegistration; // Receive registration data from the previous screen

  SignUpGenresPage({required this.userRegistration});

  @override
  _SignUpGenresPageState createState() => _SignUpGenresPageState();
}

class _SignUpGenresPageState extends State<SignUpGenresPage> {

  final List<String> genres = ["Action", "Action & Adventure", "Adult", "Adventure", "Animation", "Anime", "Biography", "Comedy", "Crime", "Documentary", "Drama", "Family", "Fantasy", "Food", "Game Show", "History", "Horror", "Kids", "Music", "Musical", "Mystery", "Nature", "News", "Reality", "Romance", "Sci-Fi & Fantasy", "Science Fiction", "Soap", "Sports", "Supernatural", "Talk", "Thriller", "Travel", "TV Movie", "War", "War & Politics", "Western"];
  List<String> selectedGenres = [];

  void _handleGenres() {

    widget.userRegistration.favoriteGenres = selectedGenres;

    // Navigate to the next screen, passing along the updated registration data
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SignUpPlatformsPage(userRegistration: widget.userRegistration),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
          
              const Text("Favorite genres", 
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
              ),
          
              const SizedBox(height: 20),

              const Text("Select all of those that you love watching.", 
                style: TextStyle(fontSize: 16),
              ),
          
              const SizedBox(height: 20),
          
              Expanded(
                child: ListView(
                  children: genres.map((genre) {
                    return CheckboxListTile(
                      title: Text(genre),
                      value: selectedGenres.contains(genre),
                      onChanged: (bool? selected) {
                        setState(() {
                          if (selected == true) {
                            selectedGenres.add(genre);
                          } else {
                            selectedGenres.remove(genre);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
          
              const SizedBox(height: 20),
          
              ElevatedButton(
                onPressed: _handleGenres,
                child: Text("Next"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}