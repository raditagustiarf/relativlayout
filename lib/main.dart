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
      home: const TugasLayoutPage(),
    );
  }
}

class TugasLayoutPage extends StatelessWidget {
  const TugasLayoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text(
          'Layout Relatif (Stack/Positioned)',
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: Stack(
        children: [
          const Center(
            child: Text(
              'Ini adalah Latar Belakang (Stack Base)',
              style: TextStyle(
                fontSize: 18, 
                color: Colors.grey,
              ),
            ),
          ),

          Positioned(
            top: 50,
            left: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.redAccent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Widget Kiri Atas',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          Positioned(
            top: 50,
            right: 20,
            width: screenWidth * 0.3,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              color: Colors.orange,
              alignment: Alignment.center,
              child: const Text(
                '30% Lebar',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: Center(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 5,
                ),
                child: const Text(
                  'Tombol Aksi',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}