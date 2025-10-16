import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/common_widgets/form/input_title_Widget.dart';

class ChildrenWidget extends StatelessWidget {
  final int kids;
  final ValueChanged<int> onKidsChanged;

  const ChildrenWidget({
    super.key,
    required this.kids,
    required this.onKidsChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (Get.locale?.languageCode == 'ar_SA') ...[
              IconButton(
                icon: const Icon(Icons.add, size: 20),
                onPressed: () => onKidsChanged((kids + 1).clamp(0, 10)),
              ),
              Text(
                '$kids',
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall!
                    .copyWith(fontSize: 20),
              ),
              IconButton(
                icon: const Icon(Icons.remove, size: 20),
                onPressed: () => onKidsChanged((kids - 1).clamp(0, 10)),
              ),
              const Spacer(),
              InputTitle(inputTitleName: 'kids'.tr),
            ] else ...[
              InputTitle(inputTitleName: 'kids'.tr),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.remove, size: 20),
                onPressed: () => onKidsChanged((kids - 1).clamp(0, 10)),
              ),
              Text(
                '$kids',
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall!
                    .copyWith(fontSize: 20),
              ),
              IconButton(
                icon: const Icon(Icons.add, size: 20),
                onPressed: () => onKidsChanged((kids + 1).clamp(0, 10)),
              ),
            ],
          ],
        ),
        const Divider(color: Colors.grey, thickness: 1),
      ],
    );
  }
}
