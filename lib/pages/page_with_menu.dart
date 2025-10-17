import 'package:flutter/material.dart';
import 'package:manage_ms/widgets/DepotPage.dart';
import 'package:manage_ms/widgets/EventPage.dart';
import 'package:manage_ms/widgets/MenuDrawer.dart';

import 'QuizApp.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  int _index = 0;
  final _pages = [
    DepotPage(),
    Eventpage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      drawer: Drawer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Container(
                width: double.infinity,
                height: 200,
                child: Center(
                  child: Text(
                    "MENU",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("Menu principal"),
              onTap: (){
                setState(() {
                  _index = 0;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.event),
              title: Text("Evenement page"),
              onTap: (){
                setState(() {
                  _index = 1;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.question_mark),
              title: Text("Quiz App"),
              onTap: (){
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => Quizapp())
                );
              },
            ),

          ],
        ),
      ),
      body: _pages[_index],
    );
  }
}
