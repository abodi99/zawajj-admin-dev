import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/common_widgets/buttons/primary_button.dart';

class ConfirmationAlertDialog extends StatelessWidget {
  const ConfirmationAlertDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('confirmTitle'.tr),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'confirmMessage4'.tr,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 8.0),
          Text(
            'confirmMessage5'.tr,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 8.0),
          Text(
            'confirmMessage3'.tr,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          )
        ],
      ),
      actions: <Widget>[
        TPrimaryButton(
          isFullWidth: false,
          onPressed: () => Navigator.of(context).pop(true),
          text: "yes".tr,
        ),
        SizedBox(
            width: 100,
            child: OutlinedButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text("no".tr))),
      ],
    );
  }
}
