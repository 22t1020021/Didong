import 'package:flutter/material.dart';
import 'package:flutter_exercises_collection/widgets/app_drawer.dart';

class mycount extends StatefulWidget {
  const mycount({super.key});

  @override
  State<mycount> createState() => _MyCounterAppState();
}

class _MyCounterAppState extends State<mycount> {
  int counter = 0;             
  Color numberColor = Colors.black;

  void _increase() {
    setState(() {
      counter++;
      numberColor = Colors.green; 
    });
  }

  void _decrease() {
    setState(() {
      counter--;
      numberColor = Colors.red; 
    });
  }

  void _reset() {
    setState(() {
      counter = 0;
      numberColor = Colors.black; 
    });
  }


  Widget myBody() {
    return Container(
      color: Colors.white,
      width: double.infinity,
      padding:  EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Gia tri hien tai",
            style: TextStyle(fontSize: 26),
          ),
          SizedBox(height: 30),
          Text(
            "$counter",
            style: TextStyle(
              fontSize: 70,
              color: numberColor,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              ElevatedButton(
                onPressed: _decrease,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding:
                       EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                ),
                child:  Text(
                  "- Giảm",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
               SizedBox(width: 20),


              ElevatedButton(
                onPressed: _reset,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                ),
                child:  Text(
                  "Đặt lại",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(width: 20),

              ElevatedButton(
                onPressed: _increase,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
                child:  Text(
                  "+ Tăng",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 3: Đếm số'),
        backgroundColor: Colors.blue[100],
      ),
      // QUAN TRỌNG: Gọi lại AppDrawer ở đây
      drawer: const AppDrawer(), 
      body: myBody(),
    );
  }
}
