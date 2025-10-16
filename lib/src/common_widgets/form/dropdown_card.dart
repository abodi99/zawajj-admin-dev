import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/constants/colors.dart';

class DropDownCard<T> extends StatelessWidget {
  const DropDownCard({
    super.key,
    required this.icon,
    required this.text,
    required this.enumValues, // List of enum values
    required this.translatedValues, // List of translated values
    required this.valueProperty,
  });

  final IconData icon;
  final String text;
  final List<T> enumValues; // List of enum values
  final List<String> translatedValues; // List of translated values
  final Rx<T> valueProperty; // The Rx property holding the selected value

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => GestureDetector(
        onTap: () {
          showDialog<void>(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: Text(text),
                content: Obx(
                  () => SingleChildScrollView(
                    child: Wrap(
                      spacing: 10,
                      children: List.generate(enumValues.length, (index) {
                        final value = enumValues[index];
                        final translatedValue = translatedValues[index];
                        return ChoiceChip(
                          label: Text(translatedValue),
                          selected: valueProperty.value == value,
                          selectedColor: tPrimaryColor,
                          backgroundColor: Colors.grey.withValues(alpha: 0.5),
                          elevation: 8,
                          onSelected: (selected) {
                            if (selected) {
                              valueProperty.value = value;
                              Navigator.of(context).pop();
                            }
                          },
                        );
                      }),
                    ),
                  ),
                ),
              );
            },
          );
        },
        child: Card(
          shadowColor: tPrimaryColor,
          surfaceTintColor: Colors.grey.withValues(alpha: 0.5),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  icon,
                  color: tPrimaryColor,
                ),
                Text(
                  valueProperty.value == null
                      ? text
                      : translatedValues[
                          enumValues.indexOf(valueProperty.value)],
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, color: tPrimaryColor),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
