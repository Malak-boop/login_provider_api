import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final String title;
  final IconData icon;
  final TextEditingController controller;
  final String? Function(String?) validator;


  const MyTextField({super.key, required this.title, required this.icon,required this.controller,required this.validator});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      decoration:InputDecoration(
        prefixIcon: Icon(icon),
        label: Text(title),
          border: OutlineInputBorder(),

      ) ,
    );
  }
}
