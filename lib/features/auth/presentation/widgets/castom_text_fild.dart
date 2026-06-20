import 'package:flutter/material.dart';

class CastomTextForm extends StatelessWidget {
  const CastomTextForm({
    super.key,
    required this.controller,
    required this.hinttext,
    required this.labeltaxt,
    this.icon,
    this.password,
    this.ispassword = false,
  });
  final TextEditingController controller;
  final IconData? icon;
  final String hinttext;
  final String labeltaxt;
  final TextInputType? password;
  final bool ispassword;
  final bool isobscure = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: ispassword ? isobscure : false,
      keyboardType: ispassword
          ? TextInputType.visiblePassword
          : TextInputType.text,
      decoration: InputDecoration(
        suffixIcon: ispassword
            ? IconButton(
                onPressed: () {},
                icon: isobscure
                    ? Icon(Icons.visibility_off)
                    : Icon(Icons.visibility),
              )
            : null,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        hintText: hinttext,
        labelText: labeltaxt,
      ),
    );
  }
}
