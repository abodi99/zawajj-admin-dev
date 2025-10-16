import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/common_widgets/buttons/clickable_richtext_widget.dart';

class SocialFooter extends StatelessWidget {
  const SocialFooter({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClickableRichTextWidget(
          text1: "tDontHaveAnAccount".tr,
          text2: "tSignup".tr,
          onPressed: onPressed,
        ),
      ],
    );
  }
}
