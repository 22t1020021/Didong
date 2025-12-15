// lib/presentation/widgets/app_drawer.dart
import 'package:flutter/material.dart';
import '../constants/route_names.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('Menu Bài Tập', style: TextStyle(color: Colors.white, fontSize: 24)),
                Text('Sinh viên: Dat', style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          // Item về trang chủ
          _buildMenuItem(context, 'Trang chủ', Icons.home, RouteNames.home),
          const Divider(),
          // Danh sách bài tập
          _buildMenuItem(context, 'Bài tập 1: Login Form', Icons.login, RouteNames.exercise1),
          _buildMenuItem(context, 'Bài tập 2: Register Form', Icons.accessibility_outlined, RouteNames.exercise2),
          _buildMenuItem(context, 'Bài tập 3: Đếm Số', Icons.accessibility_outlined, RouteNames.exercise3),
          _buildMenuItem(context, 'Bài tập 4: Đếm thời gian', Icons.timer, RouteNames.exercise4),
          _buildMenuItem(context, 'Bài tập 5: Thay doi màu', Icons.nature_people, RouteNames.exercise5),
          _buildMenuItem(context, 'Bài tập 6: API Tin tức', Icons.shopping_bag, RouteNames.exercise6),
          _buildMenuItem(context, 'Bài tập 7: Product', Icons.newspaper, RouteNames.exercise7),
          // _buildMenuItem(context, 'Bài tập 7: News API detail', Icons.newspaper, RouteNames.exercise7_news_detail),
          _buildMenuItem(context, 'Bài tập 8: Login and profile', Icons.newspaper, RouteNames.exercise8_login),
          _buildMenuItem(context, 'Bài tập 9: Feedback Screen', Icons.newspaper, RouteNames.exercise9),
          _buildMenuItem(context, 'Bài tập 10: BMI Screen', Icons.newspaper, RouteNames.exercise10),
        ],
      ),
    );
  }

  // Hàm helper để tạo item cho gọn code
  Widget _buildMenuItem(BuildContext context, String title, IconData icon, String routeName) {
    // Kiểm tra xem đang ở route nào để highlight (nếu muốn - nâng cao)
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        // Đóng Drawer trước
        Navigator.pop(context);
        
        // Điều hướng sang màn hình mới
        // Dùng pushReplacementNamed nếu muốn thay thế màn hình hiện tại
        // Dùng pushNamed nếu muốn giữ nút Back
        Navigator.pushNamed(context, routeName);
      },
    );
  }
}