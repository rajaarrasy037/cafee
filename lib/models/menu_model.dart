class MenuItemModel {
  final String id;       // ID unik untuk setiap item
  final String name;
  final String image;
  final int price;

  int quantity;          // jumlah item di cart

  MenuItemModel({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    this.quantity = 0,   // default 0
  });
}
