import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:zawajj/src/constants/enum.dart';

class Like {
  final String userId;
  LikeStatus status;
  DateTime timestamp;

  Like({
    required this.userId,
    this.status = LikeStatus.disabled,
    required this.timestamp,
  });

  factory Like.fromJson(Map<String, dynamic> json) {
    LikeStatus status;
    try {
      status = LikeStatus.values
          .firstWhere((e) => e.name.toString() == json['status']);
    } catch (e) {
      status = LikeStatus.disabled; // default to disabled if invalid status
    }

    DateTime timestamp;
    if (json['timestamp'] is Timestamp) {
      timestamp = (json['timestamp'] as Timestamp).toDate();
    } else if (json['timestamp'] is String) {
      timestamp = DateTime.parse(json['timestamp']);
    } else {
      timestamp = DateTime.now(); // Fallback if timestamp is missing or invalid
    }

    return Like(
      userId: json['userId'],
      status: status,
      timestamp: timestamp,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'status': status.name.toString(),
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
