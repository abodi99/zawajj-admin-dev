import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/constants/enum.dart';

import 'admin_controller.dart';

// Your filter options class
class AdminFilterOptions {
  final String searchField;
  final RangeValues ageRange;
  final Religion? religion;
  final Origin? nationality;
  final Gender? gender;

  const AdminFilterOptions(
      {this.searchField = '',
      required this.ageRange,
      this.religion,
      this.nationality,
      this.gender});
}

// Your FilterController
class AdminFilterController extends GetxController {
  final _searchField = ''.obs;
  final _ageRange = const RangeValues(18, 60).obs;
  final _selectedReligion = Rx<Religion?>(null);
  final selectedCountry = Rx<Origin?>(null);

  final _selectedGender = Rx<Gender?>(null);

  String get searchField => _searchField.value;

  RangeValues get ageRange => _ageRange.value;

  Religion? get selectedReligion => _selectedReligion.value;

  Gender? get selectedGender => _selectedGender.value;

  void updateSearchField(String value) {
    _searchField.value = value;
    applyFilters();
  }

  void updateAgeRange(RangeValues value) {
    _ageRange.value = value;
  }

  void updateSelectedReligion(Religion? value) {
    _selectedReligion.value = value;
  }

  void updateSelectedGender(Gender? value) {
    _selectedGender.value = value;
  }

  void clearFilters() {
    _searchField.value = '';
    _ageRange.value = const RangeValues(18, 60);
    _selectedReligion.value = null;
    _selectedGender.value = null;
    selectedCountry.value = null;
  }

  AdminFilterOptions get filterOptions => AdminFilterOptions(
      searchField: searchField,
      ageRange: ageRange,
      religion: selectedReligion,
      nationality: selectedCountry.value,
      gender: selectedGender);

  void applyFilters() {
    Get.find<AdminController>().applyFilters(filterOptions);
  }
}
