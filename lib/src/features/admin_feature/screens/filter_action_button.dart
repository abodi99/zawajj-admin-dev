import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:zawajj/src/common_widgets/custom_country_picker.dart';
import 'package:zawajj/src/common_widgets/form/choice_groupwidget.dart';
import 'package:zawajj/src/common_widgets/form/input_title_Widget.dart';
import 'package:zawajj/src/constants/colors.dart';
import 'package:zawajj/src/constants/enum.dart';
import 'package:zawajj/src/features/admin_feature/controller/admin_filter_controller.dart';

class AdminFilterFloatingActionButton extends StatelessWidget {
  const AdminFilterFloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AdminFilterController());

    final filterController = Get.find<AdminFilterController>();
    return FloatingActionButton(
      onPressed: () {
        showMaterialModalBottomSheet(
          context: context,
          elevation: 10,
          builder: (context) => SizedBox(
            height: Get.height * 0.7,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      TextButton(
                        onPressed: () {
                          filterController.clearFilters();
                          filterController.applyFilters();

                          Navigator.of(context).pop();
                        },
                        child: Text('reset'.tr,
                            style: const TextStyle(color: Colors.red)),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () {
                          filterController.applyFilters();
                          Navigator.pop(context);
                        },
                        child: Text('apply'.tr,
                            style: const TextStyle(color: Colors.green)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  InputTitle(inputTitleName: "name".tr),
                  TextField(
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      labelText: 'searchByName'.tr,
                    ),
                    onChanged: (value) {
                      filterController.updateSearchField(value);
                    },
                  ),
                  const SizedBox(height: 10),
                  InputTitle(inputTitleName: "age".tr),
                  Obx(() => SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          valueIndicatorColor:
                              tPrimaryColor, // Set the background color of the label
                        ),
                        child: RangeSlider(
                          min: 18,
                          max: 60,
                          values: filterController.ageRange,
                          divisions: 42,
                          labels: RangeLabels(
                            filterController.ageRange.start.round().toString(),
                            filterController.ageRange.end.round().toString(),
                          ),
                          activeColor: tPrimaryColor,
                          onChanged: (RangeValues values) {
                            filterController.updateAgeRange(values);
                          },
                        ),
                      )),
                  const SizedBox(height: 20),
                  InputTitle(inputTitleName: "muslim".tr),
                  ChoiceChipCard2<Religion>(
                    enumValues: Religion.values,
                    valueProperty: filterController.selectedReligion.obs,
                    translatedValues: [
                      Religion.Sunni.translated,
                      Religion.Shia.translated
                    ],
                    onChanged: filterController.updateSelectedReligion,
                  ),
                  const SizedBox(height: 20),
                  InputTitle(inputTitleName: "gender".tr),
                  ChoiceChipCard2<Gender>(
                    enumValues: Gender.values,
                    valueProperty: filterController.selectedGender.obs,
                    translatedValues: [
                      Gender.male.translated,
                      Gender.female.translated
                    ],
                    onChanged: filterController.updateSelectedGender,
                  ),
                  InputTitle(inputTitleName: "originCountry".tr),
                  Obx(
                    () => CustomCountryPicker(
                      selectedCountry: filterController.selectedCountry.value,
                      onCountrySelected: (country) {
                        filterController.selectedCountry.value =
                            Origin.values.firstWhere((e) => e.name == country);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      child: const Icon(Icons.filter_alt),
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
              Text(text.tr, style: const TextStyle(fontSize: 16)),
              const Icon(Icons.arrow_forward_ios, color: tPrimaryColor),
            ],
          ),
        ),
      ),
    );
  }
}
