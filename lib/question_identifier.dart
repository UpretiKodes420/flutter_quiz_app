import 'package:flutter/material.dart';

class QuestionIdentifier extends StatelessWidget {
  final bool iscorrect;
  final int questionIndex;
  const QuestionIdentifier(this.iscorrect, this.questionIndex, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      width: 30,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: iscorrect
            ? const Color.fromARGB(255, 205, 153, 223)
            : Colors.purpleAccent,
      ),
      child: Text(
        (questionIndex + 1).toString(),
        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
      ),
    );
  }
}
