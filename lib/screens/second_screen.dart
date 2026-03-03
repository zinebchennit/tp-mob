import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  const  SecondScreen({super.key});
    final double scrollUnderElevation = 4.0;


  @override
  Widget build(BuildContext context) {

    return Scaffold(
            appBar: AppBar(
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "TP1 Mobile",
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              "Screen 2",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
          ],
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(10),
          ),
        ),
        backgroundColor: Colors.blue,
        shadowColor: Colors.blueAccent,
        scrolledUnderElevation: scrollUnderElevation,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context); 
          },
          child: const Text("Go Back"),
        ),
      ),
    );
  }
}