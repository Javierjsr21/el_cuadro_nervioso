import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CuadradoNervioso(),
    );
  }
}

class CuadradoNervioso extends StatefulWidget {
  const CuadradoNervioso({super.key});

  @override
  State<CuadradoNervioso> createState() => _CuadradoNerviosoState();
}

class _CuadradoNerviosoState extends State<CuadradoNervioso> {
  Color color = Colors.blue;
  double size = 100;
  Offset position = const Offset(150, 300);

  final Random random = Random();

  Color randomColor() {
    return Color.fromARGB(
      255,
      random.nextInt(256),
      random.nextInt(256),
      random.nextInt(256),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("El Cuadrado Nervioso"),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Positioned(
            left: position.dx,
            top: position.dy,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  color = randomColor();
                });
              },

              onDoubleTap: () {
                setState(() {
                  size = 200;
                });
              },

              onPanUpdate: (details) {
                setState(() {
                  position += details.delta;
                });
              },

              child: Container(
                width: size,
                height: size,
                color: color,
                child: const Center(
                  child: Text("Interactua",
                  style: TextStyle(color: Colors.white, fontSize: 12),
                  )
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}