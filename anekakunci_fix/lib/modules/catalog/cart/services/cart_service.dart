import '../models/cart_item.dart';
import '../../../../core/models/part.dart';

class CartService {
  CartService._internal();

  static final CartService instance = CartService._internal();

  factory CartService() => instance;

  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  void addItem(Part part) {
    final index = _items.indexWhere((item) => item.part.id == part.id);

    if (index >= 0) {
      _items[index].qty++;
    } else {
      _items.add(CartItem(part: part, qty: 1));
    }
  }

  void removeItem(CartItem item) {
    _items.remove(item);
  }

  int get totalHarga {
    return _items.fold(0, (total, item) => total + item.totalPrice);
  }

  void clear() {
    _items.clear();
  }
}
