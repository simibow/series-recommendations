import 'package:flutter/material.dart';
import 'user_quiz_answers_model.dart';
import 'quiz_content_preference_page.dart';

class QuizSpecificGenrePage extends StatefulWidget {

  final UserQuizAnswers quizAnswers;

  // QuizSpecificGenrePage({required this.quizAnswers});
  const QuizSpecificGenrePage({Key? key, required this.quizAnswers}) : super(key: key);

  @override
  State<QuizSpecificGenrePage> createState() => _QuizSpecificGenrePageState();
}

class _QuizSpecificGenrePageState extends State<QuizSpecificGenrePage> {

  // all the genres except the user's favorite ones
  List<String> filteredGenres = [];

  @override
  void initState() {
    super.initState();
    _loadFilteredGenres();
  }

  Future<void> _loadFilteredGenres() async {
    filteredGenres = await widget.quizAnswers.getFilteredGenres();
    setState(() {}); // Trigger a rebuild with the filtered genres
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, 
      appBar: AppBar(
        backgroundColor: const Color(0xFFDEECFB), 
        title: const Text("Recommendation quiz"),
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
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min, // Allow Column to adapt to its content size
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),
              
                  const Text("Okay, choose which genre you want to try!",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
              
                  const SizedBox(height: 80),
              
                  // Expanded(
                  //   child: Container(
                  //     child: filteredGenres.isNotEmpty
                  //       ? ListView.builder(
                  //           itemCount: filteredGenres.length,
                  //           itemBuilder: (context, index) {
                  //             return ListTile(
                  //               title: Text(filteredGenres[index]),
                  //               onTap: () {
                  //                 widget.quizAnswers.genres.add(filteredGenres[index]); // Store selected genre in the user answers object
                  //                 Navigator.push(
                  //                   context,
                  //                   MaterialPageRoute(
                  //                     builder: (context) => QuizContentPreferencePage(quizAnswers: widget.quizAnswers),
                  //                   ),
                  //                 );
                  //               },
                  //             );
                  //           },
                  //         )
                  //       : CircularProgressIndicator(),
                  //   ),
                  // ),
                  Container(
                    padding: const EdgeInsets.all(16.0), // Add some padding around the list
                    child: filteredGenres.isNotEmpty
                      ? Wrap(
                          spacing: 16, // Space between buttons horizontally
                          runSpacing: 16, // Space between buttons vertically
                          children: filteredGenres.map((genre) {
                            bool isSelected = widget.quizAnswers.genres.contains(genre);
                            
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  widget.quizAnswers.genres.clear(); // Clear previous selection for single-select
                                  widget.quizAnswers.genres.add(genre); // Add the selected genre
                                });
                                  
                                // Navigate to the next page after selection
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => QuizContentPreferencePage(quizAnswers: widget.quizAnswers),
                                  ),
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                                decoration: BoxDecoration(
                                  color: const Color(0xff3B4AEE),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  genre,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        )
                      : const Center(child: CircularProgressIndicator()),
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