import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final bool isPassword;
  final bool isEmail;
  final GlobalKey globalKey;
  final String? Function(String?)? customValidator;

  const CustomTextField({
    required this.controller,
    required this.label,
    this.isPassword = false,
    this.isEmail = false,
    this.customValidator,
    super.key, required this.globalKey,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool isObscured = false;

  @override
  void initState() {
    super.initState();
    isObscured = widget.isPassword;
  }

  String? _validator(String? value) {
    if (widget.isEmail) {
      const pattern = r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$';
      final regex = RegExp(pattern);
      if (value == null || value.isEmpty) {
        return 'Email cannot be empty';
      } else if (!regex.hasMatch(value)) {
        return 'Enter a valid email address';
      }
    }
    if (widget.isPassword) {
      if (value == null || value.isEmpty) {
        return 'Password cannot be empty';
      } else if (value.length < 6) {
        return 'Password must be at least 6 characters';
      }
    }
    if (widget.customValidator != null) {
      return widget.customValidator!(value);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: widget.globalKey,
      controller: widget.controller,
      obscureText: isObscured,
      decoration: InputDecoration(
        labelText: widget.label,
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey, width: 2.0),
          borderRadius: BorderRadius.circular(20),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey, width: 2.0),
          borderRadius: BorderRadius.circular(20),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey, width: 2.0),
          borderRadius: BorderRadius.circular(20),
        ),
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  isObscured ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () => setState(() => isObscured = !isObscured),
              )
            : null,
      ),
      validator: _validator,
      keyboardType: widget.isEmail
          ? TextInputType.emailAddress
          : TextInputType.text,
      autovalidateMode: AutovalidateMode.onUserInteraction,
    );
  }
}
