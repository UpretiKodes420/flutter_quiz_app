import 'package:flutter/material.dart';
import 'package:quiz_appii/summary.dart';
import 'package:quiz_appii/answerbutton.dart';
import 'package:quiz_appii/data/quizdata.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'package:quiz_appii/summary.dart';

class Questions extends StatefulWidget {
  const Questions({super.key});

  @override
  State<Questions> createState() => _QuestionsState();
}

class _QuestionsState extends State<Questions> {
  int questionCounter = 0;
  int endTracer = questions.length - 1;
  bool finishedVerifier = false;
  int scoreCounter = 0;
  List<String> choosenAnswer = [];

  void changeQuestion(String choosenAns) {
    choosenAnswer.add(choosenAns);
    //print(questions[questionCounter].options[0]);
    if (questionCounter < endTracer) {
      finishedVerifier = false;
      scoreCounter = questions[questionCounter].options[0] == choosenAns
          ? ++scoreCounter
          : scoreCounter;
      //print(choosenAns);
      setState(() {
        questionCounter++;
      });
    } else {
      setState(() {
        finishedVerifier = true;
      });
    }
    //print(choosenAnswer);
  }

  @override
  Widget build(BuildContext context) {
    var currentQuestion = questions[questionCounter];
    return finishedVerifier == true
        ? Summary(choosenAnswer, scoreCounter)
        : SizedBox(
            width: double.infinity,
            //height:double.infinity,
            child: Container(
              margin: EdgeInsets.all(10),
              child: Container(
                margin: EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      textAlign: TextAlign.center,
                      currentQuestion.question,
                      style: GoogleFonts.lato(
                        textStyle: TextStyle(
                          fontSize: 24,
                          letterSpacing: 0.5,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(135, 255, 255, 255),
                        ),
                      ),
                    ),

                    SizedBox(height: 20),
                    ...currentQuestion.shuffledAnswers().map((items) {
                      return AnswerButton(items, () => changeQuestion(items));
                    }),

                    //AnswerButton(currentQuestion.options[0],(){}),
                    //SizedBox(height: 20),
                    //AnswerButton(currentQuestion.options[1],(){}),
                    //SizedBox(height: 20),
                    //AnswerButton(currentQuestion.options[2],(){}),
                    //SizedBox(height: 20),
                    //AnswerButton(currentQuestion.options[3],(){}),
                  ],
                ),
              ),
            ),
          );
  }
}
