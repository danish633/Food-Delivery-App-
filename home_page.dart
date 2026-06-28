import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(44, 24, 16, 0.95),
        title: const Text(
          "Dragon Bites",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFFD4AF37),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            HeroSection(),
            AboutSection(),
            FeaturedMenuSection(),
            TestimonialsSection(),
            CTASection(),
            FooterSection(),
          ],
        ),
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: Color.fromRGBO(75, 40, 23, 1),
            ),
            child: const Text(
              "Dragon Bites",
              style: TextStyle(
                color: Color(0xFFD4AF37),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Home"),
            onTap: () => Navigator.pushNamed(context, '/'),
          ),
          ListTile(
            leading: const Icon(Icons.restaurant_menu),
            title: const Text("Menu"),
            onTap: () => Navigator.pushNamed(context, '/menu'),
          ),
          ListTile(
            leading: const Icon(Icons.event),
            title: const Text("Reservation"),
            onTap: () => Navigator.pushNamed(context, '/reservation'),
          ),
        ],
      ),
    );
  }
}

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 500,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/home_header.jpg"),
          fit: BoxFit.cover,
          colorFilter: const ColorFilter.mode(
            Color.fromRGBO(44, 24, 16, 0.7),
            BlendMode.darken,
          ),
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Welcome to Dragon Bites",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      blurRadius: 6,
                      color: Colors.black,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              const Text(
                "Experience culinary excellence with fresh ingredients and authentic flavors",
                style: TextStyle(color: Colors.white70, fontSize: 18),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD4AF37),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () => Navigator.pushNamed(context, '/menu'),
                    child: const Text("View Menu"),
                  ),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFD4AF37),
                      side: const BorderSide(
                        color: Color(0xFFD4AF37),
                        width: 2,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () =>
                        Navigator.pushNamed(context, '/reservation'),
                    child: const Text("Book Table"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF8F9FA),
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 16),
      child: Column(
        children: [
          const Text(
            "Why Choose Dragon Bites",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C1810),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          const Text(
            "We pride ourselves on delivering exceptional dining experiences with the finest ingredients and impeccable service.",
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: const [
              AboutCard(
                icon: Icons.eco,
                title: "Fresh Ingredients",
                text:
                    "We source only the freshest, locally-grown ingredients to ensure every dish bursts with natural flavors.",
              ),
              AboutCard(
                icon: Icons.emoji_events,
                title: "Award-Winning Cuisine",
                text:
                    "Our chefs have received numerous accolades for their innovative approach to traditional and modern cuisine.",
              ),
              AboutCard(
                icon: Icons.favorite,
                title: "Exceptional Service",
                text:
                    "Our staff ensures every guest receives personalized attention and a memorable dining experience.",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class AboutCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;

  const AboutCard({
    super.key,
    required this.icon,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: 280,
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(icon, size: 40, color: const Color(0xFFD4AF37)),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(text, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class FeaturedMenuSection extends StatelessWidget {
  const FeaturedMenuSection({super.key});

  @override
  Widget build(BuildContext context) {
    final featured = [
      {
        "name": "Truffle Risotto",
        "desc":
            "Creamy arborio rice with black truffle, parmesan, and wild mushrooms",
        "price": "PKR 2200",
        "img": "assets/images/truffle_risotto.jpg",
      },
      {
        "name": "Grilled Salmon",
        "desc":
            "Atlantic salmon with herb crust, lemon butter sauce, and seasonal vegetables",
        "price": "PKR 2800",
        "img": "assets/images/grilled_salmon.jpg",
      },
      {
        "name": "Burrata Caprese",
        "desc":
            "Fresh burrata cheese with heirloom tomatoes, basil, and aged balsamic",
        "price": "PKR 1200",
        "img": "assets/images/burrata_caprese.jpg",
      },
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 16),
      child: Column(
        children: [
          const Text(
            "Featured Dishes",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C1810),
            ),
          ),
          const SizedBox(height: 12),
          const Text("Taste our chef's signature creations"),
          const SizedBox(height: 30),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: featured
                .map(
                  (item) => MenuItemCard(
                    name: item["name"]!,
                    desc: item["desc"]!,
                    price: item["price"]!,
                    img: item["img"]!,
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFD4AF37),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onPressed: () => Navigator.pushNamed(context, '/menu'),
            child: const Text("View Full Menu"),
          ),
        ],
      ),
    );
  }
}

class MenuItemCard extends StatelessWidget {
  final String name, desc, price, img;

  const MenuItemCard({
    super.key,
    required this.name,
    required this.desc,
    required this.price,
    required this.img,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: SizedBox(
        width: 280,
        child: Column(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(15),
              ),
              child: Image.asset(
                img,
                height: 150,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(desc, style: const TextStyle(fontSize: 14)),
                  const SizedBox(height: 8),
                  Text(
                    price,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFD4AF37),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final testimonials = [
      {
        "author": "Emily Rodriguez",
        "text":
            "Absolutely amazing experience! The food was exceptional and the service was impeccable.",
      },
      {
        "author": "Michael Chen",
        "text":
            "Best restaurant in the city! Every dish was perfectly prepared and beautifully presented.",
      },
      {
        "author": "Sarah Thompson",
        "text":
            "Outstanding culinary artistry! The chefs truly understand how to balance flavors.",
      },
    ];

    return Container(
      color: const Color(0xFF2C1810),
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 16),
      child: Column(
        children: [
          const Text(
            "What Our Guests Say",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            "Hear from our satisfied customers",
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 30),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: testimonials
                .map(
                  (t) => Card(
                    color: Colors.white10,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: SizedBox(
                      width: 280,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Color(0xFFD4AF37),
                              size: 30,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              "\"${t["text"]}\"",
                              style: const TextStyle(
                                color: Colors.white70,
                                fontStyle: FontStyle.italic,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              "- ${t["author"]}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFD4AF37),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class CTASection extends StatelessWidget {
  const CTASection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFD4AF37),
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 16),
      child: Column(
        children: [
          const Text(
            "Ready to Dine With Us?",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          const Text(
            "Book your table today and experience unforgettable flavors",
            style: TextStyle(color: Colors.white),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white, width: 2),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onPressed: () => Navigator.pushNamed(context, '/reservation'),
            child: const Text("Make Reservation"),
          ),
        ],
      ),
    );
  }
}

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF2C1810),
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
      child: Column(
        children: const [
          Text(
            "© 2024 Dragon Bites Restaurant. All Rights Reserved.",
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
