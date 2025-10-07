// ignore_for_file: prefer_const_constructors

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce_app/screens/sign_in.dart';
import 'package:e_commerce_app/shared/constant.dart';
import 'package:e_commerce_app/shared/shared_text_field.dart';
import 'package:e_commerce_app/shared/snackbar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  // final _formkey = GlobalKey<FormState>();
  bool isVisible = false;
  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final usernameController = TextEditingController();
  final ageController = TextEditingController();
  final titleController = TextEditingController();

  bool is8Char = false;
  bool has1number = false;
  bool hasuppercase = false;
  bool haslowercase = false;
  bool hasSpecialChar = false;

  onPasswordChange(String password) {
    is8Char = false;
    has1number = false;
    hasuppercase = false;
    haslowercase = false;
    hasSpecialChar = false;

    setState(() {
      if (password.contains(RegExp(r'.{8,}'))) {
        is8Char = true;
      }
      if (password.contains(RegExp(r'[0-9]'))) {
        has1number = true;
      }
      if (password.contains(RegExp(r'[A-Z]'))) {
        hasuppercase = true;
      }
      if (password.contains(RegExp(r'[a-z]'))) {
        haslowercase = true;
      }
      if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
        hasSpecialChar = true;
      }
    });
  }
   register() async {
    setState(() {
      isLoading = true;
    });

    try {
      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );

      // print(credential.user!.uid);
        // showSnackBar(context);



      CollectionReference users =
          FirebaseFirestore.instance.collection('noury');

      users
          .doc(credential.user!.uid)
          .set({
            'username': usernameController.text,
            'age': ageController.text,
            "title": titleController.text,
            "email": emailController.text,
            "pass": passwordController.text,
          })
          .then((value) => print("User Added"))
          .catchError((error) => print("Failed to add user: $error"));
    } 
    on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        showSnackBar(context, "The password provided is too weak.");
      } else if (e.code == 'email-already-in-use') {
        showSnackBar(context, "The account already exists for that email.");
      } else {
        showSnackBar(context, "ERROR - Please try again late");
      }
    } catch (err) {
      showSnackBar(context, err.toString());
    }

  // register() async {
  //   setState(() {
  //     isLoading = true;
  //   });
  //   try {
  //     final credential =
  //         await FirebaseAuth.instance.createUserWithEmailAndPassword(
  //       email: emailController.text,
  //       password: passwordController.text,
  //     );
  //     print(credential.user!.uid);
  //     CollectionReference users =
  //         FirebaseFirestore.instance.collection('noury');

  //     users
  //         .doc(credential.user!.uid)
  //         .set({
  //           'username': usernameController.text,
  //           'age': ageController.text,
  //           'title': titleController.text,
  //           'email': emailController.text,
  //           'password': passwordController.text,
  //         })
  //         .then((value) => print("User Added"))
  //         .catchError((error) => print("Failed to add user: $error"));
  //   } on FirebaseAuthException catch (e) {
  //     if (e.code == 'weak-password') {
  //       if (!mounted) return;

  //       showSnackBar(context, 'The password provided is too weak.');
  //     } else if (e.code == 'email-already-in-use') {
  //       if (!mounted) return;

  //       showSnackBar(context, 'The account already exists for that email.');
  //     } else {
  //       if (!mounted) return;

  //       showSnackBar(context, 'Error - try again later.${e.code}');
  //     }
  //   } catch (error) {
  //     if (!mounted) return;
  //     showSnackBar(context, error.toString());
  //   }
    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    usernameController.dispose();
    ageController.dispose();
    titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appbarGreen,
        title: Text(
          'Register',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 80,
                ),
                TextField(
                    controller: usernameController,
                    keyboardType: TextInputType.text,
                    decoration: decorationTextfield.copyWith(
                        hintText: 'Enter Your Username',
                        suffixIcon: Icon(Icons.person))),
                const SizedBox(
                  height: 33,
                ),
                TextField(
                    controller: ageController,
                    keyboardType: TextInputType.number,
                    decoration: decorationTextfield.copyWith(
                        hintText: 'Enter Your age',
                        suffixIcon: Icon(Icons.numbers_outlined))),
                const SizedBox(
                  height: 33,
                ),
                TextField(
                    controller: titleController,
                    keyboardType: TextInputType.text,
                    decoration: decorationTextfield.copyWith(
                        hintText: 'Enter Your title',
                        suffixIcon: Icon(Icons.person_2_outlined))),
                const SizedBox(
                  height: 33,
                ),
                TextFormField(
                    // we return "null" when something is valid
                    validator: (email) {
                      return email!.contains((RegExp(
                              r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")))
                          ? null
                          : "Enter a valid Email";
                    },
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    obscureText: false,
                    decoration: decorationTextfield.copyWith(
                        hintText: 'Enter Your Email',
                        suffixIcon: Icon(Icons.email))),
                const SizedBox(
                  height: 33,
                ),
                TextFormField(
                    onChanged: (password) {
                      onPasswordChange(password);
                    },
                    // we return "null" when something is valid
                    validator: (value) {
                      return value!.length < 8
                          ? "Enter at Least 8 Character"
                          : null;
                    },
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    controller: passwordController,
                    keyboardType: TextInputType.text,
                    obscureText: isVisible ? false : true,
                    decoration: decorationTextfield.copyWith(
                        hintText: 'Enter Your Password',
                        suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                isVisible = !isVisible;
                              });
                            },
                            icon: isVisible
                                ? Icon(Icons.visibility_off)
                                : Icon(Icons.visibility)))),
                const SizedBox(
                  height: 13,
                ),
                Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                          color: is8Char ? Colors.green : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: Color.fromARGB(255, 164, 158, 158))),
                      child: Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                    SizedBox(
                      width: 11,
                    ),
                    Text('At Least 8 Characters')
                  ],
                ),
                const SizedBox(
                  height: 13,
                ),
                Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                          color: has1number ? Colors.green : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: Color.fromARGB(255, 164, 158, 158))),
                      child: Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                    SizedBox(
                      width: 11,
                    ),
                    Text('At Least 1 number')
                  ],
                ),
                const SizedBox(
                  height: 13,
                ),
                Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                          color: hasuppercase ? Colors.green : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: Color.fromARGB(255, 164, 158, 158))),
                      child: Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                    SizedBox(
                      width: 11,
                    ),
                    Text('Has Uppercase')
                  ],
                ),
                const SizedBox(
                  height: 13,
                ),
                Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                          color: haslowercase ? Colors.green : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: Color.fromARGB(255, 164, 158, 158))),
                      child: Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                    SizedBox(
                      width: 11,
                    ),
                    Text('Has Lowercase')
                  ],
                ),
                const SizedBox(
                  height: 13,
                ),
                Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                          color: hasSpecialChar ? Colors.green : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: Color.fromARGB(255, 164, 158, 158))),
                      child: Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                    SizedBox(
                      width: 11,
                    ),
                    Text('Has Special Characters')
                  ],
                ),
                const SizedBox(
                  height: 33,
                ),
                ElevatedButton(
                    style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(BTNgreen),
                        padding: WidgetStatePropertyAll(EdgeInsets.all(12)),
                        shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)))),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        await register();
                        if (context.mounted) {
                          Navigator.pushReplacement(context,
                              MaterialPageRoute(builder: (context) => Login()));
                        }
                      } else {
                        showSnackBar(context, 'Error');
                      }
                    },
                    child: isLoading
                        ? CircularProgressIndicator(
                            color: Colors.white,
                          )
                        : Text(
                            '    Register   ',
                            style: TextStyle(color: Colors.white, fontSize: 19),
                          )
                    // child: CircularProgressIndicator(color: Colors.white,)
                    ),
                const SizedBox(
                  height: 33,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Already have an account?  ',
                        style: TextStyle(fontSize: 18)),
                    TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(context,
                              MaterialPageRoute(builder: (context) => Login()));
                        },
                        child: Text(
                          'Sign in',
                          style: TextStyle(
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.blue,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ))
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
