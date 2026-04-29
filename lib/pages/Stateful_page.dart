import 'package:flutter/material.dart';

class StatefulPage extends StatefulWidget {
  const StatefulPage({super.key});

  @override
  State<StatefulPage> createState() => _StatefulPageState();
}

class _StatefulPageState extends State<StatefulPage> {
  int counter = 0;

  void tambah() {
    setState(() {
      counter++;});
      }

  void kurang() {
    setState(() {
      counter--;});
  }
  Color warna() {
    if (counter >= 0) {
      return Colors.blue;
    } else {
      return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Stateful Page"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "Counter",
              style: TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 20),

            Text(
              "$counter",
              style: TextStyle(
                fontSize: 35,
                color: warna(),
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                ElevatedButton(
                  onPressed: kurang,
                  child: const Text("-"),
                ),

                const SizedBox(width: 10),

                ElevatedButton(
                  onPressed: tambah,
                  child: const Text("+"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(10),
              color: Colors.grey.shade300,
              child: const Text("Tekan tombol untuk ubah angka"),
            ),

            const SizedBox(height: 10),

            const Icon(Icons.touch_app),
          ],
        ),
      ),
    );
  }
}