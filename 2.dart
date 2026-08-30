import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SpaceDivisionPage(),
    );
  }
}

class SpaceDivisionPage extends StatelessWidget {
  const SpaceDivisionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // شريط العنوان
      appBar: AppBar(
        title: const Text(
          'تقسيم المساحة',
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,

        // جعل شريط العنوان أبيض
        backgroundColor: Colors.white,

        elevation: 0,
      ),

      // الأقسام الثلاثة
      body: Row(
        children: [

          // القسم الأول - أحمر
          Expanded(
            child: Container(
              color: Colors.red,
              child: const Center(
                child: Text(
                  '1',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),

          // القسم الثاني - أبيض
          Expanded(
            child: Container(
              color: Colors.white,
              child: const Center(
                child: Text(
                  '2',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),

          // القسم الثالث - أسود
          Expanded(
            child: Container(
              color: Colors.black,
              child: const Center(
                child: Text(
                  '3',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}