import 'package:flutter/material.dart';

class LockboxTextField extends StatefulWidget {
  const LockboxTextField({
    required this.controller,
    required this.hintText,
    super.key,
    this.canObscureText = true,
    this.minLines,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String hintText;
  final bool canObscureText;
  final int? minLines;
  final int? maxLines;

  @override
  State<LockboxTextField> createState() => _LockboxTextFieldState();
}

class _LockboxTextFieldState extends State<LockboxTextField> {
  bool _obscurePassword = false;

  @override
  void initState() {
    _obscurePassword = widget.canObscureText;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: widget.canObscureText && _obscurePassword,
      onTapOutside: (_) {
        FocusScope.of(context).unfocus();
      },
      minLines: widget.minLines,
      maxLines: widget.maxLines,
      decoration: InputDecoration(
        labelText: widget.hintText,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        suffixIcon: widget.canObscureText
            ? IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility : Icons.visibility_off,
                ),
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
              )
            : null,
      ),
    );
  }
}
