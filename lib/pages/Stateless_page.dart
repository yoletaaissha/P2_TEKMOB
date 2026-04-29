import 'package:flutter/material.dart';

class StatelessPage extends StatelessWidget {
  const StatelessPage({super.key});

  Widget boxItem(IconData icon, String text) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.shade100,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon),
          const SizedBox(width: 10),
          Text(text),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Stateless Page"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const Text(
              "Halaman Statis",
              style: TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 15),

            const Icon(Icons.star, size: 50, color: Colors.orange),

            const SizedBox(height: 15),

            boxItem(Icons.person, "Nama: Yoleta"),
            boxItem(Icons.school, "Mahasiswa"),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {},
              child: const Text("Button"),
            ),
          ],
        ),
      ),
    );
  }
}