import 'package:flutter/material.dart';
import '../models/product.dart';
import 'package:provider/provider.dart';

class CartProvider extends ChangeNotifier {
  final List _cart = [];
  List get cart => _cart;

  void toggleProduct(Product product) {
    if (_cart.contains(product)) {
      for (Product element in _cart) {
        element.quantity++;
      }
    } else {
      _cart.add(product);
    }

    notifyListeners();
  }

  incremenetQuantity(int index) => _cart[index].quantity++;
  decremenetQuantity(int index) => _cart[index].quantity--;

  getTotalPrice() {
    double total = 0.0;
    for (Product element in _cart) {
      total += element.price * element.quantity;
    }
    return total;
  }

  static CartProvider of(BuildContext context, {bool listen = true}) {
    return Provider.of<CartProvider>(context, listen: listen);
  }
}
