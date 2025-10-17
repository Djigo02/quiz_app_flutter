import 'package:flutter/material.dart';
import 'package:manage_ms/models/Operateur.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final int length = 2;
  final List<Operateur> operateurs = [
    Operateur(name: "Orange Money", logoPath: "assets/images/om.png"),
    Operateur(name: "Wave", logoPath: "assets/images/wave.png"),
    Operateur(name: "Wizall Money", logoPath: "assets/images/wizall.png"),
  ];

  Operateur? selectedOperateur;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: length,
        child: Scaffold(
          appBar: AppBar(
            title: Text("Manage MS"),
            centerTitle: true,
            bottom: TabBar(
              tabs: [
                Tab(icon: Icon(Icons.send_to_mobile_rounded, size: 30,), text: "Envoie",),
                Tab(icon: Icon(Icons.transit_enterexit_outlined, size: 30,), text: "Retrait",),
              ],
            ),
          ),
          body: TabBarView(
              children: [
                SingleChildScrollView(
                    child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                          padding: EdgeInsets.all(20),
                          child: TextField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: 'Montant',
                            ),
                          )
                      ),
                      Padding(
                        padding: EdgeInsets.all(20),
                        child: Row(
                          children: operateurs.map(
                              (operateur) {
                                return Container(
                                  margin: EdgeInsets.only(right: 20),
                                  child: Column(
                                    children: [
                                      CircleAvatar(
                                        backgroundImage: AssetImage(operateur.logoPath),
                                        radius: 30,
                                      ),
                                      Text(operateur.name),
                                      Radio(value: operateur, groupValue: selectedOperateur, onChanged: (value){
                                        setState(() {
                                          selectedOperateur = value;
                                        });
                                      }),
                                    ],
                                  ),
                                );
                              }
                        ).toList(),
                        )
                      )
                    ],
                  ),
                ),
                Center(child: Text("Retrait"),),
              ]
          ),
        )
    );
  }
}

