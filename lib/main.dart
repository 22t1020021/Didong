// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_exercises_collection/exercises/bai10_tinh_BMI/bmi_screen.dart';
import 'package:flutter_exercises_collection/exercises/bai3_dem_so/mycount.dart';
import 'package:flutter_exercises_collection/exercises/bai4_count_down_timer/mycountdown.dart';
import 'package:flutter_exercises_collection/exercises/bai5_doi_mau/myPlace.dart';
import 'package:flutter_exercises_collection/exercises/bai6_api_tin_tuc/myhome.dart';
import 'package:flutter_exercises_collection/exercises/bai7_product/my_product.dart';
import 'package:flutter_exercises_collection/exercises/bai9_danh_gia/feedback_screen.dart';
import 'package:flutter_exercises_collection/exercises/bai1_login_form/login_screen.dart';
import 'package:flutter_exercises_collection/exercises/bai2_register_form/register_screen.dart';
import 'package:flutter_exercises_collection/exercises/bai8_login_and_profile/screens/login_screen.dart' as Ex8Login;
import 'package:flutter_exercises_collection/exercises/bai8_login_and_profile/screens/profile_screen.dart' as Ex8Profile;
import 'constants/route_names.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài tập Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      // Cấu hình Named Routes tại đây
      initialRoute: RouteNames.home,
      routes: {
        RouteNames.home: (context) => const HomeScreen(),
        RouteNames.exercise1: (context) => const LoginScreen(), // Bài tập 1
        RouteNames.exercise2: (context) => const RegisterScreen(), // Bài tập 2
        RouteNames.exercise3: (context) => const mycount(), // Bài tập 2
        RouteNames.exercise4: (context) => const mycountdown(), // Bài tập 2
        RouteNames.exercise5: (context) => const myPlace(), // Bài tập 2
        RouteNames.exercise6: (context) => const MyHome(), // Bài tập 2
        // RouteNames.exercise7: (context) => const NewsApp(), // Bài tập 2
        RouteNames.exercise7: (context) => const MyProduct(),
        // RouteNames.exercise7_news_detail: (context) => const Ex7Detail.DetailScreen(),
        // 8
        RouteNames.exercise8_login: (context) => const Ex8Login.LoginScreen(),
        RouteNames.exercise8_login_profile: (context) => const Ex8Profile.ProfileScreen(),
        
        RouteNames.exercise9: (context) => const FeedbackScreen(),
        RouteNames.exercise10: (context) => const BMIScreen(),
  // BookingListScreen.routeName

      },
    );
  }
}