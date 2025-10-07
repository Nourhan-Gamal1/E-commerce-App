import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce_app/shared/constant.dart';
import 'package:e_commerce_app/shared/getDataFromFirestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final credential = FirebaseAuth.instance.currentUser;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: appbarGreen,
          title: Text(
            'Profile',
            style: TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton.icon(
                icon: Icon(
                  Icons.logout,
                  color: Colors.white,
                  size: 20,
                ),
                onPressed: () async {
                  await FirebaseAuth.instance.signOut();
                  Navigator.pop(context);
                },
                label: Text(
                  'logout',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                )),
          ]),
      body: Padding(
        padding: const EdgeInsets.all(22.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 131, 177, 255),
                      borderRadius: BorderRadius.circular(15)),
                  child: Text(
                    'Info from firebase Auth',
                    style: TextStyle(fontSize: 22),
                  ),
                ),
              ),
              SizedBox(
                height: 18,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Email : ${credential!.email}',
                      style: TextStyle(fontSize: 18)),
                  SizedBox(
                    height: 10,
                  ),
                  // DateFormate('MMM d,y').formate(credential!.metadata.creationTime)
                  Text(
                    //

                    "Created date:   ${DateFormat("MMMM d, y").format(credential!.metadata.creationTime!)}   ",
                    style: TextStyle(
                      fontSize: 17,
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                      'Last Signed in : ${DateFormat('MMM d,y').format(credential!.metadata.lastSignInTime!)}',
                      style: TextStyle(fontSize: 18)),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Center(
                  child: TextButton(
                      onPressed: () {
                        CollectionReference users =
                            FirebaseFirestore.instance.collection('noury');
                        users.doc(credential!.uid).delete();

                        credential!.delete();

                        
                          Navigator.pop(context);
                        
                      },
                      child: Text(
                        'Delete User',
                        style: TextStyle(color: Colors.blue, fontSize: 20),
                      ))),
              SizedBox(
                height: 20,
              ),
              Center(
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 131, 177, 255),
                      borderRadius: BorderRadius.circular(15)),
                  child: Text(
                    'Info from firebase firestore',
                    style: TextStyle(fontSize: 22),
                  ),
                ),
              ),
              GetDataFromFirestore(
                documentId: credential!.uid,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
