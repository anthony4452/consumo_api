import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData? icon;
  final TextInputType? keyboardType;
  final int maxLines;
  final bool requerido;
  final bool numerico;

  const CustomTextFormField({
    super.key,
    required this.label,
    required this.controller,
    this.icon,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.requerido = false,
    this.numerico = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: keyboardType,
      controller: controller,
      validator: (v) {
        if (requerido && (v == null || v.isEmpty)) {
          return "El paramero $label es requerido";
        }
        if (numerico && (int.tryParse(v!) == null)) {
          return "El paramero $label debe ser numerico";
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: label + (requerido ? " *" : ""),
        labelStyle: TextStyle(
          fontWeight: requerido ? FontWeight.bold : FontWeight.normal,
          color: requerido ? Colors.red : Colors.black,
        ),
        hintText: "Ingrese el $label del libro",
        prefixIcon: icon != null ? Icon(icon) : null,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }
}
