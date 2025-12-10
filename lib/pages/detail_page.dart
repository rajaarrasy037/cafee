import 'package:flutter/material.dart';
import '../models/menu_model.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import 'cart_page.dart';

class DetailPage extends StatelessWidget {
  final MenuItemModel item;

  const DetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(item.name),

        // ======================================================
        // ICON KERANJANG + BADGE NOTIF (REALTIME DARI PROVIDER)
        // ======================================================
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const CartPage()),
                      );
                    },
                  ),

                  // BADGE
                  if (cart.cartCount > 0)
                    Positioned(
                      right: 5,
                      top: 5,
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          cart.cartCount.toString(),
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),

      body: Column(
        children: [
          Image.network(item.image, height: 200),
          const SizedBox(height: 20),

          Text(
            item.name,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          Text(
            "Rp ${item.price}",
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 25),

          // ======================================================
          // TOMBOL ADD TO CART + NOTIF SNACKBAR
          // ======================================================
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.brown.shade700,
              padding: const EdgeInsets.symmetric(
                  horizontal: 30, vertical: 12),
            ),
            onPressed: () {
              Provider.of<CartProvider>(context, listen: false)
                  .addToCart(item);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("${item.name} ditambahkan ke keranjang"),
                  backgroundColor: Colors.green,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: const Text(
              "Add to Cart",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
