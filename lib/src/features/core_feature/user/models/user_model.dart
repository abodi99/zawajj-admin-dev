// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:logger/logger.dart';
import 'package:zawajj/src/constants/database_field_names.dart';
import 'package:zawajj/src/features/core_feature/user/models/private_userModel.dart';
import 'package:zawajj/src/features/core_feature/user/models/public_userModel.dart';
import 'package:zawajj/src/features/core_feature/user/models/userInteractions_userModel.dart';

final logger = Logger();

class UserModel {
  final String userId;
  final PublicUserData publicData;
  final PrivateUserData privateData;
  final UserInteractionData interactionData;

  UserModel({
    required this.userId,
    required this.publicData,
    required this.privateData,
    required this.interactionData,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      AppDbFields.id: userId,
      AppDbFields.publicData: {
        AppDbFields.data: publicData.toMap(),
      },
      AppDbFields.privateData: {
        AppDbFields.data: privateData.toMap(),
      },
      AppDbFields.interactionData: {
        AppDbFields.data: interactionData.toMap(),
      },
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    final logger = Logger();
    logger.i('Received map: $map');

    try {
      final publicDataDoc = map[AppDbFields.publicData];
      final privateDataDoc = map[AppDbFields.privateData];
      final interactionDataDoc = map[AppDbFields.interactionData];

      if (publicDataDoc == null) {
        logger.e('Failed to fetch publicDataDoc');
      }
      if (privateDataDoc == null) {
        logger.e('Failed to fetch privateDataDoc');
      }
      if (interactionDataDoc == null) {
        logger.e('Failed to fetch interactionDataDoc');
      }

      if (publicDataDoc == null ||
          privateDataDoc == null ||
          interactionDataDoc == null) {
        throw Exception('Missing required user data');
      }

      final publicData =
          PublicUserData.fromMap(publicDataDoc as Map<String, dynamic>);
      final privateData =
          PrivateUserData.fromMap(privateDataDoc as Map<String, dynamic>);
      final interactionData = UserInteractionData.fromMap(
          interactionDataDoc as Map<String, dynamic>);

      final userModel = UserModel(
        userId: map['userId'] as String,
        publicData: publicData,
        privateData: privateData,
        interactionData: interactionData,
      );

      logger.i('UserModel created: $userModel');
      return userModel;
    } catch (e) {
      logger.e('Error in UserModel.fromMap: $e');
      rethrow;
    }
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'UserModel(userId: $userId, publicData: $publicData, privateData: $privateData, interactionData: $interactionData)';



  static Future<UserModel?> fromFirestoreAsync(String userId) async {
    final db = FirebaseFirestore.instance;
    final userRef = db.collection(AppDbFields.users).doc(userId);

    try {
      // Fetch public data
      final publicDoc = await userRef
          .collection(AppDbFields.publicData)
          .doc(AppDbFields.data)
          .withConverter(
              fromFirestore: (snapshot, _) =>
                  PublicUserData.fromMap(snapshot.data()!),
              toFirestore: (PublicUserData publicUserData, _) =>
                  publicUserData.toMap())
          .get();

      // Fetch private data
      final privateDoc = await userRef
          .collection(AppDbFields.privateData)
          .doc(AppDbFields.data)
          .withConverter(
              fromFirestore: (snapshot, _) =>
                  PrivateUserData.fromMap(snapshot.data()!),
              toFirestore: (PrivateUserData privateUserData, _) =>
                  privateUserData.toMap())
          .get();

      // Fetch interaction data
      final interactionDoc = await userRef
          .collection(AppDbFields.interactionData)
          .doc(AppDbFields.data)
          .withConverter(
              fromFirestore: (snapshot, _) =>
                  UserInteractionData.fromMap(snapshot.data()!),
              toFirestore: (UserInteractionData userInteractionData, _) =>
                  userInteractionData.toMap())
          .get();

      // Check if all documents exist
      if (!publicDoc.exists || !privateDoc.exists || !interactionDoc.exists) {
        logger.w('One or more user documents do not exist for user $userId');
        return null;
      }

      // Create and return UserModel
      return UserModel(
        userId: userId,
        publicData: publicDoc.data()!,
        privateData: privateDoc.data()!,
        interactionData: interactionDoc.data()!,
      );
    } catch (e) {
      logger.e('Error fetching user data: $e');
      return null;
    }
  }

  // Method to extract only privateData
  static PrivateUserData extractPrivateData(Map<String, dynamic> map) {
    final logger = Logger();
    logger.i('Received map for private data extraction: $map');

    try {
      final privateDataDoc = map[AppDbFields.privateData];

      if (privateDataDoc == null) {
        logger.e('Failed to fetch privateDataDoc');
        throw Exception('Missing private data');
      }

      final privateData =
          PrivateUserData.fromMap(privateDataDoc as Map<String, dynamic>);

      logger.i('PrivateUserData created: $privateData');
      return privateData;
    } catch (e) {
      logger.e('Error in extractPrivateData: $e');
      rethrow;
    }
  }
}
