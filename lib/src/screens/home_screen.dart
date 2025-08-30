import 'package:flutter/material.dart';
import '../widgets/category_list.dart';
import '../widgets/plant_card.dart';
import '../widgets/banner_widget.dart';
import '../models/plant.dart';
import 'plant_details.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.green,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Hello Maaz,", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Search plants",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 20),
            const CategoryList(),
            const SizedBox(height: 20),

            // Horizontal plant list
            SizedBox(
              height: 250,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: demoPlants.length,
                itemBuilder: (context, index) {
                  final plant = demoPlants[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => PlantDetails(plant: plant)),
                      );
                    },
                    child: PlantCard(plant: plant),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            const BannerWidget(),
          ],
        ),
      ),
    );
  }
}
