import 'package:flutter/material.dart';
import '../models/plant.dart';

class PlantCard extends StatelessWidget {
  final Plant plant;
  const PlantCard({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Hero(
            tag: plant.image,
            child: Image.asset(
              plant.image,
              height: 120,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stack) {
                return Image.asset('assets/images/placeholder.png', height: 120);
              },
            ),
          ),
          const SizedBox(height: 10),
          Text(plant.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(plant.category, style: const TextStyle(color: Colors.grey)),
          const Spacer(),
          Text("\$${plant.price}", style: const TextStyle(fontSize: 16, color: Colors.green)),
        ],
      ),
    );
  }
}
