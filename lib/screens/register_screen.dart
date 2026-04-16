import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("إنشاء حساب جديد"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          // عشان لو لوحة المفاتيح ظهرت التصميم ميتكسرش
          child: Column(
            children: [
              SizedBox(height: 20),
              Icon(Icons.person_add, size: 80, color: Colors.blueAccent),
              SizedBox(height: 30),

              // حقل الاسم
              TextField(
                decoration: InputDecoration(
                  labelText: "الاسم الكامل",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              SizedBox(height: 15),

              // حقل البريد الإلكتروني
              TextField(
                decoration: InputDecoration(
                  labelText: "البريد الإلكتروني",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
              ),
              SizedBox(height: 15),

              // حقل كلمة المرور
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "كلمة المرور",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
              SizedBox(height: 30),

              // زر التسجيل
              ElevatedButton(
                onPressed: () {
                  // هنا سنربط مع Firebase Auth لاحقاً
                  print("تمت محاولة التسجيل");
                },
                child: Text("تسجيل الحساب", style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                ),
              ),

              // زر للعودة لصفحة الدخول
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("لديك حساب بالفعل؟ سجل دخولك"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
