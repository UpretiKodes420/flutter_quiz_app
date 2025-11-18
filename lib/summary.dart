import 'package:flutter/material.dart';
import 'package:quiz_appii/questions.dart';
import 'package:quiz_appii/summarydata.dart';
import 'package:quiz_appii/data/quizdata.dart';
import 'package:google_fonts/google_fonts.dart';

class Summary extends StatefulWidget {
  final List<String> userAnswers;
  final int score;
  const Summary(this.userAnswers, this.score, {super.key});

  @override
  State<Summary> createState() => _SummaryState();
}

class _SummaryState extends State<Summary> {
  bool restartquiz = false;
  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summaryStat = [];

    for (int i = 0; i < widget.userAnswers.length; i++) {
      summaryStat.add({
        "question_index": i,
        "question": questions[i].question,
        "correct_answer": questions[i].options[0],
        "choosen_answer": widget.userAnswers[i],
      });
    }
    return summaryStat;
  }

  void reStartQuiz() {
    setState(() {
      restartquiz = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return restartquiz == false
        ? Container(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "you answered ${widget.score} out of ${widget.userAnswers.length} correctly",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.lato(
                    textStyle: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: const Color.fromARGB(255, 77, 216, 130),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                SummaryData(summaryStat: getSummaryData()),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: reStartQuiz,
                      label: Text("Restart Quiz"),
                      icon: Icon(Icons.restart_alt_outlined),
                    ),
                  ],
                ),
              ],
            ),
          )
        : Questions();
  }
}
