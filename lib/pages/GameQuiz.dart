import 'package:flutter/material.dart';
import 'package:manage_ms/config/ColorApp.dart';
import 'package:manage_ms/config/ListQuestions.dart';
import 'package:manage_ms/models/Question.dart';

class GameQuiz extends StatefulWidget {
  const GameQuiz({super.key});

  @override
  State<GameQuiz> createState() => _GameQuizState();
}

class _GameQuizState extends State<GameQuiz> {

  int _score = 0;
  int _questionIndex = 0;
  final String MAUVAISE_REPONSE = "Mauvaise réponse";
  final String BONNE_REPONSE = "Bonne réponse";
  final String IMAGE_VRAI = "assets/images/vrai.jpg";
  final String IMAGE_FAUX = "assets/images/faux.jpg";

  final List<Question> _questions = APPDATA.listeQuestions;

  incrementerScore(){
    setState(() {
      _score++;
    });
  }

  nextQuestion(){
    setState(() {
      if(_questionIndex < _questions.length - 1){
        _questionIndex++;
      }else{
        showDialog(context: context,
            builder: (context){
              return AlertDialog(
                title: Text("Quiz terminé"),
                content: Text("Votre score est de $_score / ${_questions.length}"),
                actions: [
                  TextButton(
                      onPressed: (){
                        Navigator.pop(context);
                        Navigator.pop(context);
                      },
                      child: Text("OK")
                  )
                ],
              );
            }
        );
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Score : $_score'),
        backgroundColor: MainColor,
      ),
      body: Container(
          width: MediaQuery.of(context).size.width * 0.8,
          margin: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Column(
            children: [
              Text("Question numero ${_questionIndex + 1} / ${_questions.length}",
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20.0,),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    Image(
                      image: AssetImage(_questions[_questionIndex].fullPath),
                    ),
                    SizedBox(height: 10.0,),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        _questions[_questionIndex].questionText,
                        style: TextStyle(
                          fontSize: 16.0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20,),
              ElevatedButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                    ),
                    builder: (context) {
                      return Container(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text('Quelle est votre réponse ?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),)
                            ),
                            SizedBox(height: 20,),
                            ListTile(
                              onTap: (){
                                Navigator.pop(context);
                                //! Vérification de la réponse dans le cas vrai
                                if(_questions[_questionIndex].response){
                                  showDialog(
                                      context: context,
                                      builder: (context){
                                        return myDialog(context, BONNE_REPONSE, _questions[_questionIndex].explanation, IMAGE_VRAI);
                                      }
                                  );
                                  // Incrémentation du score si la réponse est correcte
                                  incrementerScore();
                                }else{
                                  showDialog(
                                      context: context,
                                      builder: (context){
                                        return myDialog(context, MAUVAISE_REPONSE, _questions[_questionIndex].explanation, IMAGE_FAUX);
                                      }
                                  );
                                }

                              },
                              title: Text("C'est vrai"),
                              leading: Icon(Icons.check_circle, color: Colors.green,),
                            ),
                            SizedBox(height: 20,),
                            ListTile(
                              onTap: (){
                                Navigator.pop(context);
                                //! Vérification de la réponse dans le cas vrai
                                if(!_questions[_questionIndex].response){
                                  showDialog(
                                      context: context,
                                      builder: (context){
                                        return myDialog(context, BONNE_REPONSE, _questions[_questionIndex].explanation, IMAGE_VRAI);
                                      }
                                  );
                                  // Incrémentation du score si la réponse est correcte
                                  incrementerScore();
                                }else{
                                  showDialog(
                                      context: context,
                                      builder: (context){
                                        return myDialog(context, MAUVAISE_REPONSE, _questions[_questionIndex].explanation, IMAGE_FAUX);
                                      }
                                  );
                                }
                              },
                              title: Text("C'est faux"),
                              leading: Icon(Icons.clear_rounded, color: Colors.red,),
                            ),
                            SizedBox(height: 20,),
                            ListTile(
                              onTap: (){
                                Navigator.pop(context);
                              },
                              title: Text("Je ne sais pas"),
                              leading: Icon(Icons.question_mark_outlined, color: Colors.blueAccent,),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
                child: Text("Je réponds"),
              )

            ],
          )
      ),
    );
  }

  Widget myBottomSheet(BuildContext context, String name) {
    return Container(
      height: 200,
      color: Colors.white,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(name),
            ElevatedButton(
              child: const Text('Close'),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
  // Boite de dialogue personnalisée
  Widget myDialog(BuildContext context, String typeReponse, String explanation, String imagePath) {
    return AlertDialog(
      title: Text(typeReponse),
      content: Container(
        height: 250,
        child: Column(
          children: [
            Image(image: AssetImage(imagePath)),
            SizedBox(height: 10,),
            Text(explanation),
          ],
        ),
      ),
      actions: [
        TextButton(
            onPressed: (){
              Navigator.pop(context);
              nextQuestion();
            },
            child: Text("OK")
        )
      ],
    );
  }

}
