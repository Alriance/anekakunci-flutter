import '../../../../core/models/part.dart';

class CartItem {
  final Part part;
  int qty;

  CartItem({required this.part, this.qty = 1});

  int get totalPrice => part.harga * qty;
}
