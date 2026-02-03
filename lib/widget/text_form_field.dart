import 'package:flutter/material.dart';

class CustomTextEditingControler extends StatefulWidget {
  final String? hintText;
  final String? labelText;
  final Widget? prefixIcon;
  final Widget? suffixIconButton;
  final bool obscureText;
  final TextEditingController? controler;
  final String? Function(String?)? validator;

  const CustomTextEditingControler({
    super.key,
    required this.hintText,
    required this.labelText,
    required this.prefixIcon,
    this.suffixIconButton,
    this.obscureText = false,
    required this.controler,
    required this.validator,
  });

  @override
  State<CustomTextEditingControler> createState() =>
      _CustomTextEditingControlerState();
}

class _CustomTextEditingControlerState
    extends State<CustomTextEditingControler> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: widget.validator,
      obscureText: widget.obscureText,
      controller: widget.controler,
      decoration: InputDecoration(
        hintText: widget.hintText,
        labelText: widget.labelText,
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.suffixIconButton,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Colors.grey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Colors.grey),
        ),
      ),
    );
  }
}
