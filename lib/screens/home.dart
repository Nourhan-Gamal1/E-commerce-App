// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, sort_child_properties_last

import 'package:e_commerce_app/models/item.dart';
import 'package:e_commerce_app/screens/Profile.dart';
import 'package:e_commerce_app/screens/check_out.dart';
import 'package:e_commerce_app/screens/details_screen.dart';
import 'package:e_commerce_app/provider/cart.dart';
import 'package:e_commerce_app/shared/appbar.dart';
import 'package:e_commerce_app/shared/constant.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final cartclassInstancee = Provider.of<Cart>(context);
    return Scaffold(
      drawer: Drawer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                UserAccountsDrawerHeader(
                    currentAccountPicture: CircleAvatar(
                      backgroundImage:
                          AssetImage('assets/imgs/Snapchat-579633861.jpg'),
                      radius: 55,
                    ),
                    decoration: BoxDecoration(
                      image: DecorationImage(
                          image:
                              AssetImage('assets/imgs/Snapchat-579633861.jpg'),
                          fit: BoxFit.cover),
                    ),
                    accountName: Text('Nour',
                        style: TextStyle(fontSize: 18, color: Colors.black)),
                    accountEmail: Text('nour@gmail.com',
                        style: TextStyle(fontSize: 18, color: Colors.black))),
                ListTile(
                    title: Text("Home"),
                    leading: Icon(Icons.home),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Home(),
                        ),
                      );
                    }),
                ListTile(
                    title: Text("My products"),
                    leading: Icon(Icons.add_shopping_cart),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CheckOut(),
                        ),
                      );
                    }),
                ListTile(
                    title: Text("About"),
                    leading: Icon(Icons.help_center),
                    onTap: () {}),
                ListTile(
                    title: Text("Profile page"),
                    leading: Icon(Icons.person_2_outlined),
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Profile()));
                    }),
                ListTile(
                    title: Text("Logout"),
                    leading: Icon(Icons.exit_to_app),
                    onTap: () async {
                      await FirebaseAuth.instance.signOut();
                    }),
              ],
            ),
            Container(
              margin: EdgeInsets.only(bottom: 25),
              child: Text("Developed by Nourhan Gamal © 2025",
                  style: TextStyle(fontSize: 16)),
            )
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: appbarGreen,
        title: Text(
          'Home',
          style: TextStyle(color: Colors.white),
        ),
        actions: [ProductsAndPric()],
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 20,
          crossAxisSpacing: 10,
          childAspectRatio: 2 / 2,
        ),
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.only(top: 10),
            child: GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              DetailsScreen(product: clouses[index])));
                },
                child: GridTile(
                    child: Stack(
                      children: [
                        Positioned(
                            top: -5,
                            right: 0,
                            left: 0,
                            bottom: -88,
                            child: Image.asset(clouses[index].imgPath)),
                      ],
                    ),
                    footer: GridTileBar(
                        title: Text('\$${clouses[index].price}',
                            style: TextStyle(fontSize: 18, color: Colors.red)),
                        trailing: IconButton(
                            onPressed: () {
                              cartclassInstancee.addProducts(clouses[index]);
                            },
                            icon: Icon(
                              Icons.add,
                              color: Colors.redAccent,
                            ))))),
          );
        },
        itemCount: clouses.length,
      ),
    );
  }
}
