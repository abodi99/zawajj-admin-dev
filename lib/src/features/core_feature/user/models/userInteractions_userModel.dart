// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:zawajj/src/constants/classes.dart';
import 'package:zawajj/src/constants/database_field_names.dart';

class UserInteractionData {
  //enum
  //final MatchStatus matchStatus;
  //enum
  final List<Like> sentLikes;
  final List<String> receivedLikes;
  final List<String> pastMatches;
  final String currentMatchId;

  UserInteractionData({
    //  required this.matchStatus,
    required this.sentLikes,
    required this.receivedLikes,
    required this.pastMatches,
    required this.currentMatchId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      //  AppDbFields.matchStatus: matchStatus.index,
      AppDbFields.sentLikes: sentLikes.map((x) => x.toJson()).toList(),
      AppDbFields.receivedLikes: receivedLikes,
      AppDbFields.pastMatches: pastMatches,
      AppDbFields.currentMatchId: currentMatchId,
    };
  }

  factory UserInteractionData.fromMap(Map<String, dynamic> map) {
    return UserInteractionData(
      //  matchStatus: MatchStatus.values[map[AppDbFields.matchStatus] as int],
      sentLikes: List<Like>.from((map[AppDbFields.sentLikes] as List<dynamic>)
          .map<Like>((x) => Like.fromJson(x as Map<String, dynamic>))),
      receivedLikes:
          List<String>.from(map[AppDbFields.receivedLikes] as List<dynamic>),
      pastMatches:
          List<String>.from(map[AppDbFields.pastMatches] as List<dynamic>),
      currentMatchId: map[AppDbFields.currentMatchId] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserInteractionData.fromJson(String source) =>
      UserInteractionData.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UserInteractionData( sentLikes: $sentLikes, receivedLikes: $receivedLikes, pastMatches: $pastMatches, currentMatchId: $currentMatchId)';
  }
}
