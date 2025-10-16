import 'package:flutter/material.dart';
import 'package:zawajj/src/constants/colors.dart';

import 'button_loading_widget.dart';

class TPrimaryButton extends StatelessWidget {
  const TPrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isFullWidth = true,
    this.width = 100.0,
  });

  final String text;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool isFullWidth;
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: isFullWidth ? double.infinity : width,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: tPrimaryColor,
            side: const BorderSide(color: tPrimaryColor) // Set border color

            ),
        onPressed: onPressed,
        child:
            isLoading ? const ButtonLoadingWidget() : Text(text.toUpperCase()),
      ),
    );
  }
}

class AlertIconButton extends StatelessWidget {
  const AlertIconButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.icon,
    this.isLoading = false,
    this.isFullWidth = true,
    this.width = 100.0,
    this.backgroundColor,
    this.height = 60.0, // Added height parameter
    this.borderColor, // Added borderColor parameter
  });

  final String text;
  final VoidCallback onPressed;
  final Icon icon;
  final bool isLoading;
  final bool isFullWidth;
  final double width;
  final Color? backgroundColor;
  final double height; // Added height field
  final Color? borderColor; // Added borderColor field

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: isFullWidth ? double.infinity : width,
      height: height, // Set the height of the button
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: isLoading
            ? const ButtonLoadingWidget()
            : Icon(icon.icon, size: height * 0.4), // Adapt icon size
        label: isLoading
            ? const SizedBox.shrink()
            : Text(
                text.toUpperCase(),
                style: TextStyle(fontSize: height * 0.3), // Adapt text size
              ),
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          side: borderColor != null
              ? BorderSide(color: borderColor!)
              : null, // Set border color
        ),
      ),
    );
  }
}
