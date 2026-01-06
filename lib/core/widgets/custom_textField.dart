import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  final String labelText;
  final TextEditingController controller;
  final bool isPassword;
  final bool readOnly;
  final VoidCallback? onTap;
  final TextInputType? keyboardType; // new

  const CustomTextfield({
    super.key,
    required this.labelText,
    required this.controller,
    required this.isPassword,
    this.readOnly = false,
    this.onTap,
    this.keyboardType, // optional
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, left: 16, right: 16),
      child: SizedBox(
        height: 60,
        child: TextFormField(
          controller: controller,
          maxLines: 1,
          obscureText: isPassword,
          readOnly: readOnly,
          onTap: onTap,
          keyboardType: keyboardType ?? // use provided type
              (isPassword
                  ? TextInputType.visiblePassword
                  : TextInputType.emailAddress),
          decoration: InputDecoration(
            labelText: labelText,
            labelStyle: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(width: 1, color: Colors.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(width: 1, color: Colors.blue),
            ),
            suffixIcon: readOnly ? const Icon(Icons.arrow_drop_down) : null,
          ),
        ),
      ),
    );
  }
}
