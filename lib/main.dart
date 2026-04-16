import 'package:flutter/material.dart';

// استيراد الشاشات الـ 5 (تأكد أن أسماء الملفات في مجلد screens تطابق هذه الأسماء)
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // إخفاء علامة الـ Debug
      debugShowCheckedModeBanner: false,

      title: 'To Do List App',

      // ثيم التطبيق (الألوان والشكل العام)
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true, // لإعطاء شكل عصري للأزرار والحقول
      ),

      // الشاشة اللي التطبيق بيبدأ بيها (السبلش)
      initialRoute: '/',

      // جدول التوجيه (الراوتس) لكل شاشاتك
      routes: {
        '/': (context) => SplashScreen(),
        '/login': (context) => LoginScreen(),
        '/register': (context) => RegisterScreen(),
        '/home': (context) => HomeScreen(),
        '/profile': (context) => ProfileScreen(),
      },
    );
  }
}
