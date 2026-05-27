import 'package:flutter/material.dart';

class TextfieldWidget extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final FocusNode? focusNode;

  const TextfieldWidget({
    required this.label,
    required this.controller,
    this.focusNode,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(bottom: 16),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }
}
