import 'dart:math';

import 'package:mobileapp/model/user_model.dart';
import 'package:mobileapp/viewmodel/user_view_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../constants/colors.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController contactController = TextEditingController();

  bool checked = false;

  bool visibility = true;


  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UserViewModel>();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Sign Up",
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 26,
                  ),
                ),
              ],
            ),

            SizedBox(height: 15),


            SizedBox(height: 40),
            // Text("Email"),
            TextFormField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              // maxLines: 5,
              decoration: InputDecoration(
                hint: Text("abc@gmail.com"),
                // prefixIcon: Icon(Icons.email),
                filled: true,
                fillColor: Colors.grey.shade50,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue),
                ),
              ),
            ),

            SizedBox(height: 20),

            TextFormField(
              controller: passwordController,
              keyboardType: TextInputType.text,
              obscureText: visibility,
              decoration: InputDecoration(
                hint: Text("*******"),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      visibility = !visibility;
                    });
                  },

                  icon: Icon(
                    (visibility == true)
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent),
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue),
                ),
              ),
            ),

            SizedBox(height: 40),
            // Text("Email"),
            TextFormField(
              controller: nameController,
              keyboardType: TextInputType.text,
              // maxLines: 5,
              decoration: InputDecoration(
                hint: Text("full name"),
                // prefixIcon: Icon(Icons.email),
                filled: true,
                fillColor: Colors.grey.shade50,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue),
                ),
              ),
            ),


            SizedBox(height: 40),
            // Text("Email"),
            TextFormField(
              controller: contactController,
              keyboardType: TextInputType.number,
              // maxLines: 5,
              decoration: InputDecoration(
                hint: Text("97*******"),
                // prefixIcon: Icon(Icons.email),
                filled: true,
                fillColor: Colors.grey.shade50,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue),
                ),
              ),
            ),

            vm.laoding ?  CircularProgressIndicator() : SizedBox(
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: () async {
                  final success = await vm.register(emailController.text, passwordController.text);
                  if(success){
                    final model = UserModel(id: vm.userId ?? "", name: nameController.text, contact: contactController.text, email: emailController.text);
                    final response = await vm.addUser(vm.userId ?? "", model);
                    if(response){
                      Fluttertoast.showToast(
                        msg:  "Registration success",
                        toastLength: Toast.LENGTH_SHORT,
                        gravity: ToastGravity.CENTER,
                        timeInSecForIosWeb: 1,
                        backgroundColor: Colors.red,
                        textColor: Colors.white,
                        fontSize: 16.0,
                      );
                      Navigator.pop(context);
                    }else{
                      Fluttertoast.showToast(
                        msg:  vm.error ?? "",
                        toastLength: Toast.LENGTH_SHORT,
                        gravity: ToastGravity.CENTER,
                        timeInSecForIosWeb: 1,
                        backgroundColor: Colors.red,
                        textColor: Colors.white,
                        fontSize: 16.0,
                      );
                    }
                  }else{
                    Fluttertoast.showToast(
                      msg:  vm.error ?? "",
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.CENTER,
                      timeInSecForIosWeb: 1,
                      backgroundColor: Colors.red,
                      textColor: Colors.white,
                      fontSize: 16.0,
                    );
                  }

                },
                child: Text("Sign Up"),
              ),
            ),
          ],
        ),
      ),
      // bottomNavigationBar: ,
      // floatingActionButton: ,
      // drawer: ,
    );
  }
}