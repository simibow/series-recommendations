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
      appBar: AppBar(backgroundColor: const Color(0xFFDEECFB), title: const Text("Recommendation quiz"),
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Okay, choose which genre you want to try!"),
            Expanded(
              child: Container(
                child: filteredGenres.isNotEmpty
                  ? ListView.builder(
                      itemCount: filteredGenres.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(filteredGenres[index]),
                          onTap: () {
                            widget.quizAnswers.genres.add(filteredGenres[index]); // Store selected genre in the user answers object
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => QuizContentPreferencePage(quizAnswers: widget.quizAnswers),
                              ),
                            );
                          },
                        );
                      },
                    )
                  : CircularProgressIndicator(),
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}