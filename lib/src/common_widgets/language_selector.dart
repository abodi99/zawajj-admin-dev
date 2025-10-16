import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/constants/colors.dart';
import 'package:zawajj/src/utils/helper/app_storage.dart';

class LanguageSelector extends StatelessWidget {
  final Color backgroundColor;
  final Color iconColor;

  const LanguageSelector({
    super.key,
    required this.backgroundColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: GestureDetector(
        onTap: () {
          showMenu(
            context: context,
            position: RelativeRect.fromRect(
              const Rect.fromLTWH(0, 0, 0, 0), // Initial Rect
              Offset.zero &
                  context
                      .findRenderObject()!
                      .paintBounds
                      .size, // Relative to parent
            ),
            items: [
              const PopupMenuItem(
                value: 'en_US',
                child: Text('English', style: TextStyle(color: Colors.white)),
              ),
              const PopupMenuItem(
                value: 'sv_SE',
                child: Text('Svenska', style: TextStyle(color: Colors.white)),
              ),
              const PopupMenuItem(
                value: 'ar_SA',
                child: Text('العربية', style: TextStyle(color: Colors.white)),
              ),
            ],
            color: tPrimaryColor,
          ).then((value) {
            if (value != null) {
              StorageService.changeLanguage(value);
            }
          });
        },
        child: Row(
          children: [
            Icon(Icons.language, color: iconColor),
            const SizedBox(width: 5),
            Text('languageCode'.tr, style: TextStyle(color: iconColor)),
            const SizedBox(width: 5),
            Icon(Icons.arrow_drop_down, color: iconColor),
          ],
        ),
      ),
    );
  }
}
