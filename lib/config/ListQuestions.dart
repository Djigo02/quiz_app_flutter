import 'package:manage_ms/models/Question.dart';

class APPDATA {
  static List<Question> listeQuestions = [
    Question(questionText: 'La devise de la Belgique est l\'union fait la force', response: true, explanation: 'Belle devise', imagePath: 'belgique.JPG'),
    Question(questionText: 'La lune va finir par tomber sur terre à cause de la gravité', response: false, explanation: 'Au contraire la lune s\'éloigne', imagePath: 'lune.jpg'),
    Question(questionText: 'La Russie est plus grande en superficie que Pluton', response: true, explanation: 'Elle est grande la russie', imagePath: 'russie.jpg'),
    Question(questionText: 'Nyctalope est une race naine d\'antilope', response: false, explanation: 'C’est une aptitude à voir dans le noir', imagePath: 'nyctalope.jpg'),
    Question(questionText: 'Le Commodore 64 est l\’oridnateur de bureau le plus vendu', response: true, explanation: 'C\'est l\'histoire', imagePath: 'commodore.jpg'),
    Question(questionText: 'Le nom du drapeau des pirates es black skull', response: false, explanation: 'Il est appelé Jolly Roger', imagePath: 'pirate.png'),
    Question(questionText: 'Haddock est le nom du chien Tintin', response: false, explanation: 'C\'est Milou', imagePath: 'tintin.jpg'),
    Question(questionText: 'La barbe des pharaons était fausse', response: true, explanation: 'A l\'époque déjà ils utilisaient des postiches', imagePath: 'pharaon.jpg'),
    Question(questionText: 'Au Québec tire toi une bûche veut dire viens viens t\'asseoir', response: true, explanation: 'La bûche, fameuse chaise de bucheron', imagePath: 'buche.jpg'),
    Question(questionText: 'Le module lunaire Eagle de possédait de 4Ko de Ram', response: true, explanation: 'Dire que je me plains avec mes 8GO de ram sur mon mac', imagePath: 'eagle.jpg'),
  ];
}

