import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:login_provider_api/custom_widget/custon_textfield.dart';
import 'package:login_provider_api/provider/user_provider.dart';
import 'package:login_provider_api/screens/home.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  final passController = TextEditingController();
  final emailController = TextEditingController();
  final _key = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<UserProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        title: Text("Login Page"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.account_circle_outlined, size: 100),
            Form(
              key: _key,
              child: Column(
                children: [
                  SizedBox(height: 35),
                  MyTextField(
                    title: "Email",
                    icon: Icons.email,
                    controller: emailController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "email is empty";
                      } else if (!value.contains('@')) {
                        return "email not correct";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 15),
                  MyTextField(
                    title: "Password",
                    icon: Icons.password,
                    controller: passController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "password is empty";
                      } else if (value.length < 4) {
                        return "password must be greater than 8 characters";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueGrey,
                      elevation: 4,
                      padding: EdgeInsets.symmetric(
                        horizontal: 100,
                        vertical: 15,
                      ),
                    ),
                    onPressed: () async {
                      if (_key.currentState!.validate()) {
                        await provider.login(
                          emailController.text,
                          passController.text,
                        );
                        var mymodel = provider.userModel;
                        if (mymodel != null && mymodel.status == true) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Login Successfully")),
                          );
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => home()),
                          );
                        }
                      }
                    },
                    child: Text(
                      "Submit",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
