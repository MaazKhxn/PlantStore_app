import 'package:flutter/material.dart';
import '../models/plant.dart';

class PlantDetails extends StatelessWidget {
  final Plant plant;

  const PlantDetails({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {},
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Hero(
                tag: plant.image, // must match PlantCard's tag
                child: Image.asset(
                  plant.image,
                  height: 200,
                  errorBuilder: (context, error, stack) {
                    return Image.asset('assets/images/placeholder.png', height: 200);
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(plant.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            Text(plant.category, style: const TextStyle(fontSize: 18, color: Colors.grey)),
            const SizedBox(height: 10),
            Text("\$${plant.price}", style: const TextStyle(fontSize: 24, color: Colors.green)),
            const SizedBox(height: 20),

            // Stats Row (light, water, temperature)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                _StatIcon(icon: Icons.wb_sunny, label: 'Light'),
                _StatIcon(icon: Icons.opacity, label: 'Water'),
                _StatIcon(icon: Icons.thermostat, label: 'Temp'),
              ],
            ),
            const SizedBox(height: 20),

            const Text("Description", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
              "This plant is great for indoor environments. It requires low sunlight and occasional watering. Read More...",
              style: TextStyle(fontSize: 16, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  const _StatIcon({required this.icon, required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 36),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}
