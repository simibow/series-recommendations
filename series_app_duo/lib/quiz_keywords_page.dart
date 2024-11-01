import 'package:flutter/material.dart';
import 'user_quiz_answers_model.dart';
import 'quiz_content_preference_page.dart';

class QuizKeywordPage extends StatelessWidget {

  final UserQuizAnswers quizAnswers;

  QuizKeywordPage({required this.quizAnswers});

  String? selectedKeyword;
  List<String> correspondingGenres = [];

  final Map<String, List<String>> keywordGenreMap = {
    'On the edge of my seat': ['Thriller', 'Crime', 'Action', 'Mystery'],
    'Warm and fuzzy': ['Romance', 'Comedy'],
    'Educated': ['Documentary', 'Biography', 'History', 'War & Politics'],
    'Family fun': ['Family', 'Animation', 'Adventure', 'Reality', 'Game Show', 'Musical', 'Music'],
    'Epic': ['Fantasy', 'Action & Adventure', 'Sci-Fi & Fantasy'],
    'Halloween vibes': ['Horror', 'Supernatural'],
    'Engaged': ['Action', 'Adventure'],
    'Weeb': ['Anime'],
    'Inspired': ['Sci-Fi', 'Fantasy'],
    'Excited': ['Anime', 'Animation', 'Adventure', 'Fantasy'],
    'Intrigued': ['Drama', 'Mystery', 'Crime'],
    'Wanderlust': ['Travel', 'Adventure', 'Nature']
  };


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
            Text("Choose the keyword that best represents how you want to feel!"),
        
            const SizedBox(height: 20),
        
            Expanded(
              child: ListView.builder(
                itemCount: keywordGenreMap.keys.length,
                itemBuilder: (context, index) {
                  String keyword = keywordGenreMap.keys.elementAt(index);
                  return ListTile(
                    title: Text(keyword),
                    onTap: () {
                      // Update quizAnswers with mapped genres based on selected keyword
                      quizAnswers.genres = keywordGenreMap[keyword]!;
        
                      // Navigate to the next screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => QuizContentPreferencePage(quizAnswers: quizAnswers),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

