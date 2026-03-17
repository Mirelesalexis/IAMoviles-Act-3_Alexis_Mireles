import 'package:flutter/material.dart';

class ComidaPage extends StatelessWidget {
  const ComidaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Más Comida",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFE31837), // Rojo Domino's
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Image.asset(
          'assets/images/comida.png',
          width: 200,
          height: 200,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}