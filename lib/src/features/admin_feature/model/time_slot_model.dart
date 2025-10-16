class TimeSlotResponse {
  final String userId;
  final bool response; // true for yes, false for no
  final DateTime respondedAt;

  TimeSlotResponse({
    required this.userId,
    required this.response,
    required this.respondedAt,
  });

  Map<String, dynamic> toJson() => {
        'userId': userId,
        'response': response,
        'respondedAt': respondedAt.toIso8601String(),
      };

  factory TimeSlotResponse.fromJson(Map<String, dynamic> json) =>
      TimeSlotResponse(
        userId: json['userId'],
        response: json['response'],
        respondedAt: DateTime.parse(json['respondedAt']),
      );
}

class TimeSlot {
  String id;
  DateTime date;
  String startTime;
  String endTime;
  List<TimeSlotResponse> responses;

  TimeSlot({
    required this.id,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.responses,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'date': date.toIso8601String(),
        'startTime': startTime,
        'endTime': endTime,
        'responses': responses.map((r) => r.toJson()).toList(),
      };

  factory TimeSlot.fromJson(Map<String, dynamic> json) => TimeSlot(
        id: json['id'],
        date: DateTime.parse(json['date']),
        startTime: json['startTime'],
        endTime: json['endTime'],
        responses: (json['responses'] as List)
            .map((r) => TimeSlotResponse.fromJson(r))
            .toList(),
      );

  String get formattedDate =>
      "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  String get timeRange => "$startTime - $endTime";
}
