// ignore_for_file: prefer_const_constructors

import 'package:e_commerce_app/provider/cart.dart';
import 'package:e_commerce_app/shared/appbar.dart';
import 'package:e_commerce_app/shared/constant.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CheckOut extends StatefulWidget {
  const CheckOut({super.key});

  @override
  State<CheckOut> createState() => _CheckOutState();
}

class _CheckOutState extends State<CheckOut> {
  @override
  Widget build(BuildContext context) {
    final classInstancee = Provider.of<Cart>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appbarGreen,
        title: Text(
          'Check Out',
          style: TextStyle(color: Colors.white),
        ),
        // ignore: prefer_const_literals_to_create_immutables
        actions: [ProductsAndPric()],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            child: SizedBox(
              height: 500,
              child: ListView.builder(
                  padding: EdgeInsets.all(10),
                  itemCount: classInstancee.selectedProducts.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Card(
                      child: ListTile(
                        title: Text(classInstancee.selectedProducts[index].name),
                        subtitle: Text(
                            "${classInstancee.selectedProducts[index].price} - ${classInstancee.selectedProducts[index].location}"),
                        leading: CircleAvatar(
                          backgroundImage: AssetImage(
                              classInstancee.selectedProducts[index].imgPath),
                        ),
                        trailing: IconButton(
                            onPressed: () {
                              classInstancee.removeproduct(classInstancee.selectedProducts[index]);
                            
                            },
                            icon: Icon(Icons.delete,color: const Color.fromARGB(220, 221, 99, 91),)),
                      ),
                    );
                  }),
            ),
          ),
          SizedBox(height: 50,),
          ElevatedButton(
            style: ButtonStyle(
              padding: WidgetStatePropertyAll(EdgeInsets.all(12)),
              backgroundColor: WidgetStatePropertyAll(BTNpink),
              shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius:BorderRadius.circular(14))),

            ),
            onPressed: (){},
             child: Text('pay \$${classInstancee.price}',style: TextStyle(color: Colors.white,fontSize: 26),))
        ],
      ),
    );
  }
}
