
import 'package:flutter/material.dart';
import 'package:flutter_exercises_collection/widgets/app_drawer.dart';

class FeedbackScreen extends StatefulWidget {
  static const String routeName = '/ex11_feedback';

  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  // 1. Khai báo Form Key và Controllers
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _contentController = TextEditingController();
  
  // Giá trị mặc định cho Dropdown đánh giá (4 sao như trong ảnh)
  int _rating = 4; 

  @override
  void dispose() {
    _nameController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _submitFeedback() {
    if (_formKey.currentState!.validate()) {
      // Giả lập gửi thành công
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Cảm ơn ${_nameController.text} đã đánh giá $_rating sao!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar màu cam theo thiết kế
      appBar: AppBar(
        title: const Text('Gửi phản hồi', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      drawer: const AppDrawer(), // Menu bên trái
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- 1. Field Họ tên ---
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Họ tên',
                  prefixIcon: const Icon(Icons.person, color: Colors.black54),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (val) => (val == null || val.isEmpty) ? 'Vui lòng nhập họ tên' : null,
              ),
              
              const SizedBox(height: 20),

              // --- 2. Dropdown Đánh giá (1-5 sao) ---
              // Dùng InputDecorator để tạo khung viền giống TextField
              InputDecorator(
                decoration: InputDecoration(
                  labelText: 'Đánh giá (1 - 5 sao)',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<int>(
                    value: _rating,
                    isExpanded: true,
                    icon: const Icon(Icons.arrow_drop_down),
                    items: List.generate(5, (index) {
                      int star = index + 1;
                      return DropdownMenuItem(
                        value: star,
                        child: Row(
                          children: [
                            const Icon(Icons.star, color: Colors.black87, size: 20),
                            const SizedBox(width: 10),
                            Text('$star sao', style: const TextStyle(fontSize: 16)),
                          ],
                        ),
                      );
                    }),
                    onChanged: (newValue) {
                      setState(() {
                        _rating = newValue!;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // --- 3. Nội dung góp ý (TextArea) ---
              TextFormField(
                controller: _contentController,
                maxLines: 5, // Cho phép nhập nhiều dòng
                decoration: InputDecoration(
                  labelText: 'Nội dung góp ý',
                  alignLabelWithHint: true, // Căn label lên trên cùng
                  prefixIcon: const Padding(
                    padding: EdgeInsets.only(bottom: 80), // Căn icon lên trên
                    child: Icon(Icons.comment, color: Colors.black54),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (val) => (val == null || val.isEmpty) ? 'Vui lòng nhập nội dung' : null,
              ),

              const SizedBox(height: 30),

              // --- 4. Button Gửi (Màu cam) ---
              SizedBox(
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _submitFeedback,
                  icon: const Icon(Icons.send),
                  label: const Text('Gửi phản hồi', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25), // Bo tròn nút như ảnh
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}