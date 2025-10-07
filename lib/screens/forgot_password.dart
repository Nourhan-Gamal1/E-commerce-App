import 'package:e_commerce_app/screens/sign_in.dart';
import 'package:e_commerce_app/shared/constant.dart';
import 'package:e_commerce_app/shared/shared_text_field.dart';
import 'package:e_commerce_app/shared/snackbar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;

  resetPassword() async {
    setState(() {
      isLoading = true;
    });

    try {
      await FirebaseAuth.instance
          .sendPasswordResetEmail(email: emailController.text);
            Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => Login()));
      // showSnackBar(context, 'donee - please check your email');
    } on FirebaseAuthException catch (e) {
      showSnackBar(context, 'Error: ${e.code}');
    }

    setState(() {
      isLoading = false;
    });
  
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appbarGreen,
        title: Text(
          'Reset Password',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Enter your email to reset your paswword.',
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(
                  height: 30,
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
                SizedBox(
                  height: 30,
                ),
                ElevatedButton(
                    style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(BTNgreen),
                        padding: WidgetStatePropertyAll(EdgeInsets.all(12)),
                        shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)))),
                
                
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        resetPassword();
                      } else {
                        showSnackBar(context, 'Error');
                      }
                    },
                    child: isLoading
                        ? CircularProgressIndicator(
                            color: Colors.white,
                          )
                        : Text(
                            'reset password',
                            style: TextStyle(color: Colors.white, fontSize: 19),
                          ))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
