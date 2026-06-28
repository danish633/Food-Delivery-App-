import 'package:flutter/material.dart';
import 'cart_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  // 🛒 Cart storage
  final List<Map<String, dynamic>> cart = [];

  // ✅ All 17 items included with proper keys
  final menuItems = [
    {
      "id": 1,
      "name": "Truffle Risotto",
      "category": "mains",
      "price": 2200,
      "image": "assets/images/truffle_risotto.jpg",
      "description":
          "Creamy arborio rice with black truffle, parmesan, and wild mushrooms. A luxurious dish that showcases the earthy flavors of premium truffles.",
      "dietary": ["vegetarian"],
    },
    {
      "id": 2,
      "name": "Grilled Salmon",
      "category": "mains",
      "price": 2800,
      "image": "assets/images/grilled_salmon.jpg",
      "description":
          "Atlantic salmon with herb crust, lemon butter sauce, and seasonal vegetables. Fresh, flaky, and perfectly seasoned.",
      "dietary": ["gluten-free"],
    },
    {
      "id": 3,
      "name": "Beef Wellington",
      "category": "mains",
      "price": 3500,
      "image": "assets/images/beef_wellington.jpg",
      "description":
          "Premium beef tenderloin wrapped in puff pastry with mushroom duxelles. A classic dish executed to perfection.",
      "dietary": [],
    },
    {
      "id": 4,
      "name": "Lamb Shank",
      "category": "mains",
      "price": 3200,
      "image": "assets/images/lamb_shanks.jpg",
      "description":
          "Slow-braised lamb shank with rosemary, red wine reduction, and garlic mashed potatoes.",
      "dietary": ["gluten-free"],
    },
    {
      "id": 5,
      "name": "Burrata Caprese",
      "category": "appetizers",
      "price": 1200,
      "image": "assets/images/burrata_caprese.jpg",
      "description":
          "Fresh burrata cheese with heirloom tomatoes, basil, and aged balsamic. Simple ingredients, extraordinary taste.",
      "dietary": ["vegetarian"],
    },
    {
      "id": 6,
      "name": "Seared Scallops",
      "category": "appetizers",
      "price": 1800,
      "image": "assets/images/seared_scallops.jpeg",
      "description":
          "Pan-seared scallops with cauliflower purée and crispy pancetta. Perfectly caramelized and tender.",
      "dietary": ["gluten-free"],
    },
    {
      "id": 7,
      "name": "Duck Confit",
      "category": "appetizers",
      "price": 1600,
      "image": "assets/images/duck_confit.jpg",
      "description":
          "Slow-cooked duck leg with cherry gastrique and microgreens. Rich, flavorful, and beautifully presented.",
      "dietary": [],
    },
    {
      "id": 8,
      "name": "Tuna Tartare",
      "category": "appetizers",
      "price": 1400,
      "image": "assets/images/tuna_tartare.jpg",
      "description":
          "Fresh tuna with avocado, sesame, and citrus dressing. Light, fresh, and full of flavor.",
      "dietary": ["gluten-free"],
    },
    {
      "id": 9,
      "name": "Spicy Shrimp",
      "category": "appetizers",
      "price": 1350,
      "image": "assets/images/spicy_shrip.jpg",
      "description":
          "Pan-fried shrimp with garlic, chili, and herbs. A spicy kick to start your meal.",
      "dietary": ["gluten-free", "spicy"],
    },
    {
      "id": 10,
      "name": "Chocolate Soufflé",
      "category": "desserts",
      "price": 900,
      "image": "assets/images/chocolate_souffle.jpg",
      "description":
          "Warm chocolate soufflé with vanilla ice cream and berry coulis. Light, airy, and indulgent.",
      "dietary": ["vegetarian"],
    },
    {
      "id": 11,
      "name": "Tiramisu",
      "category": "desserts",
      "price": 750,
      "image": "assets/images/tiramisu.jpg",
      "description":
          "Classic Italian dessert with espresso-soaked ladyfingers and mascarpone. Traditional and delicious.",
      "dietary": ["vegetarian"],
    },
    {
      "id": 12,
      "name": "Crème Brûlée",
      "category": "desserts",
      "price": 850,
      "image": "assets/images/creme_brulee.jpg",
      "description":
          "Vanilla custard with caramelized sugar crust and fresh berries. The perfect ending to your meal.",
      "dietary": ["vegetarian", "gluten-free"],
    },
    {
      "id": 13,
      "name": "Cheesecake",
      "category": "desserts",
      "price": 700,
      "image": "assets/images/chessecake.jpg",
      "description":
          "New York style cheesecake with seasonal fruit compote. Rich, creamy, and satisfying.",
      "dietary": ["vegetarian"],
    },
    {
      "id": 14,
      "name": "Wine Selection",
      "category": "beverages",
      "price": 800,
      "image": "assets/images/wine.jpg",
      "description":
          "Curated selection of premium wines from our sommelier. Ask about our wine pairing recommendations.",
      "dietary": [],
    },
    {
      "id": 15,
      "name": "Fresh Juice Blend",
      "category": "beverages",
      "price": 450,
      "image": "assets/images/fresh_juice.jpg",
      "description":
          "Freshly squeezed seasonal fruit juice blend. Refreshing and nutritious.",
      "dietary": ["vegan", "gluten-free"],
    },
    {
      "id": 16,
      "name": "Artisan Coffee",
      "category": "beverages",
      "price": 350,
      "image": "assets/images/coffee.jpg",
      "description":
          "Single-origin coffee beans expertly brewed to perfection. Rich, aromatic, and satisfying.",
      "dietary": ["vegan"],
    },
    {
      "id": 17,
      "name": "Signature Cocktail",
      "category": "beverages",
      "price": 650,
      "image": "assets/images/cocktail.jpg",
      "description":
          "House specialty cocktail crafted by our mixologist. Unique flavors and premium spirits.",
      "dietary": [],
    },
  ];

  final categories = ["appetizers", "mains", "desserts", "beverages"];

  void _addToCart(Map<String, dynamic> item) {
    setState(() {
      final existing = cart.indexWhere(
        (cartItem) => cartItem["id"] == item["id"],
      );
      if (existing >= 0) {
        cart[existing]["qty"] += 1;
      } else {
        cart.add({...item, "qty": 1});
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${item['name']} added to cart"),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CartPage(cart: cart)),
    ).then((_) {
      setState(() {}); // refresh when coming back
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Our Menu"),
        backgroundColor: const Color.fromRGBO(44, 24, 16, 1),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: _openCart,
              ),
              if (cart.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.red,
                    child: Text(
                      "${cart.length}",
                      style: const TextStyle(fontSize: 12, color: Colors.white),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: categories.map((category) {
          final items = menuItems
              .where((item) => item["category"] == category)
              .toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                category.toUpperCase(),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown,
                ),
              ),
              const SizedBox(height: 10),
              ...items.map((item) => _buildMenuCard(item)).toList(),
              const SizedBox(height: 30),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMenuCard(Map<String, dynamic> item) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Food image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
            child: Image.asset(
              item["image"],
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          // Food info
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item["name"],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item["description"],
                  style: const TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "PKR ${item["price"]}", // ✅ formatted price
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFD4AF37),
                      ),
                    ),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD4AF37),
                      ),
                      onPressed: () => _addToCart(item),
                      icon: const Icon(
                        Icons.add_shopping_cart,
                        color: Colors.white,
                        size: 18,
                      ),
                      label: const Text(
                        "Add",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
