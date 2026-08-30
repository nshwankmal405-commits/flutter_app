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
      home: const CounterPage(),
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {

  // قيمة العداد
  int counter = 15;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [

            const SizedBox(height: 40),

            // عنوان الصفحة
            const Text(
              'العداد',
              style: TextStyle(
                fontSize: 24,
                color: Colors.black87,
                fontWeight: FontWeight.normal,
              ),
            ),

            const SizedBox(height: 35),

            // الأزرار والعداد
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                // زر النقصان
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.grey.shade400,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: const Icon(
                      Icons.remove,
                      color: Colors.white,
                      size: 22,
                    ),
                    onPressed: () {
                      setState(() {
                        counter--;
                      });
                    },
                  ),
                ),

                const SizedBox(width: 40),

                // قيمة العداد
                Text(
                  '$counter',
                  style: TextStyle(
                    fontSize: 42,
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.normal,
                  ),
                ),

                const SizedBox(width: 40),

                // زر الزيادة
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.grey.shade400,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: const Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 22,
                    ),
                    onPressed: () {
                      setState(() {
                        counter++;
                      });
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}