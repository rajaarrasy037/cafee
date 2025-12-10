import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'login_page.dart';
import '../models/menu_model.dart';
import 'detail_page.dart';
import 'cart_page.dart';
import 'settings_page.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final AuthService _auth = AuthService();

  // Menu makanan
  final List<MenuItemModel> menu = [
    MenuItemModel(
      id: "1",
      name: "Cappuccino",
      image: "assets/images/cappucino.png",
      price: 20000,
    ),
    MenuItemModel(
      id: "2",
      name: "Lemon Tea",
      image: "assets/images/lemontea.png",
      price: 8000,
    ),
    MenuItemModel(
      id: "3",
      name: "Sandwich",
      image: "assets/images/sandwich.png",
      price: 15000,
    ),
    MenuItemModel(
      id: "4",
      name: "Mie Goreng",
      image: "assets/images/miegoreng.png",
      price: 10000,
    ),
    MenuItemModel(
      id: "5",
      name: "Ayam Goreng",
      image: "assets/images/ayam.png",
      price: 12000,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F2EE),

      // =====================================================
      // APPBAR DENGAN SETTINGS, LOGOUT & BADGE KERANJANG
      // =====================================================
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 151, 34, 34),
        title: const Text(
          "Menu Cafe",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          // SETTINGS
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsPage()),
              );
            },
          ),

          // LOGOUT
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () async {
              await _auth.logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
          ),
        ],
      ),

      // =====================================================
      // FLOATING CART BUTTON + BADGE
      // =====================================================
      floatingActionButton: Consumer<CartProvider>(
        builder: (context, cart, child) {
          return Stack(
            clipBehavior: Clip.none,
            children: [
              FloatingActionButton(
                backgroundColor: Colors.white,
                elevation: 6,
                child: const Icon(
                  Icons.shopping_cart,
                  color: Color.fromARGB(255, 151, 34, 34),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartPage()),
                  );
                },
              ),

              // BADGE (JIKA ADA ITEM)
              if (cart.cartCount > 0)
                Positioned(
                  right: -2,
                  top: -2,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      cart.cartCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),

      // =====================================================
      // BODY / LIST MENU
      // =====================================================
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: menu.length,
        itemBuilder: (context, index) {
          final item = menu[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailPage(item: item),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 15),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 151, 34, 34)
                        .withOpacity(0.15),
                    blurRadius: 6,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      item.image,
                      height: 70,
                      width: 70,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Rp ${item.price}",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade800,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
