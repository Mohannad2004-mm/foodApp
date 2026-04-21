import 'package:flutter/material.dart';

void main() {
  runApp(const FoodApp());
}

//////////////////////////////////////////////////////
// Model
//////////////////////////////////////////////////////

class Food {
  final String name;
  final String description;
  final double price;
  final String image;

  Food({
    required this.name,
    required this.description,
    required this.price,
    required this.image,
  });
}

//////////////////////////////////////////////////////
// App
//////////////////////////////////////////////////////

class FoodApp extends StatelessWidget {
  const FoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Food Menu",
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: const HomeScreen(),
    );
  }
}

//////////////////////////////////////////////////////
// Home Screen
//////////////////////////////////////////////////////

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Food Menu")),
      body: Center(
        child: ElevatedButton(
          child: const Text("View Menu"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const FoodListScreen(),
              ),
            );
          },
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////
// Food List
//////////////////////////////////////////////////////

class FoodListScreen extends StatefulWidget {
  const FoodListScreen({super.key});

  @override
  State<FoodListScreen> createState() => _FoodListScreenState();
}

class _FoodListScreenState extends State<FoodListScreen> {
  final List<Food> foods = [
    Food(
      name: "Pizza",
      description: "Delicious cheese pizza",
      price: 12,
      image: "https://images.unsplash.com/photo-1600891964599-f61ba0e24092",
    ),
    Food(
      name: "Burger",
      description: "Juicy beef burger",
      price: 8,
      image: "https://images.unsplash.com/photo-1550547660-d9450f859349",
    ),
    Food(
      name: "Pasta",
      description: "Italian pasta dish",
      price: 10,
      image: "https://images.unsplash.com/photo-1521389508051-d7ffb5dc8f15",
    ),
  ];

  final List<Food> favorites = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu"),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      FavoritesScreen(favorites: favorites),
                ),
              );
            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: foods.length,
        itemBuilder: (context, index) {
          final food = foods[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: Image.network(food.image, width: 60),
              title: Text(food.name),
              subtitle: Text("\$${food.price}"),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        FoodDetailsScreen(food: food),
                  ),
                );

                if (result != null) {
                  setState(() {
                    if (!favorites.contains(food)) {
                      favorites.add(food);
                    }
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(result)),
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }
}

//////////////////////////////////////////////////////
// Details Screen
//////////////////////////////////////////////////////

class FoodDetailsScreen extends StatelessWidget {
  final Food food;

  const FoodDetailsScreen({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(food.name)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.network(food.image, height: 200),
            const SizedBox(height: 20),
            Text(
              food.name,
              style: const TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(food.description),
            Text("\$${food.price}"),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, "Added to favorites");
              },
              child: const Text("Add to Favorites"),
            ),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////
// Favorites Screen
//////////////////////////////////////////////////////

class FavoritesScreen extends StatelessWidget {
  final List<Food> favorites;

  const FavoritesScreen({super.key, required this.favorites});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: favorites.isEmpty
          ? const Center(child: Text("No favorites yet"))
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(favorites[index].name),
            subtitle: Text("\$${favorites[index].price}"),
          );
        },
      ),
    );
  }
}