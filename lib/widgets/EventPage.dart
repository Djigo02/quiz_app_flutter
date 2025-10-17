import 'package:flutter/material.dart';

class Eventpage extends StatelessWidget {
  const Eventpage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 100,
              color: Colors.green,
            ),
            Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 500,
                        color: Colors.yellowAccent,
                      ),
                      Container(
                        width: double.infinity,
                        height: 300,
                        color: Colors.amber,
                      ),
                    ],
                  ),
                )
            ),
            Container(
              width: double.infinity,
              height: 100,
              color: Colors.green,
            ),
          ],
        )
    );
  }
}
