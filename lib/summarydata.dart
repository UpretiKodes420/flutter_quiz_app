import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_appii/question_identifier.dart';

//[{index:i,question:questions,choosen:choosen,actual,actual}
class SummaryData extends StatelessWidget {
  final List<Map<String, Object>> summaryStat;
  const SummaryData({super.key, required this.summaryStat});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      height: 300,
      child: SingleChildScrollView(
        child: Column(
          //mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: summaryStat.map((data) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                QuestionIdentifier(
                  data["choosen_answer"] == data["correct_answer"]
                      ? true
                      : false,
                  data["question_index"] as int,
                ),
                SizedBox(width: 10),
                //Text((((data["question_index"]) as int) + 1).toString()),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data["question"].toString(),
                        style: GoogleFonts.lato(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        data["choosen_answer"].toString(),
                        textAlign: TextAlign.center,
                        style: GoogleFonts.lato(
                          fontStyle: FontStyle.italic,
                          fontSize: 15,
                          color:
                              data["choosen_answer"] == data["correct_answer"]
                              ? const Color.fromARGB(255, 77, 216, 130)
                              : const Color.fromARGB(255, 208, 98, 98),
                        ),
                      ),
                      Text(
                        data["correct_answer"].toString(),
                        textAlign: TextAlign.center,
                        style: GoogleFonts.lato(
                          fontStyle: FontStyle.italic,
                          fontSize: 15,
                          color: const Color.fromARGB(255, 77, 216, 130),
                        ),
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
