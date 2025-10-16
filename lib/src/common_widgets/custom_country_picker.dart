import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/constants/colors.dart';
import 'package:zawajj/src/constants/enum.dart';

class CustomCountryPicker extends StatelessWidget {
  final Origin? selectedCountry;
  final ValueChanged<String> onCountrySelected;

  const CustomCountryPicker({
    super.key,
    required this.selectedCountry,
    required this.onCountrySelected,
  });

  @override
  Widget build(BuildContext context) {
    return FilterCard(
      onTap: () => _showCountryPickerDialog(context),
      text: selectedCountry == null
          ? 'selectCountry'.tr
          : "${selectedCountry?.name}".tr,
    );
  }

  void _showCountryPickerDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('selectCountry'.tr),
          content: SingleChildScrollView(
            child: ListBody(
              children: Origin.values.map((Origin country) {
                return ListTile(
                  title: Text(country.translated),
                  onTap: () {
                    onCountrySelected(country.name);
                    Navigator.of(context).pop();
                  },
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }
}

class FilterCard extends StatelessWidget {
  const FilterCard({
    super.key,
    required this.onTap,
    required this.text,
  });

  final VoidCallback onTap;
  final String text;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shadowColor: tPrimaryColor,
        surfaceTintColor: Colors.grey.withValues(alpha: 0.5),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(CupertinoIcons.globe, color: tPrimaryColor),
              Text(text, style: const TextStyle(fontSize: 16)),
              const Icon(Icons.arrow_forward_ios, color: tPrimaryColor),
            ],
          ),
        ),
      ),
    );
  }
}
