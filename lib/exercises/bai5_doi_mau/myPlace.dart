import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_exercises_collection/widgets/app_drawer.dart';

class myPlace extends StatefulWidget {
  const myPlace({super.key});

  @override
  State<myPlace> createState() => _myPlaceState();
}

class _myPlaceState extends State<myPlace> {
    Color bgcolor = Colors.white;
    String bgcolorstring = 'white';
    List<Color> lst = [
    Colors.pink, Colors.white, Colors.green, Colors.blue, Colors.red
  ];

  List<String> lststring = [
    'pink','white','green','blue','red'
  ] ;

  void _changeColor(){
    var rand = Random();
    var randnum = rand.nextInt(lst.length);
    setState(() {
      bgcolor = lst[randnum];
      bgcolorstring = lststring[randnum];
    });
  }

void _resetColor() {
    setState(() {
      bgcolor = Colors.white;
      bgcolorstring = 'white';
    });
  }

  Widget mybody(){
    return Container(
      decoration: BoxDecoration(
        color: bgcolor,
      ),
      child: Column(
        children: [
          Text("Mau hien tai"),
          Text(bgcolorstring),
          Row(children: [
            ElevatedButton(onPressed:
                _changeColor, child: Text("thay doi")),
            ElevatedButton(onPressed:_resetColor, child: Text("reset"))
          ],)
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 5: Change color'),
        backgroundColor: Colors.blue[100],
      ),
      // QUAN TRỌNG: Gọi lại AppDrawer ở đây
      drawer: const AppDrawer(), 
      body: mybody(),
    );
  }
}
