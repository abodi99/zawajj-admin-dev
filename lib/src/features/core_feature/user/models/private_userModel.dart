// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:zawajj/src/constants/database_field_names.dart';
import 'package:zawajj/src/constants/enum.dart';

class PrivateUserData {
  final String fullName;
  final String email;
  final String phoneNo;
  final String personalNumber;

  //enum
  final UserStatus userStatus;
  final bool userBankIdVerified;
  final bool userPhoneVerified;
  final DateTime userRegDate;
  final DateTime userLastLogin;
  final String deviceToken;
  final String ipAddress;

  PrivateUserData({
    required this.fullName,
    required this.email,
    required this.phoneNo,
    required this.personalNumber,
    required this.userStatus,
    required this.userBankIdVerified,
    required this.userPhoneVerified,
    required this.userRegDate,
    required this.userLastLogin,
    required this.deviceToken,
    required this.ipAddress,
  }) {
    if (fullName.isEmpty) throw ArgumentError('Full name cannot be empty');
    if (email.isEmpty) throw ArgumentError('Email cannot be empty');
    if (phoneNo.isEmpty) throw ArgumentError('Phone number cannot be empty');
    if (personalNumber.isEmpty) {
      throw ArgumentError('Personal number cannot be empty');
    }
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      AppDbFields.fullName: fullName,
      AppDbFields.email: email,
      AppDbFields.phoneNo: phoneNo,
      AppDbFields.personalNumber: personalNumber,
      AppDbFields.userStatus: userStatus.index,
      AppDbFields.userBankIdVerified: userBankIdVerified,
      AppDbFields.userPhoneVerified: userPhoneVerified,
      AppDbFields.userRegDate: userRegDate.millisecondsSinceEpoch,
      AppDbFields.userLastLogin: userLastLogin.millisecondsSinceEpoch,
      AppDbFields.deviceToken: deviceToken,
      AppDbFields.ipAddress: ipAddress,
    };
  }

  factory PrivateUserData.fromMap(Map<String, dynamic> map) {
    return PrivateUserData(
      fullName: map[AppDbFields.fullName] as String,
      email: map[AppDbFields.email] as String,
      phoneNo: map[AppDbFields.phoneNo] as String,
      personalNumber: map[AppDbFields.personalNumber] as String,
      userStatus: UserStatus.values[map[AppDbFields.userStatus] as int],
      userBankIdVerified: map[AppDbFields.userBankIdVerified] as bool,
      userPhoneVerified: map[AppDbFields.userPhoneVerified] as bool,
      userRegDate: DateTime.fromMillisecondsSinceEpoch(
          map[AppDbFields.userRegDate] as int),
      userLastLogin: DateTime.fromMillisecondsSinceEpoch(
          map[AppDbFields.userLastLogin] as int),
      deviceToken: map[AppDbFields.deviceToken] as String,
      ipAddress: map[AppDbFields.ipAddress] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory PrivateUserData.fromJson(String source) =>
      PrivateUserData.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'PrivateUserData(fullName: $fullName, email: $email, phoneNo: $phoneNo, personalNumber: $personalNumber, userStatus: $userStatus, userBankIdVerified: $userBankIdVerified, userPhoneVerified: $userPhoneVerified, userRegDate: $userRegDate, userLastLogin: $userLastLogin, deviceToken: $deviceToken, ipAddress: $ipAddress)';
  }
}
