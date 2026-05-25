import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cyberpunk Dashboard'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'LEVEL 1',
              style: TextStyle(
                fontSize: 28,
                color: Colors.cyanAccent,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              height: 20,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const LinearProgressIndicator(
                value: 0.4,
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              '⚡ Bienvenido al sistema RPG',
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
