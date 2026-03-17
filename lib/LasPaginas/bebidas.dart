import 'package:flutter/material.dart';

class BebidasPage extends StatelessWidget {
  const BebidasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Bebidas Frías",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF005491), // Azul Domino's
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Image.asset(
          'assets/images/bebidas.png', 
          width: 200,
          height: 200,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}