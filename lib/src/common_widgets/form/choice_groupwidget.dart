import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/constants/colors.dart';

class ChoiceChipCard<T> extends StatelessWidget {
  const ChoiceChipCard({
    super.key,
    required this.valueProperty,
    required this.text,
  });

  final String text;
  final Rx<bool> valueProperty; // The Rx property holding the selected value

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Wrap(
        spacing: 10,
        children: [
          ChoiceChip(
            label: Text('yes'.tr),
            selected: valueProperty.value == true,
            onSelected: (selected) {
              if (selected) {
                valueProperty.value = true;
              }
            },
            selectedColor: tPrimaryColor,
            backgroundColor: Colors.grey.withValues(alpha: 0.5),
            elevation: 8,
          ),
          const SizedBox(
            width: 50,
          ),
          ChoiceChip(
            label: Text('no'.tr),
            selected: valueProperty.value == false,
            onSelected: (selected) {
              if (selected) {
                valueProperty.value = false;
              }
            },
            selectedColor: tPrimaryColor,
            backgroundColor: Colors.grey.withValues(alpha: 0.5),
            elevation: 8,
          ),
        ],
      ),
    );
  }
}

class ChoiceChipCardNull<T> extends StatelessWidget {
  const ChoiceChipCardNull({
    super.key,
    required this.valueProperty,
    required this.text,
  });

  final String text;
  final Rxn<bool> valueProperty; // The Rx property holding the selected value

  @override
  Widget build(BuildContext context) {
    return Obx(() => Wrap(
          spacing: 10,
          children: [
            ChoiceChip(
              label: Text('yes'.tr),
              selected: valueProperty.value == true,
              onSelected: (selected) {
                if (selected) {
                  valueProperty.value = true;
                }
              },
              selectedColor: tPrimaryColor,
              backgroundColor: Colors.grey.withValues(alpha: 0.5),
              elevation: 8,
            ),
            const SizedBox(
              width: 50,
            ),
            ChoiceChip(
              label: Text('no'.tr),
              selected: valueProperty.value == false,
              onSelected: (selected) {
                if (selected) {
                  valueProperty.value = false;
                }
              },
              selectedColor: tPrimaryColor,
              backgroundColor: Colors.grey.withValues(alpha: 0.5),
              elevation: 8,
            ),
          ],
        ));
  }
}

class ChoiceChipCard2<T> extends StatelessWidget {
  const ChoiceChipCard2({
    super.key,
    required this.enumValues,
    required this.translatedValues,
    required this.valueProperty,
    required this.onChanged,
  });

  final List<T> enumValues;
  final List<String> translatedValues; // List of translated values
  final Rx<T?> valueProperty; // Reactive property for the selected value
  final void Function(T?) onChanged; // Function to handle value changes

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Wrap(
        spacing: 10,
        children: List.generate(enumValues.length, (index) {
          final value = enumValues[index];
          final translatedValue = translatedValues[index];
          return ChoiceChip(
            label: Text(translatedValue),
            selected: valueProperty.value == value,
            onSelected: (selected) {
              if (selected) {
                valueProperty.value = value;
                onChanged(value);
              }
            },
            selectedColor: tPrimaryColor,
            backgroundColor: Colors.grey.withValues(alpha: 0.5),
            elevation: 8,
          );
        }),
      ),
    );
  }
}
