import 'package:flutter/material.dart';

class BuildTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final TextInputType type;

  const BuildTextField({
    Key? key,
    required this.controller,
    required this.label,
    required this.type,
  }) : super(key: key);

  @override
  State<BuildTextField> createState() => _BuildTextFieldState();
}

class _BuildTextFieldState extends State<BuildTextField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: widget.controller, // Acessa via 'widget.'
        decoration: InputDecoration(
          labelText: widget.label, // Acessa via 'widget.'
          border: const OutlineInputBorder(),
        ),
        keyboardType: widget.type, // Acessa via 'widget.'
      ),
    );
  }
}
