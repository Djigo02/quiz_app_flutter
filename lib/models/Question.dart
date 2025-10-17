class Question {
  String questionText;
  bool response;
  String explanation;
  String imagePath;
  Question({required this.questionText, required this.response, required this.explanation, required this.imagePath});

  get fullPath => "assets/images/$imagePath";

}