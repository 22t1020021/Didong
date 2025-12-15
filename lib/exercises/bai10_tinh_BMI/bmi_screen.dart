// exercises/exercise_12/screens/bmi_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_exercises_collection/widgets/app_drawer.dart';

class BMIScreen extends StatefulWidget {
  static const String routeName = '/ex12_bmi';

  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  // Controller để lấy dữ liệu nhập vào
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  // Biến lưu kết quả
  double? _bmiResult;
  String _classification = '';

  void _calculateBMI() {
    // 1. Lấy dữ liệu từ controller
    String heightText = _heightController.text;
    String weightText = _weightController.text;

    // 2. Kiểm tra dữ liệu rỗng
    if (heightText.isEmpty || weightText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập đầy đủ chiều cao và cân nặng!')),
      );
      return;
    }

    // 3. Chuyển đổi sang số và tính toán
    try {
      // Thay thế dấu phẩy thành dấu chấm đề phòng người dùng nhập sai định dạng
      double height = double.parse(heightText.replaceAll(',', '.')); 
      double weight = double.parse(weightText.replaceAll(',', '.'));

      if (height <= 0 || weight <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
           const SnackBar(content: Text('Số liệu phải lớn hơn 0')),
        );
        return;
      }

      // Công thức BMI = Cân nặng / (Chiều cao * Chiều cao)
      // Lưu ý: Chiều cao trong ảnh đơn vị là (m)
      double bmi = weight / (height * height);

      // 4. Phân loại
      String resultType = '';
      if (bmi < 18.5) {
        resultType = 'Thiếu cân';
      } else if (bmi < 25) { // Tức là từ 18.5 đến 24.9
        resultType = 'Bình thường';
      } else if (bmi < 30) { // Tức là từ 25 đến 29.9
        resultType = 'Thừa cân';
      } else {
        resultType = 'Béo phì';
      }

      // 5. Cập nhật giao diện
      setState(() {
        _bmiResult = bmi;
        _classification = resultType;
      });
      
      // Ẩn bàn phím sau khi tính xong
      FocusScope.of(context).unfocus();

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập đúng định dạng số!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50, // Màu nền nhạt như ảnh
      appBar: AppBar(
        title: const Text('Tính chỉ số BMI', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Ảnh minh họa hoặc Logo (nếu muốn giống ảnh thì bỏ qua hoặc thêm vào)
            
            // --- Input Chiều cao ---
            TextField(
              controller: _heightController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Chiều cao (m)',
                hintText: 'VD: 1.7',
                prefixIcon: const Icon(Icons.height, color: Colors.teal),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),

            // --- Input Cân nặng ---
            TextField(
              controller: _weightController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Cân nặng (kg)',
                hintText: 'VD: 65',
                prefixIcon: const Icon(Icons.monitor_weight_outlined, color: Colors.teal),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 30),

            // --- Nút Tính Toán ---
            SizedBox(
              width: 200,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _calculateBMI,
                icon: const Icon(Icons.calculate),
                label: const Text('Tính BMI', style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // --- Kết quả ---
            if (_bmiResult != null) ...[
              const Text(
                'Chỉ số BMI của bạn:',
                style: TextStyle(fontSize: 20, color: Colors.black54),
              ),
              const SizedBox(height: 10),
              Text(
                _bmiResult!.toStringAsFixed(2), // Lấy 2 số thập phân
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.redAccent, // Màu đỏ như ảnh
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Phân loại: $_classification',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                  color: Colors.deepOrange,
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}