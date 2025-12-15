import 'package:flutter/material.dart';
import 'dart:async';

class mycountdown extends StatefulWidget {
  const mycountdown({super.key});

  @override
  State<mycountdown> createState() => _MyCountdownState();
}

class _MyCountdownState extends State<mycountdown> {
  final TextEditingController _controller = TextEditingController();
  int remainingSeconds = 0;
  Timer? timer;
  bool isRunning = false;

  // 🔹 Hàm bắt đầu đếm ngược
  void _startTimer() {
    if (isRunning) return; // tránh bấm nhiều lần

    final input = int.tryParse(_controller.text);
    if (input == null || input <= 0) {
      _showTopToast('Vui lòng nhập số giây hợp lệ!');
      return;
    }

    setState(() {
      remainingSeconds = input;
      isRunning = true;
    });

    timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      if (remainingSeconds > 0) {
        setState(() {
          remainingSeconds--;
        });
      } else {
        t.cancel();
        setState(() {
          isRunning = false;
        });

        // Hiển thị thông báo khi hết thời gian
        _showTopToast('Hết thời gian!');
      }
    });
  }

  // 🔹 Hàm đặt lại
  void _resetTimer() {
    timer?.cancel();
    setState(() {
      remainingSeconds = 0;
      isRunning = false;
      _controller.clear();
    });
  }

  // 🔹 Chuyển số giây còn lại thành hh:mm:ss
  String get timeFormatted {
    final hours = remainingSeconds ~/ 3600;
    final minutes = (remainingSeconds % 3600) ~/ 60;
    final seconds = remainingSeconds % 60;

    final hoursStr = hours.toString().padLeft(2, '0');
    final minutesStr = minutes.toString().padLeft(2, '0');
    final secondsStr = seconds.toString().padLeft(2, '0');

    return "$hoursStr:$minutesStr:$secondsStr";
  }

  // 🔹 Hàm hiển thị thông báo nổi ở trên (giống toast)
  void _showTopToast(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.only(top: 10, left: 10, right: 10),
      ),
    );
  }

  // 🔹 Giao diện phần thân
  Widget myBody() {
    return Container(
      color: Colors.white,
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Nhập số giây cần đếm",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // Ô nhập số giây
          TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: "VD: 100",
            ),
            enabled: !isRunning, // khóa khi đang đếm
          ),

          const SizedBox(height: 30),

          // Hiển thị thời gian còn lại theo hh:mm:ss
          Text(
            timeFormatted,
            style: TextStyle(
              fontSize: 60,
              fontWeight: FontWeight.bold,
              color: isRunning
                  ? Colors.blue
                  : (remainingSeconds == 0 ? Colors.grey : Colors.black),
            ),
          ),

          const SizedBox(height: 40),

          // Hàng nút điều khiển
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: _startTimer,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                ),
                child: const Text(
                  "Bắt đầu",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              const SizedBox(width: 20),
              ElevatedButton(
                onPressed: _resetTimer,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                ),
                child: const Text(
                  "Đặt lại",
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
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 4: Bộ đếm thời gian'),
        backgroundColor: Colors.blue[100],
      ),

      body: myBody(),
    );
  }
}
