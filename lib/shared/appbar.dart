// ignore_for_file: prefer_const_constructors

import 'package:e_commerce_app/screens/check_out.dart';
import 'package:e_commerce_app/provider/cart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductsAndPric extends StatelessWidget {
  const ProductsAndPric({super.key});

  @override
  Widget build(BuildContext context) {
     final classInstancee = Provider.of<Cart>(context);
    return   Row(
            children: [
              Stack(
                children: [
                  Positioned(
                    bottom: 21,
                    left: -1,
                    child: Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          color: Color.fromARGB(211, 164, 255, 193),
                          shape: BoxShape.circle),
                      child: Text('${classInstancee.selectedProducts.length}',
                          style: TextStyle(
                            fontSize: 18,
                          )),
                    ),
                  ),
                  IconButton(
                      onPressed: () {
                          Navigator.push(context,
                            MaterialPageRoute(builder: (context) => CheckOut()));
                      },
                      icon: Icon(
                        Icons.add_shopping_cart,
                        size: 26,
                        color: Colors.white,
                      )),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: Text(
                  '\$${classInstancee.price}',
                  style: TextStyle(fontSize: 21, color: Colors.white),
                ),
              ),
            ],
          )
        ;
  }
}