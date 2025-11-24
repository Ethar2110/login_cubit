

import 'package:flutter/material.dart';

class CustomInputField extends StatefulWidget {
  //final String labelText;
  final String hintText;

  final bool suffixIcon;
  final bool? isDense;
  final bool obscureText;
  final TextEditingController? controller;
  final IconData?  prifixIcon; //added

  const CustomInputField(
      {Key? key,
        //required this.labelText,
        required this.hintText,
        this.suffixIcon = false,
        this.isDense,
        this.obscureText = false,
        this.controller,
        this.prifixIcon //added
      })
      : super(key: key);

  @override
  State<CustomInputField> createState() => _CustomInputFieldState();
}

class _CustomInputFieldState extends State<CustomInputField> {
  bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          style: TextStyle(color: Colors.white), //added
          obscureText: (widget.obscureText && _obscureText),
          decoration: InputDecoration(
            prefixIcon: Icon(widget.prifixIcon),
            // labelText: 'Enter yur password',
            labelStyle: TextStyle(color: Colors.grey),//added
            hintText: widget.hintText,
            hintStyle: TextStyle(color: Colors.white),//added
            border: OutlineInputBorder(),
            suffixIcon: widget.suffixIcon
                ? IconButton(
              icon: Icon(
                _obscureText
                    ? Icons.remove_red_eye
                    : Icons.visibility_off_outlined,
                color: Colors.black54,
              ),
              onPressed: () {
                setState(() {
                  _obscureText = !_obscureText;
                });
              },
            )
                : null,
            suffixIconConstraints: (widget.isDense != null)
                ? const BoxConstraints(maxHeight: 33)
                : null,
          ),
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: (textValue) {
            if (textValue == null || textValue.isEmpty) {
              return 'required!';
            }
            return null;
          },
          controller: widget.controller,
        ),
      ],
    );
  }
}
