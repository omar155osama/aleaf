import 'package:aleaf/core/utlis/constant.dart';
import 'package:flutter/material.dart';

class TextFeildWidget extends StatefulWidget {
  const TextFeildWidget({
    super.key,
    required this.hint,
    this.icon,
    this.onSaved,
    this.isPassword = false,
    required this.label,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.confirmPasswordValidator = false,
    this.controller,
  });
  final String hint;
  final IconData? icon;
  final void Function(String?)? onSaved;
  final bool isPassword;
  final String label;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final bool confirmPasswordValidator;
  final TextEditingController? controller;

  @override
  State<TextFeildWidget> createState() => _TextFeildWidgetState();
}

class _TextFeildWidgetState extends State<TextFeildWidget> {
  bool obscureText = true;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: TextFormField(
        controller: widget.controller ?? TextEditingController(),
        keyboardType: widget.keyboardType,
        validator:
            widget.confirmPasswordValidator
                ? widget.validator
                : (value) {
                  if (value!.isEmpty) {
                    return "required filled";
                  } else {
                    return null;
                  }
                },
        onSaved: widget.onSaved,
        obscureText: widget.isPassword ? obscureText : !obscureText,
        cursorColor: kSeconderyColor,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          hintText: widget.hint,
          labelText: widget.label,
          labelStyle: TextStyle(color: Colors.black),
          suffixIcon: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child:
                widget.isPassword
                    ? IconButton(
                      onPressed: () {
                        setState(() {
                          obscureText = !obscureText;
                        });
                      },
                      icon: Icon(
                        obscureText ? Icons.visibility_off : Icons.visibility,
                      ),
                    )
                    : Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Icon(widget.icon),
                    ),
          ),
          suffixStyle: TextStyle(color: kSeconderyColor),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide(color: Colors.black),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: kSeconderyColor),
            borderRadius: BorderRadius.circular(8),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }
}
