import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("الرئيسية"),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: Column(
        children: [
          // جزء ترحيبي في الأعلى
          Container(
            padding: EdgeInsets.all(20),
            width: double.infinity,
            color: Colors.blueAccent.withOpacity(0.1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "مرحباً بك مجدداً!",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text("إليك آخر التحديثات اليوم"),
              ],
            ),
          ),

          // قائمة العناصر (Items List)
          Expanded(
            child: ListView.builder(
              itemCount: 10, // عدد العناصر في القائمة
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  child: ListTile(
                    leading: CircleAvatar(child: Text("${index + 1}")),
                    title: Text("عنصر رقم ${index + 1}"),
                    subtitle: Text("وصف مختصر لهذا العنصر تجريبياً"),
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      print("تم الضغط على العنصر $index");
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // زر عائم (Floating Action Button)
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
        backgroundColor: Colors.blueAccent,
      ),
    );
  }
}
