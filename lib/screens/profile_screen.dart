import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("الملف الشخصي")),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 30),
            // صورة افتراضية للمستخدم
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.person, size: 80, color: Colors.white),
            ),
            SizedBox(height: 20),
            Text(
              "اسم المستخدم",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text("user@example.com", style: TextStyle(color: Colors.grey)),
            SizedBox(height: 30),

            // قائمة الخيارات
            ListTile(
              leading: Icon(Icons.edit),
              title: Text("تعديل البيانات"),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text("الإعدادات"),
              onTap: () {},
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text("تسجيل الخروج", style: TextStyle(color: Colors.red)),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
