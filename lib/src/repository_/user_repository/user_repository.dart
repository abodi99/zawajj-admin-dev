import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/constants/database_field_names.dart';
import 'package:zawajj/src/features/admin_feature/model/match_Model.dart';
import 'package:zawajj/src/features/core_feature/user/models/private_userModel.dart';
import 'package:zawajj/src/features/core_feature/user/models/public_userModel.dart';
import 'package:zawajj/src/features/core_feature/user/models/userInteractions_userModel.dart';
import 'package:zawajj/src/features/core_feature/user/models/user_model.dart';
import 'package:zawajj/src/repository_/authentication_repository/authentication_repository.dart';
import 'package:zawajj/src/repository_/authentication_repository/exceptions/t_exceptions.dart';

class UserRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  static UserRepository get to => Get.find();

  DocumentReference<UserModel> get loggedInUserDocument =>
      usersCollection.doc(loggedInUserDocumentID).withConverter(
            fromFirestore: (snapshot, options) =>
                UserModel.fromMap(snapshot.data()!),
            toFirestore: (UserModel model, _) => model.toMap(),
          );

  CollectionReference<UserModel> get usersCollection {
    return _db.collection('Users').withConverter<UserModel>(
      fromFirestore: (snapshot, options) {
        return UserModel.fromMap(snapshot.data()!);
      },
      toFirestore: (UserModel model, _) {
        return model.toMap();
      },
    );
  }

  DocumentReference<UserInteractionData> get loggedInUserInteractionDocument =>
      usersCollection
          .doc(loggedInUserDocumentID)
          .collection(AppDbFields.interactionData)
          .doc(AppDbFields.data)
          .withConverter<UserInteractionData>(
            fromFirestore: (snapshot, options) =>
                UserInteractionData.fromMap(snapshot.data()!),
            toFirestore: (UserInteractionData model, _) => model.toMap(),
          );

  DocumentReference<PublicUserData> get loggedInUserPublicDataDocument =>
      usersCollection
          .doc(loggedInUserDocumentID)
          .collection(AppDbFields.publicData)
          .doc(AppDbFields.data)
          .withConverter<PublicUserData>(
            fromFirestore: (snapshot, options) =>
                PublicUserData.fromMap(snapshot.data()!),
            toFirestore: (PublicUserData model, _) => model.toMap(),
          );

  DocumentReference<UserModel> getUserDocument(String id) =>
      usersCollection.doc(id).withConverter(
            fromFirestore: (snapshot, options) =>
                UserModel.fromMap(snapshot.data()!),
            toFirestore: (UserModel model, _) => model.toMap(),
          );

  Future<PublicUserData?> getPublicUserData(String id) async {
    try {
      final userDoc = await usersCollection
          .doc(id.trim())
          .collection(AppDbFields.publicData)
          .doc(AppDbFields.data)
          .get();

      if (userDoc.exists) {
        final data = userDoc.data();
        return PublicUserData.fromMap(data!);
      } else {
        throw TExceptions('User with ID $id does not exist');
      }
    } catch (e) {
      throw TExceptions(
          'An error occurred while fetching public user data: $e');
    }
  }

  Stream<UserInteractionData?> get loggedInUserInteractionDocumentStream =>
      loggedInUserInteractionDocument.snapshots().map((snapshot) {
        if (snapshot.exists) {
          return snapshot.data();
        } else {
          return null;
        }
      });

  String get loggedInUserDocumentID =>
      AuthenticationRepository.to.auth.currentUser!.uid;

  Future<List<UserModel>> getUserModelsByIds(List<String> ids) async {
    try {
      final userModels = await Future.wait(
        ids.map((id) async {
          final userDoc = await usersCollection.doc(id).get();
          if (userDoc.exists) {
            return userDoc.data();
          } else {
            throw TExceptions('User with ID $id does not exist');
          }
        }).toList(),
      );
      return userModels.whereType<UserModel>().toList();
    } catch (e) {
      throw TExceptions('An error occurred while retrieving user models: $e');
    }
  }

  Future<List<UserModel>> getAllUsers() async {
    try {
      final querySnapshot = await usersCollection.get();
      return querySnapshot.docs.map((doc) => doc.data()).toList();
    } catch (e) {
      throw TExceptions('An error occurred while retrieving all users: $e');
    }
  }

  Future<void> deleteUser(String id) async {
    try {
      await usersCollection.doc(id).delete();
    } on FirebaseAuthException catch (e) {
      _handleFirebaseAuthException(e);
    } on FirebaseException catch (e) {
      _handleFirebaseException(e);
    } catch (e) {
      _handleGenericException(e);
    }
  }

  // Error handling methods
  void _handleFirebaseAuthException(FirebaseAuthException e) {
    final result = TExceptions.fromCode(e.code);
    throw result;
  }

  void _handleFirebaseException(FirebaseException e) {
    throw TExceptions(e.message ?? 'An unknown error occurred.');
  }

  void _handleGenericException(dynamic e) {
    throw TExceptions(e.toString().isEmpty
        ? 'Something went wrong. Please Try Again'
        : e.toString());
  }

  Stream<MatchModel?> getMatchModelStream(String id) {
    return _db
        .collection('Matches')
        .doc(id)
        .withConverter<MatchModel>(
          fromFirestore: (snapshot, options) =>
              MatchModel.fromFirestore(snapshot),
          toFirestore: (MatchModel model, _) => model.toJson(),
        )
        .snapshots()
        .map((snapshot) {
      try {
        if (snapshot.exists) {
          return snapshot.data();
        } else {
          return null;
        }
      } catch (e) {
        throw TExceptions(
            'An error occurred while processing match model stream: $e');
      }
    });
  }

  Future<MatchModel?> getMatchModel(String id) async {
    try {
      final doc = await _db.collection('Matches').doc(id).get();
      if (doc.exists) {
        return MatchModel.fromFirestore(doc);
      } else {
        throw TExceptions('Match with ID $id does not exist');
      }
    } catch (e) {
      throw TExceptions('An error occurred while fetching match model: $e');
    }
  }

  Future<PrivateUserData?> getPrivateUserData(String id) async {
    try {
      final userDoc = await _db
          .collection(AppDbFields.users)
          .doc(id.trim())
          .collection(AppDbFields.privateData)
          .doc(AppDbFields.data)
          .get();
      if (userDoc.exists) {
        return PrivateUserData.fromMap(userDoc.data()!);
      } else {
        return null;
      }
    } catch (e) {
      rethrow;
    }
  }
}
