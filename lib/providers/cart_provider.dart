import 'package:flutter/material.dart';
import '../models/menu_model.dart';

class CartProvider extends ChangeNotifier {
  final List<MenuItemModel> _cart = [];
  final List<List<MenuItemModel>> _orders = []; // Riwayat pesanan

  List<MenuItemModel> get cart => _cart;
  List<List<MenuItemModel>> get orders => _orders;

  // =======================================================
  // JUMLAH ITEM DALAM CART (UNTUK BADGE NOTIF IKON KERANJANG)
  // =======================================================
  int get cartCount {
    int total = 0;
    for (var item in _cart) {
      total += item.quantity;
    }
    return total;
  }

  // =======================================================
  // TAMBAH ITEM KE CART
  // =======================================================
  void addToCart(MenuItemModel item) {
    final index = _cart.indexWhere((e) => e.id == item.id);

    if (index != -1) {
      _cart[index].quantity++;
    } else {
      // Buat item baru agar tidak mengubah instance asli
      _cart.add(MenuItemModel(
        id: item.id,
        name: item.name,
        image: item.image,
        price: item.price,
        quantity: 1,
      ));
    }

    notifyListeners();
  }

  // =======================================================
  // HAPUS ITEM DARI CART
  // =======================================================
  void removeFromCart(MenuItemModel item) {
    _cart.removeWhere((e) => e.id == item.id);
    notifyListeners();
  }

  // =======================================================
  // TAMBAH JUMLAH ITEM (+)
  // =======================================================
  void increaseQty(MenuItemModel item) {
    final index = _cart.indexWhere((e) => e.id == item.id);

    if (index != -1) {
      _cart[index].quantity++;
      notifyListeners();
    }
  }

  // =======================================================
  // KURANGI JUMLAH ITEM (-)
  // =======================================================
  void decreaseQty(MenuItemModel item) {
    final index = _cart.indexWhere((e) => e.id == item.id);

    if (index != -1) {
      if (_cart[index].quantity > 1) {
        _cart[index].quantity--;
      } else {
        _cart.removeAt(index);
      }
      notifyListeners();
    }
  }

  // =======================================================
  // TOTAL HARGA (QTY x PRICE)
  // =======================================================
  int get totalPrice {
    int total = 0;
    for (var item in _cart) {
      total += item.price * item.quantity;
    }
    return total;
  }

  // =======================================================
  // CHECKOUT / BAYAR
  // =======================================================
  void checkout() {
    if (_cart.isNotEmpty) {
      // Copy cart untuk disimpan dalam riwayat
      _orders.add(
        _cart.map((item) => MenuItemModel(
          id: item.id,
          name: item.name,
          image: item.image,
          price: item.price,
          quantity: item.quantity,
        )).toList(),
      );

      _cart.clear();
      notifyListeners();
    }
  }

  // =======================================================
  // HAPUS CART TANPA CHECKOUT
  // =======================================================
  void clearCart() {
    _cart.clear();
    notifyListeners();
  }
}
