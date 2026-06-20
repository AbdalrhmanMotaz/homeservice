import 'package:flutter/material.dart';

class search_texte_filde extends StatelessWidget {
  const search_texte_filde({
    super.key,
    required this.textcontroler,
  });

  final TextEditingController textcontroler;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: textcontroler,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        
        fillColor: Color(0xfff9f9f9),
        hint: Text("Search what you need..."),
      ),
    );
  }
}
