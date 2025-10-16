import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InputTitle extends StatelessWidget {
  final String inputTitleName;

  const InputTitle({
    super.key,
    required this.inputTitleName,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Get.locale?.languageCode == 'ar'
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Text(
        inputTitleName,
        style: Theme.of(context).textTheme.titleMedium,
      ),
    );
  }
}
