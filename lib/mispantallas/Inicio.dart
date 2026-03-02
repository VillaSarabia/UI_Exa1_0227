import 'package:flutter/material.dart';

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1C22),
        leading: const Icon(Icons.home_outlined, color: Colors.white),
        title: const Text("DECKTCG - EXPLORE", style: TextStyle(color: Colors.white, fontSize: 14)),
        actions: const [Icon(Icons.menu, color: Colors.white), SizedBox(width: 10)],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Container(
              height: 35,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
              child: const Row(
                children: [SizedBox(width: 15), Expanded(child: Text("Buscar expansiones...")), Icon(Icons.search), SizedBox(width: 15)],
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text("Villa Sarabia Yahel - Gpo 6°I", style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(
            child: Center(
              child: Image.network(
                'https://raw.githubusercontent.com/VillaSarabia/imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/il_fullxfull.7402026007_i1og-removebg-preview.png', 
                width: 280,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported, size: 100),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/pantalla2'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1A1C22),
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
            ),
            child: const Text("EXPLORE", style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}