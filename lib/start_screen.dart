import 'package:flutter/material.dart';
//import 'package:quiz_appii/quiz.dart';

class StartScreen extends StatelessWidget {
  final void Function() changescr;
  const StartScreen(this.changescr, {super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        //mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            "assets/images/quiz-logo.png",
            width: 300,
            color: Color.fromARGB(126, 246, 247, 247),
          ),
          SizedBox(height: 20),
          Text(
            "Getting Started With Flutter!!",
            style: TextStyle(fontSize: 25, color: Colors.white),
          ),
          SizedBox(height: 25),
          ElevatedButton.icon(
            onPressed: () {
              changescr();
            },

            label: Text("Start Quiz"),
            icon: Icon(Icons.arrow_right_alt),
          ),
        ],
      ),
    );
  }
}
