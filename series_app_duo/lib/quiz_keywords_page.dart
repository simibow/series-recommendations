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
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Allow Column to adapt to its content size
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Choose the keyword that best represents how you want to feel!",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
            
                const SizedBox(height: 80),
            
                // Expanded(
                //   child: ListView.builder(
                //     itemCount: keywordGenreMap.keys.length,
                //     itemBuilder: (context, index) {
                //       String keyword = keywordGenreMap.keys.elementAt(index);
                //       // return ListTile(
                //       //   title: Text(keyword),
                //       //   onTap: () {
                //       //     // Update quizAnswers with mapped genres based on selected keyword
                //       //     quizAnswers.genres = keywordGenreMap[keyword]!;
                              
                //       //     // Navigate to the next screen
                //       //     Navigator.push(
                //       //       context,
                //       //       MaterialPageRoute(
                //       //         builder: (context) => QuizContentPreferencePage(quizAnswers: quizAnswers),
                //       //       ),
                //       //     );
                //       //   },
                //       // );
                //       return Padding(
                //         padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0), 
                //         child: GestureDetector(
                //           onTap: () {
                //             // Update quizAnswers with mapped genres based on selected keyword
                //             quizAnswers.genres = keywordGenreMap[keyword]!;

                //             // Navigate to the next screen
                //             Navigator.push(
                //               context,
                //               MaterialPageRoute(
                //                 builder: (context) => QuizContentPreferencePage(quizAnswers: quizAnswers),
                //               ),
                //             );
                //           },
                //           child: Container(
                //             padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8), 
                //             decoration: BoxDecoration(
                //               color: const Color(0xff3B4AEE), 
                //               borderRadius: BorderRadius.circular(10), 
                //             ),
                //             child: Text(
                //               keyword,
                //               style: const TextStyle(
                //                 fontSize: 16,
                //                 color: Colors.white, 
                //               ),
                //             ),
                //           ),
                //         ),
                //       );
                //     },
                //   ),
                // ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Wrap(
                      spacing: 20, // Horizontal space between buttons
                      runSpacing: 20, // Vertical space between rows of buttons
                      children: keywordGenreMap.keys.map((keyword) {
                        return GestureDetector(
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
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                            decoration: BoxDecoration(
                              color: const Color(0xff3B4AEE),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              keyword,
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

