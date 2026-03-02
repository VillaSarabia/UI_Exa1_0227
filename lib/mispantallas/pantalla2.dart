import 'package:flutter/material.dart';

class Pantalla2 extends StatelessWidget {
  const Pantalla2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.red[900], // Color diferente
        title: const Text("CHOOSE YOUR TCG", style: TextStyle(color: Colors.white)),
        actions: const [Icon(Icons.shopping_bag_outlined, color: Colors.white), Icon(Icons.more_vert, color: Colors.white)],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text("CHOOSE", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w300, letterSpacing: 3)),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                children: List.generate(4, (index) => Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black12),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  padding: const EdgeInsets.all(15),
                  child: Image.network('https://raw.githubusercontent.com/VillaSarabia/imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/SM75_LA_55.png'),
                )),
              ),
            ),
            const Divider(thickness: 1, color: Colors.black),
            const TextField(decoration: InputDecoration(hintText: "Nombre del Mazo", suffixIcon: Icon(Icons.style))),
            const TextField(decoration: InputDecoration(hintText: "Fecha de Entrega", suffixIcon: Icon(Icons.calendar_today))),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/pantalla3'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1A1C22),
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
              ),
              child: const Text("BOOK", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}