import 'package:flutter/material.dart';
import 'package:tp/screens/second_screen.dart';

class Home extends StatefulWidget {
  const Home({super.key, required this.title});

  final String title;
  final double scrollUnderElevation = 4.0;

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  double rotationAngle = 0.0;
  final double rotationSpeed = 0.2;

  void rotateImage() {
    setState(() {
      rotationAngle += rotationSpeed;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              "Screen 1",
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
        scrolledUnderElevation: widget.scrollUnderElevation,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Transform.rotate(
              angle: rotationAngle,
              child: const Image(
                image: AssetImage('images/ball.png'),
                width: 400,
                height: 400,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SecondScreen(),
                  ),
                );
              },
              child: const Text("Go to Second Screen"),
            ),
          ],
        ),
      ),
      floatingActionButton: SizedBox(
        width: 80,
        height: 80,
        child: FloatingActionButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
          onPressed: rotateImage,
          backgroundColor: Colors.blue,
          hoverColor: Colors.blueAccent,
          child: const Icon(
            Icons.rotate_right,
            color: Colors.white,
            size: 45,
          ),
        ),
      ),
    );
  }
}