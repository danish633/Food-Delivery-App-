import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  final List<Map<String, dynamic>> cart;
  const CartPage({super.key, required this.cart});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  void _increment(int index) {
    setState(() {
      widget.cart[index]["qty"]++;
    });
  }

  void _decrement(int index) {
    setState(() {
      if (widget.cart[index]["qty"] > 1) {
        widget.cart[index]["qty"]--;
      } else {
        widget.cart.removeAt(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double total = 0;
    for (var item in widget.cart) {
      final price = double.tryParse(
              item["price"].toString().replaceAll("PKR", "").trim()) ??
          0;
      total += price * item["qty"];
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Cart"),
        backgroundColor: const Color.fromRGBO(44, 24, 16, 1),
      ),
      body: widget.cart.isEmpty
          ? const Center(child: Text("Your cart is empty"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: widget.cart.length,
                    itemBuilder: (context, index) {
                      final item = widget.cart[index];
                      return ListTile(
                        leading: Image.network(item["image"], width: 50),
                        title: Text(item["name"]),
                        subtitle: Text(
                            "${item['price']} x ${item['qty']} = PKR ${(double.parse(item['price'].toString().replaceAll('PKR', '').trim()) * item['qty']).toStringAsFixed(0)}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                                onPressed: () => _decrement(index),
                                icon: const Icon(Icons.remove)),
                            Text("${item['qty']}"),
                            IconButton(
                                onPressed: () => _increment(index),
                                icon: const Icon(Icons.add)),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                      border: Border(top: BorderSide(color: Colors.black12))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Total: PKR ${total.toStringAsFixed(0)}",
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFD4AF37)),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Checkout complete! 🎉"),
                            ),
                          );
                          setState(() {
                            widget.cart.clear();
                          });
                        },
                        child: const Text("Checkout",
                            style: TextStyle(color: Colors.white)),
                      )
                    ],
                  ),
                )
              ],
            ),
    );
  }
}
