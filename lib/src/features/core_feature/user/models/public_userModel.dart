// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:convert';

import 'package:zawajj/src/constants/database_field_names.dart';
import 'package:zawajj/src/constants/enum.dart';

class PublicUserData {
  final String id; // Add documentId field
  final int age;
  final double height;
  final int kids;

  //enum
  final Gender gender;

  //enum
  final MaritalStatus maritalStatus;
  final Origin nationality;
  final bool prayer;
  final bool fasting;
  final bool alcohol;
  final bool smoking;
  final bool? hijab;

  //enum
  final Education education;
  final String userJobTitle;
  final String? userBio;
  final String? aboutPartner;

  //enum
  final Language motherTongue;

  //enum
  final SwedishCounties county;

  //enum
  final Religion religion;

  PublicUserData({
    required this.id, // Add documentId to constructor
    required this.age,
    required this.height,
    required this.kids,
    required this.gender,
    required this.maritalStatus,
    required this.nationality,
    required this.prayer,
    required this.fasting,
    required this.alcohol,
    required this.smoking,
    this.hijab,
    required this.education,
    required this.userJobTitle,
    this.userBio,
    this.aboutPartner,
    required this.motherTongue,
    required this.county,
    required this.religion,
  }) {
    // Input validation
    if (age < 18 || age > 100) throw ArgumentError('Invalid age');
    if (height <= 0 || height > 300) throw ArgumentError('Invalid height');
    if (kids < 0) throw ArgumentError('Invalid number of kids');
    if (userJobTitle.isEmpty) throw ArgumentError('Job title cannot be empty');
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id, // Add documentId to map
      AppDbFields.age: age,
      AppDbFields.height: height,
      AppDbFields.kids: kids,
      AppDbFields.gender: gender.index,
      AppDbFields.maritalStatus: maritalStatus.index,
      AppDbFields.nationality: nationality.index,
      AppDbFields.prayer: prayer,
      AppDbFields.fasting: fasting,
      AppDbFields.alcohol: alcohol,
      AppDbFields.smoking: smoking,
      AppDbFields.hijab: hijab,
      AppDbFields.education: education.index,
      AppDbFields.userJobTitle: userJobTitle,
      AppDbFields.userBio: userBio,
      AppDbFields.aboutPartner: aboutPartner,
      AppDbFields.motherTongue: motherTongue.index,
      AppDbFields.county: county.index,
      AppDbFields.religion: religion.index,
    };
  }

  PublicUserData.empty()
      : id = '',
        age = 0,
        height = 0.0,
        kids = 0,
        gender = Gender.male,
        maritalStatus = MaritalStatus.Single,
        nationality = Origin.Sweden,
        prayer = false,
        fasting = false,
        alcohol = false,
        smoking = false,
        hijab = null,
        education = Education.Bachelor,
        userJobTitle = '',
        userBio = null,
        aboutPartner = null,
        motherTongue = Language.english,
        county = SwedishCounties.Kalmar,
        religion = Religion.Shia;

  factory PublicUserData.fromMap(Map<String, dynamic> map) {
    return PublicUserData(
      id: map['id'] as String,
      // Add documentId from map
      age: map[AppDbFields.age] as int,
      height: (map[AppDbFields.height] as num).toDouble(),
      kids: map[AppDbFields.kids] as int,
      gender: Gender.values[map[AppDbFields.gender] as int],
      maritalStatus:
          MaritalStatus.values[map[AppDbFields.maritalStatus] as int],
      nationality: Origin.values[map[AppDbFields.nationality] as int],
      prayer: map[AppDbFields.prayer] as bool,
      fasting: map[AppDbFields.fasting] as bool,
      alcohol: map[AppDbFields.alcohol] as bool,
      smoking: map[AppDbFields.smoking] as bool,
      hijab: map[AppDbFields.hijab] != null
          ? map[AppDbFields.hijab] as bool
          : null,
      education: Education.values[map[AppDbFields.education] as int],
      userJobTitle: map[AppDbFields.userJobTitle] as String,
      userBio: map[AppDbFields.userBio] != null
          ? map[AppDbFields.userBio] as String
          : null,
      aboutPartner: map[AppDbFields.aboutPartner] != null
          ? map[AppDbFields.aboutPartner] as String
          : null,
      motherTongue: Language.values[map[AppDbFields.motherTongue] as int],
      county: SwedishCounties.values[map[AppDbFields.county] as int],
      religion: Religion.values[map[AppDbFields.religion] as int],
    );
  }

  String toJson() => json.encode(toMap());

  factory PublicUserData.fromJson(String source) =>
      PublicUserData.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'PublicUserData(documentId: $id, age: $age, height: $height, kids: $kids, gender: $gender, maritalStatus: $maritalStatus, nationality: $nationality, prayer: $prayer, fasting: $fasting, alcohol: $alcohol, smoking: $smoking, hijab: $hijab, education: $education, userJobTitle: $userJobTitle, userBio: $userBio, aboutPartner: $aboutPartner, motherTongue: $motherTongue, county: $county, religion: $religion)';
  }
}
