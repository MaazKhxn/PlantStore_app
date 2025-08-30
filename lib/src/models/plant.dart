class Plant {
  final String name;
  final String category;
  final double price;
  final String image;

  const Plant({
    required this.name,
    required this.category,
    required this.price,
    required this.image,
  });
}

const List<Plant> demoPlants = [
  Plant(name: 'Aloe Vera',   category: 'Indoor',  price: 15.0, image: 'assets/images/aloe.png'),
  Plant(name: 'Snake Plant', category: 'Outdoor', price: 20.0, image: 'assets/images/snake.png'),
  Plant(name: 'Cactus',      category: 'Top Pick',price: 12.0, image: 'assets/images/cactus.png'),
];
