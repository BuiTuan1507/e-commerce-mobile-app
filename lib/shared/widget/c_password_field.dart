import 'package:flutter/material.dart';
import '../styles/app_colors.dart';
import 'c_text_field.dart';

class CPasswordField extends StatefulWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final AutovalidateMode? autovalidateMode;
  final TextInputAction? textInputAction;

  const CPasswordField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.errorText,
    this.onChanged,
    this.validator,
    this.autovalidateMode,
    this.textInputAction,
  });

  @override
  State<CPasswordField> createState() => _CPasswordFieldState();
}

class _CPasswordFieldState extends State<CPasswordField> {
  bool _obscureText = true;

  void _toggleVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CTextField(
      controller: widget.controller,
      hintText: widget.hintText,
      labelText: widget.labelText,
      errorText: widget.errorText,
      onChanged: widget.onChanged,
      validator: widget.validator,
      autovalidateMode: widget.autovalidateMode,
      textInputAction: widget.textInputAction,
      keyboardType: TextInputType.visiblePassword,
      maxLines: 1,
      suffixIcon: IconButton(
        icon: Icon(
          _obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          color: AppColors.textSecondary,
          size: 20,
        ),
        onPressed: _toggleVisibility,
      ),
    );
  }
}