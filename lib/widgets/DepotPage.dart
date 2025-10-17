import 'package:flutter/material.dart';

import '../models/Operateur.dart';
class DepotPage extends StatefulWidget {
  const DepotPage({super.key});

  @override
  State<DepotPage> createState() => _DepotPageState();
}

class _DepotPageState extends State<DepotPage> {

  final List<Operateur> operateurs = [
    Operateur(name: "Orange Money", logoPath: "assets/images/om.png"),
    Operateur(name: "Wave", logoPath: "assets/images/wave.png"),
    Operateur(name: "Wizall Money", logoPath: "assets/images/wizall.png"),
  ];

  Operateur? selectedOperateur;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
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
    );
  }
}
