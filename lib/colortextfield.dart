import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ColorTextField extends StatelessWidget {
  const ColorTextField({
    super.key,
    required this.textColor,
    required this.argbcolor,
    required this.label,
    required this.editedCallback,
  });

  final Color textColor;
  final Color argbcolor;
  final String label;
  final Function editedCallback;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      child: TextField(
        onChanged: (value) => editedCallback(value),
        maxLength: 3,
        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))],
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: argbcolor),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: textColor),
          ),
        ),
        style: TextStyle(color: argbcolor),
      ),
    );
  }
}
