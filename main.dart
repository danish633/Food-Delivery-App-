import 'package:flutter/material.dart';
import 'home_page.dart';
import 'menu_page.dart';
import 'reservation_page.dart';
import 'contact_page.dart';
import 'cart_page.dart';

void main() {
  runApp(DragonBitesApp());
}

class DragonBitesApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dragon Bites',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFFD4AF37),
        scaffoldBackgroundColor: Colors.white,
        textTheme: TextTheme(bodyMedium: TextStyle(fontFamily: 'Georgia')),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/menu': (context) => MenuPage(),
        '/reservation': (context) => ReservationPage(),
        '/contact': (context) => ContactPage(),
        '/cart': (context) => CartPage(cart: []), // Placeholder cart
      },
    );
  }
}
