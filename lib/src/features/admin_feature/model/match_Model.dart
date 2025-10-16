import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:zawajj/src/constants/enum.dart';
import 'package:zawajj/src/features/admin_feature/model/time_slot_model.dart';

class MatchModel {
  final String id;
  final List<String> users;
  final DateTime matchTime;
  final MatchStatus matchStatus;
  final String notes;
  final List<TimeSlot> timeSlots;

  MatchModel({
    required this.id,
    required this.users,
    required this.matchTime,
    required this.matchStatus,
    this.notes = '',
    List<TimeSlot>? timeSlots,
  }) : timeSlots = timeSlots ?? [];

  factory MatchModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return MatchModel(
      id: doc.id,
      users: List<String>.from(data['users'] ?? []),
      matchTime: data['matchTime'] != null
          ? (data['matchTime'] as Timestamp).toDate()
          : DateTime.now(),
      matchStatus: MatchStatus.values[data['matchStatus'] as int? ?? 0],
      notes: data['notes'] ?? '',
      timeSlots: data['timeSlots'] != null
          ? List<TimeSlot>.from(
              (data['timeSlots'] as List).map((x) => TimeSlot.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'users': users,
        'matchTime': Timestamp.fromDate(matchTime),
        'matchStatus': matchStatus.index,
        'notes': notes,
        'timeSlots': timeSlots.map((slot) => slot.toJson()).toList(),
      };

  MatchModel copyWith({
    String? id,
    List<String>? users,
    DateTime? matchTime,
    MatchStatus? matchStatus,
    String? notes,
    List<TimeSlot>? timeSlots,
    DateTime? createdAt,
  }) {
    return MatchModel(
      id: id ?? this.id,
      users: users ?? this.users,
      matchTime: matchTime ?? this.matchTime,
      matchStatus: matchStatus ?? this.matchStatus,
      notes: notes ?? this.notes,
      timeSlots: timeSlots ?? this.timeSlots,
    );
  }
}
