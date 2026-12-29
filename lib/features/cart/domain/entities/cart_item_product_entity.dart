class CartItemProductEntity {
  String? id;
  String? title;
  int? quantity;
  String? imageCover;

  CartItemProductEntity({
    this.id,
    required this.title,
    required this.quantity,
    required this.imageCover,
  });
}
