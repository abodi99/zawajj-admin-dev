import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:zawajj/src/common_widgets/children_widget.dart';
import 'package:zawajj/src/common_widgets/custom_country_picker.dart';
import 'package:zawajj/src/common_widgets/form/choice_groupwidget.dart';
import 'package:zawajj/src/common_widgets/form/dropdown_card.dart';
import 'package:zawajj/src/common_widgets/form/input_title_Widget.dart';
import 'package:zawajj/src/constants/colors.dart';
import 'package:zawajj/src/constants/enum.dart';
import 'package:zawajj/src/features/admin_feature/controller/create_user_controller.dart';
import 'package:zawajj/src/utils/helper/helper_controller.dart';
import 'package:zawajj/src/utils/theme/widget_themes/input_field_decoration.dart';

class AdminAddUserScreen extends GetView<AdminAddUserController> {
  const AdminAddUserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AdminAddUserController());

    return Scaffold(
      appBar: AppBar(
        title: Text('createUser'.tr),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: FormBuilder(
            key: GlobalKey<FormBuilderState>(),
            child: Column(
              children: [
                if (controller.isLoading.value)
                  const Center(child: CircularProgressIndicator())
                else ...[
                  InputTitle(
                    inputTitleName: 'yourPhoneNumber'.tr,
                  ),
                  const SizedBox(height: 5),
                  TextFormField(
                    initialValue: controller.phone.value,
                    onChanged: (value) {
                      if (value.startsWith('0')) {
                        value = value.substring(1);
                      }
                      controller.phone.value = '07$value';
                    },
                    onSaved: (value) {
                      if (value!.startsWith('0')) {
                        value = value.substring(1);
                      }
                      controller.phone.value = '+46$value';
                    },
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    decoration:
                        fieldDecoration(const Icon(Icons.phone)).copyWith(
                      hintText: 'phonePlaceholder'.tr,
                    ),
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (!RegExp(r'^07\d{8}$').hasMatch(value!)) {
                        return 'Invalid phone number. It should be 07xxxxxxxx';
                      }
                      return null;
                    },
                  ),
                  const Divider(color: Colors.transparent),
                  InputTitle(
                    inputTitleName: 'fullName'.tr,
                  ),
                  const SizedBox(height: 5),
                  TextFormField(
                    initialValue: controller.name.value,
                    onChanged: (value) => controller.name.value = value,
                    onSaved: (value) => controller.name.value = value!,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    decoration: fieldDecoration(const Icon(Icons.person)),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Full name is required';
                      }
                      if (!RegExp(r'^[a-zA-Z\s]{5,30}$').hasMatch(value)) {
                        return 'Full name must be between 5 and 30 letters and contain only letters and spaces';
                      }
                      if (value.trim().split(' ').length < 2) {
                        return 'Full name must contain at least two words';
                      }
                      return null;
                    },
                  ),
                  const Divider(color: Colors.transparent),
                  InputTitle(
                    inputTitleName: 'email'.tr,
                  ),
                  const SizedBox(height: 5),
                  TextFormField(
                    initialValue: controller.email.value,
                    onChanged: (value) => controller.email.value = value,
                    onSaved: (value) => controller.email.value = value!,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    decoration: fieldDecoration(const Icon(Icons.email)),
                    validator: Helper.validateEmail,
                  ),
                  const Divider(color: Colors.transparent),
                  InputTitle(
                    inputTitleName: 'password'.tr,
                  ),
                  const SizedBox(height: 5),
                  Obx(() => FormBuilderTextField(
                        name: 'password',
                        onChanged: (value) =>
                            controller.password.value = value!,
                        initialValue: controller.password.value,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        decoration: fieldDecoration(const Icon(Icons.password))
                            .copyWith(
                          prefixIcon: const Icon(Icons.fingerprint),
                          suffixIcon: IconButton(
                            icon: controller.showPassword.value
                                ? const Icon(LineAwesomeIcons.eye)
                                : const Icon(LineAwesomeIcons.eye_slash),
                            onPressed: () => controller.showPassword.value =
                                !controller.showPassword.value,
                          ),
                        ),
                        obscureText:
                            controller.showPassword.value ? false : true,
                        validator: Helper.validatePassword,
                      )),
                  const SizedBox(height: 20),
                  InputTitle(inputTitleName: "age".tr),
                  Obx(() => Text(
                        "${controller.age.value} ${"years".tr}",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      )),
                  const SizedBox(height: 20),
                  InputTitle(inputTitleName: "personalNumber".tr),
                  const SizedBox(height: 5),
                  FormBuilderDateTimePicker(
                    name: 'personalNumber',
                    initialValue:
                        DateTime.now().subtract(const Duration(days: 365 * 18)),
                    inputType: InputType.date,
                    format: DateFormat('yyyy-MM-dd'),
                    decoration:
                        fieldDecoration(const Icon(Icons.calendar_today))
                            .copyWith(
                      hintText: 'Select Date',
                    ),
                    firstDate:
                        DateTime.now().subtract(const Duration(days: 365 * 70)),
                    // Assuming max age is 70
                    lastDate:
                        DateTime.now().subtract(const Duration(days: 365 * 18)),
                    // Minimum age is 18
                    onChanged: (value) {
                      if (value != null) {
                        controller.personalNumber.value =
                            '${DateFormat('yyyyMMdd').format(value)}0000';
                        final age = DateTime.now().year - value.year;
                        controller.age.value = age;
                      }
                    },
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(),
                    ]),
                  ),
                  const SizedBox(height: 20),
                  InputTitle(inputTitleName: "maritalStatus".tr),
                  const SizedBox(height: 5),
                  Obx(() => Wrap(
                        spacing: 10,
                        children: List.generate(
                          MaritalStatus.values.length,
                          (index) {
                            final maritalStatus =
                                MaritalStatus.values.elementAt(index);
                            return ChoiceChip(
                              label: Text(maritalStatus.translated(
                                  controller.gender.value ?? Gender.male)),
                              selected: controller.maritalStatus.value ==
                                  maritalStatus,
                              selectedColor: tPrimaryColor,
                              elevation: 8,
                              backgroundColor:
                                  Colors.grey.withValues(alpha: 0.5),
                              pressElevation: 0,
                              onSelected: (value) {
                                if (value) {
                                  controller.maritalStatus.value =
                                      maritalStatus;
                                }
                              },
                            );
                          },
                        ),
                      )),
                  const SizedBox(height: 20),
                  Obx(() => Visibility(
                        visible: controller.maritalStatus.value !=
                            MaritalStatus.Single,
                        child: ChildrenWidget(
                          kids: controller.kids.value,
                          onKidsChanged: (newKids) {
                            controller.kids.value = newKids;
                          },
                        ),
                      )),
                  const SizedBox(height: 20),
                  InputTitle(inputTitleName: "originCountry".tr),
                  Obx(
                    () => CustomCountryPicker(
                      selectedCountry: controller.origin.value == Origin.Vanuatu
                          ? controller.origin.value
                          : Origin.values.firstWhere(
                              (element) => element == controller.origin.value,
                            ),
                      onCountrySelected: (country) {
                        controller.origin.value = Origin.values.firstWhere(
                            (e) => e.name == country,
                            orElse: () => Origin
                                .Sweden // Provide a default value if no match is found
                            );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  InputTitle(inputTitleName: "motherLanguage".tr),
                  DropDownCard(
                    icon: Icons.school,
                    text: 'motherLanguage'.tr,
                    enumValues: controller.languageList,
                    translatedValues: Language.values
                        .map((language) => language.name)
                        .toList(),
                    valueProperty: controller.motherTongue,
                  ),
                  const SizedBox(height: 20),
                  InputTitle(inputTitleName: "county".tr),
                  DropDownCard(
                    icon: Icons.map,
                    text: 'county'.tr,
                    enumValues: SwedishCounties.values,
                    translatedValues: SwedishCounties.values
                        .map((language) => language.translated)
                        .toList(),
                    valueProperty: controller.county,
                  ),
                  const SizedBox(height: 20),
                  InputTitle(inputTitleName: 'education'.tr),
                  DropDownCard(
                    icon: Icons.school,
                    text: 'education'.tr,
                    translatedValues: Education.values
                        .map((language) => language.translated)
                        .toList(),
                    enumValues: Education.values,
                    valueProperty: controller.education,
                  ),
                  const SizedBox(height: 20),
                  InputTitle(inputTitleName: "job".tr),
                  const SizedBox(height: 5),
                  Obx(
                    () => TextFormField(
                      initialValue: controller.job.value,
                      onChanged: (value) => controller.job.value = value,
                      onSaved: (value) => controller.job.value = value!,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.work, color: tPrimaryColor),
                        border: OutlineInputBorder(),
                        counterStyle: TextStyle(fontSize: 12),
                      ),
                      validator: Helper.validateJob,
                      maxLength: 30,
                    ),
                  ),
                  const SizedBox(height: 20),
                  InputTitle(inputTitleName: "height".tr),
                  Obx(() => Text(controller.height.value.round().toString())),
                  Obx(() => Slider(
                        value: controller.height.value,
                        min: 130.0,
                        max: 220.0,
                        divisions: 90,
                        activeColor: tPrimaryColor,
                        label: controller.height.value.round().toString(),
                        onChanged: (value) {
                          controller.height.value = value;
                        },
                      )),
                  const SizedBox(height: 30),
                  InputTitle(inputTitleName: "gender".tr),
                  Obx(() => Wrap(
                        spacing: 50,
                        children:
                            List.generate(Religion.values.length, (index) {
                          final value = Gender.values[index];
                          final translatedValue =
                              ['male'.tr, 'female'.tr][index];

                          return ChoiceChip(
                            label: Text(translatedValue),
                            selected: controller.gender.value == value,
                            selectedColor: tPrimaryColor,
                            backgroundColor: Colors.grey.withValues(alpha: 0.5),
                            elevation: 8,
                            onSelected: (selected) {
                              if (selected) {
                                controller.gender.value = value;
                              }
                            },
                          );
                        }),
                      )),
                  const SizedBox(height: 20),
                  Obx(
                    () => Visibility(
                      visible: controller.gender.value == Gender.female,
                      child: Column(
                        children: [
                          InputTitle(inputTitleName: 'hijab'.tr),
                          ChoiceChipCardNull(
                              valueProperty: controller.hijab,
                              text: 'hijab'.tr),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  InputTitle(inputTitleName: "muslim".tr),
                  Obx(() => Wrap(
                        spacing: 50,
                        children:
                            List.generate(Religion.values.length, (index) {
                          final value = Religion.values[index];
                          final translatedValue =
                              ['Sunni'.tr, 'Shia'.tr][index];

                          return ChoiceChip(
                            label: Text(translatedValue),
                            selected: controller.muslim.value == value,
                            selectedColor: tPrimaryColor,
                            backgroundColor: Colors.grey.withValues(alpha: 0.5),
                            elevation: 8,
                            onSelected: (selected) {
                              if (selected) {
                                controller.muslim.value = value;
                              }
                            },
                          );
                        }),
                      )),
                  const SizedBox(height: 20),
                  InputTitle(inputTitleName: 'prayer'.tr),
                  ChoiceChipCard(
                      valueProperty: controller.prayer, text: 'prayer'.tr),
                  const SizedBox(height: 20),
                  InputTitle(inputTitleName: 'fasting'.tr),
                  ChoiceChipCard(
                      valueProperty: controller.fasting, text: 'fasting'.tr),
                  const SizedBox(height: 20),
                  InputTitle(inputTitleName: 'alcohol'.tr),
                  ChoiceChipCard(
                      valueProperty: controller.alcohol, text: 'alcohol'.tr),
                  const SizedBox(height: 20),
                  InputTitle(inputTitleName: 'smoking'.tr),
                  ChoiceChipCard(
                      valueProperty: controller.smoking, text: 'smoking'.tr),
                  const Divider(color: Colors.transparent),
                  InputTitle(inputTitleName: 'describeYourself'.tr),
                  const SizedBox(height: 5),
                  FormBuilderTextField(
                    name: 'aboutMe',
                    initialValue: controller.userBio.value,
                    onChanged: (value) => controller.userBio.value = value!,
                    decoration:
                        fieldDecoration(const Icon(Icons.edit_note)).copyWith(
                      counterStyle: const TextStyle(fontSize: 12),
                    ),
                    maxLines: 3,
                    maxLength: 500,
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.maxLength(500),
                    ]),
                  ),
                  const Divider(color: Colors.transparent),
                  InputTitle(inputTitleName: 'describeSearch'.tr),
                  const SizedBox(height: 5),
                  FormBuilderTextField(
                    name: 'searchingFor',
                    onChanged: (value) =>
                        controller.aboutPartner.value = value!,
                    initialValue: controller.aboutPartner.value,
                    decoration:
                        fieldDecoration(const Icon(Icons.edit_note)).copyWith(
                      counterStyle: const TextStyle(fontSize: 12),
                    ),
                    maxLines: 3,
                    maxLength: 500,
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.maxLength(500),
                    ]),
                  ),
                  const Divider(
                    color: Colors.transparent,
                    height: 20,
                  ),
                  Obx(() {
                    return SizedBox(
                      width: double.infinity,
                      child: controller.isLoading.value
                          ? const LinearProgressIndicator()
                          : ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: tPrimaryColor,
                                side: const BorderSide(color: tPrimaryColor),
                              ),
                              onPressed: () async {
                                await controller.createUserAndSignIn();
                              },
                              child: Text('createUser'.tr),
                            ),
                    );
                  }),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
