// ignore_for_file: prefer_const_constructors

import 'package:e_commerce_app/models/item.dart';
import 'package:e_commerce_app/shared/appbar.dart';
import 'package:e_commerce_app/shared/constant.dart';
import 'package:flutter/material.dart';

class DetailsScreen extends StatefulWidget {
final  Item product;
   const DetailsScreen({super.key,required this.product});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  
  
  bool isShowMore = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appbarGreen,
        title: Text(
          'Details',
          style: TextStyle(color: Colors.white),
        ),
        // ignore: prefer_const_literals_to_create_immutables
        actions: [
    ProductsAndPric()
    ],
      ),
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.fromLTRB(5, 10, 5, 20),
          child: Column(
            children: [
              Image.asset(
                widget.product.imgPath,
                fit: BoxFit.cover,
              ),
              SizedBox(
                height: 16,
              ),
              Text(
                '\$${widget.product.price}',
                style: TextStyle(fontSize: 24),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    margin: EdgeInsets.only(left: 3),
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: Colors.orange),
                    child: Text(
                      'New',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                  SizedBox(
                    width: 8,
                  ),
                  Row(
                    // ignore: prefer_const_literals_to_create_immutables
                    children: [
                      Icon(
                        Icons.star,
                        color: const Color.fromARGB(255, 255, 183, 59),
                        size: 32,
                      ),
                      Icon(
                        Icons.star,
                        color: const Color.fromARGB(255, 255, 183, 59),
                        size: 32,
                      ),
                      Icon(
                        Icons.star,
                        color: const Color.fromARGB(255, 255, 183, 59),
                        size: 32,
                      ),
                      Icon(
                        Icons.star,
                        color: const Color.fromARGB(255, 255, 183, 59),
                        size: 32,
                      ),
                      Icon(
                        Icons.star,
                        color: const Color.fromARGB(255, 255, 183, 59),
                        size: 32,
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 28,
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        color: Colors.green,
                      ),
                      Text(
                        widget.product.location,
                        style: TextStyle(fontSize: 18),
                      )
                    ],
                  )
                ],
              ),
              SizedBox(
                height: 16,
              ),
              SizedBox(
                  width: double.infinity,
                  child: Text(
                    'Details: ',
                    style: TextStyle(fontSize: 24),
                    textAlign: TextAlign.start,
                  )),
              SizedBox(
                height: 16,
              ),
              Text(
                'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy tttttttttttttttttttttttttttttttttttttttttttttttttttt eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx ttttttttttttttttttttttttttttttttttttttt hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee rrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrr eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee',
                style: TextStyle(
                  fontSize: 20,
                ),
                maxLines: isShowMore ? null : 3,
                overflow: TextOverflow.fade,
              ),
              TextButton(
                  onPressed: () {
                    setState(() {
                      isShowMore = !isShowMore;
                    });
                  },
                  child: Text(
                    isShowMore ? 'show less' : 'show more',
                    style: TextStyle(fontSize: 18, color: Colors.blue),
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
