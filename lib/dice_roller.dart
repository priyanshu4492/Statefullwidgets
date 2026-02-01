import 'package:flutter/material.dart';

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller> {
  var activediceimage = 'assets/images/dice-6.png';

  void rolldice() {
    setState(() {
      activediceimage = 'assets/images/dice-5.png';
    });
  }

  @override
  Widget build(context) {
    return ListView(
      scrollDirection: Axis.horizontal,
      children: [
        Image.asset(activediceimage, height: 400, width: 400),
        Padding(padding: EdgeInsetsGeometry.all(20)),
        TextButton(onPressed: rolldice, child: Text("click Me")),
        Container(height: 300, width: 300, color: Colors.deepPurple),

        //box2
        Container(height: 300, width: 300, color: Colors.deepPurple[400]),

        //box3
        Expanded(
          child: Container(
            height: 300,
            width: 300,
            color: Colors.deepPurple[200],
          ),
        ),
      ],
    );
  }
}
