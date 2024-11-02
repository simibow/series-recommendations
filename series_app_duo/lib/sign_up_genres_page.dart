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

  final List<String> genres = ["Action", "Action & Adventure", "Adult", "Adventure", "Animation", "Anime", "Biography", "Comedy", "Crime", "Documentary", "Drama", "Family", "Fantasy", "Food", "Game Show", "History", "Horror", "Kids", "Music", "Mystery", "Nature", "News", "Reality", "Romance", "Sci-Fi & Fantasy", "Science Fiction", "Soap", "Sports", "Supernatural", "Talk", "Thriller", "Travel", "TV Movie", "War", "War & Politics", "Western"];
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
        child: SingleChildScrollView(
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
                          color: const Color(0xffEEE83F),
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
              
                  const Text("Favorite genres", 
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 32),
                  ),
              
                  const SizedBox(height: 20),
          
                  const Text("Select all of those that you love watching.", 
                    style: TextStyle(fontSize: 16),
                  ),
              
                  const SizedBox(height: 40),
              
                  // Expanded(
                  //   child: ListView(
                  //     children: genres.map((genre) {
                  //       return CheckboxListTile(
                  //         title: Text(genre),
                  //         value: selectedGenres.contains(genre),
                  //         onChanged: (bool? selected) {
                  //           setState(() {
                  //             if (selected == true) {
                  //               selectedGenres.add(genre);
                  //             } else {
                  //               selectedGenres.remove(genre);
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
                    children: genres.map((genre) {
                      bool isSelected = selectedGenres.contains(genre);
                      
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            if (isSelected) {
                              selectedGenres.remove(genre);
                            } else {
                              selectedGenres.add(genre);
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
                                genre,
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
                  //   onPressed: _handleGenres,
                  //   child: Text("Next"),
                  // ),

                  // Next Page Button
                  TextButton(
                    onPressed: _handleGenres,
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