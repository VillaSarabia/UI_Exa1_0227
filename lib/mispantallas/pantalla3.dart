import 'package:flutter/material.dart';

class Pantalla3 extends StatelessWidget {
  const Pantalla3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey[800], // Color fondo AppBar
        title: const Text("ENJOY YOUR CARDS!", style: TextStyle(color: Colors.white)),
        actions: const [
          Icon(Icons.share, color: Colors.white), 
          SizedBox(width: 10),
          Icon(Icons.favorite_border, color: Colors.white),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 6,
            child: Center(
              child: Image.network(
                'https://raw.githubusercontent.com/VillaSarabia/imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/images-removebg-preview%20(1).png', 
                width: 250,
                fit: BoxFit.contain,
                // ERROR CORREGIDO AQUÍ: Se eliminó el Icon(Icons.宅) incorrecto
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.error, size: 100),
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Color(0xFF1A1C22),
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("RATE US", style: TextStyle(color: Colors.white70, fontSize: 12, letterSpacing: 2)),
                  const SizedBox(height: 15),
                  // LINEA CORREGIDA ANTERIORMENTE:
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) => const Icon(Icons.star, color: Colors.white, size: 30)),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () => Navigator.popUntil(context, ModalRoute.withName('/')),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                    ),
                    child: const Text("SUBMIT"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}