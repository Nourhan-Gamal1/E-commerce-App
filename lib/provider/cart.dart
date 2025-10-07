import 'package:e_commerce_app/models/item.dart';
import 'package:flutter/material.dart';

class Cart with ChangeNotifier {
  List selectedProducts = [];

  int price = 0;
  addProducts(Item product) {
    selectedProducts.add(product);
    price += product.price.round();
    notifyListeners();
  }

  removeproduct(Item product) {
    selectedProducts.remove(product);
    price -= product.price.round();
        notifyListeners();

  }
}
