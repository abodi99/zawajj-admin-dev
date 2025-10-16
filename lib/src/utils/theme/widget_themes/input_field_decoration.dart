import 'package:flutter/material.dart';
import 'package:zawajj/src/constants/colors.dart';

InputDecoration fieldDecoration(Widget prefixIcon) {
  return InputDecoration(
    filled: true,
    floatingLabelBehavior: FloatingLabelBehavior.never,
    border: const OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(10.0)),
      borderSide: BorderSide(
        color: tPrimaryColor,
      ),
    ),
    focusedBorder: const OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(10.0)),
      borderSide: BorderSide(
        color: tPrimaryColor,
      ),
    ),
    enabledBorder: const OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(10.0)),
      borderSide: BorderSide(
        color: tSecondaryColor,
      ),
    ),
    prefixIcon: prefixIcon,
  );
}
