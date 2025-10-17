import 'package:flutter/material.dart';
import 'package:manage_ms/config/ColorApp.dart';
import 'package:manage_ms/pages/GameQuiz.dart';

class Quizapp extends StatelessWidget {
  Quizapp({super.key});

  final String message = "Quand un philosophe me repond, je ne comprends plus ma question!";

  final String btnStartContent = "Commencer le quiz";


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Quiz App"),
        backgroundColor: MainColor,
      ),
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width*0.8,
          height: 350,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Card(
            color: MainColor,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image(
                    image: AssetImage('assets/images/cover.jpg'),
                ),
                Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text(message,
                        style: TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.bold
                        )
                    )
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(context,
                      MaterialPageRoute(builder: (context) => GameQuiz())
                    );
                  },
                  child: Text(btnStartContent,
                    style: TextStyle(
                        fontWeight: FontWeight.bold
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
