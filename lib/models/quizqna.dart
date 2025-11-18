class QuizQnA {
  const QuizQnA(this.question, this.options);
  final String question;
  final List<String> options;

  List<String> shuffledAnswers() {
    final List<String> shuffledList = List.of(options);
    shuffledList.shuffle();
    return shuffledList;
  }
}
