import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:zawajj/src/constants/colors.dart';
import 'package:zawajj/src/constants/enum.dart';
import 'package:zawajj/src/constants/notification_templates.dart';
import 'package:zawajj/src/features/admin_feature/controller/admin_controller.dart';
import 'package:zawajj/src/features/admin_feature/controller/matches_controller.dart';
import 'package:zawajj/src/features/admin_feature/model/match_Model.dart';
import 'package:zawajj/src/features/admin_feature/model/time_slot_model.dart';
import 'package:zawajj/src/features/core_feature/user/models/user_model.dart';
import 'package:zawajj/src/routing/routes.dart';

class MatchScreen extends StatelessWidget {
  final String matchId;
  final AdminMatchesController matchesController = Get.find();
  final AdminController adminController = Get.find();
  final TextEditingController combinedMessageController =
      TextEditingController();
  final TextEditingController combinedSubjectController =
      TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController startTimeController = TextEditingController();
  final TextEditingController endTimeController = TextEditingController();

  MatchScreen({super.key, required this.matchId});

  @override
  Widget build(BuildContext context) {
    final matchModel = matchesController.matches
        .firstWhere((element) => element.id == matchId);
    final user1 = adminController.searchUsers(matchModel.users.first);
    final user2 = adminController.searchUsers(matchModel.users.last);

    final bool isUser1Deleted = user1 == null;
    final bool isUser2Deleted = user2 == null;

    return Scaffold(
      appBar: AppBar(
        title: Text('matchDetails'.tr),
        actions: [
          if (!isUser1Deleted &&
              !isUser2Deleted &&
              matchModel.matchStatus != MatchStatus.ended)
            IconButton(
              icon: const Icon(Icons.cancel_outlined),
              color: Colors.red,
              tooltip: 'End Match',
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text('End Match'),
                      content: Text(
                          'Are you sure you want to end this match? This action cannot be undone.'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            matchesController.endMatch(matchModel.id);
                          },
                          child: Text(
                            'End Match',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: Text('confirmDeleteMatch'.tr),
                    content: Text('areYouSureDeleteMatch'.tr),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text('cancel'.tr),
                      ),
                      TextButton(
                        onPressed: () {
                          matchesController.deleteMatch(matchModel.id);
                          Get.back();
                        },
                        child: Text('delete'.tr,
                            style: const TextStyle(color: Colors.red)),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isUser1Deleted || isUser2Deleted)
              Card(
                color: Colors.red[50],
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.warning, color: Colors.red),
                          SizedBox(width: 8),
                          Text(
                            'Deleted Users Detected',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      if (isUser1Deleted)
                        Text(
                          'User 1 has been deleted from the system',
                          style: TextStyle(color: Colors.red[700]),
                        ),
                      if (isUser2Deleted)
                        Text(
                          'User 2 has been deleted from the system',
                          style: TextStyle(color: Colors.red[700]),
                        ),
                      SizedBox(height: 8),
                      Text(
                        'Consider deleting this match as it contains deleted users.',
                        style: TextStyle(fontStyle: FontStyle.italic),
                      ),
                    ],
                  ),
                ),
              ),
            if (isUser1Deleted || isUser2Deleted) SizedBox(height: 16),

            // Only show match functionality if both users exist
            if (!isUser1Deleted && !isUser2Deleted) ...[
              _buildNotesSection(matchModel),
              const SizedBox(height: 20),
              if (matchModel.matchStatus != MatchStatus.ended) ...[
                _buildCombinedNotificationSection(user1, user2),
                const SizedBox(height: 20),
                _buildTimeBookingSection(matchModel),
                const SizedBox(height: 20),
                Text('matchStatus'.tr,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                AdminMatchStatusDropDownCard(
                  icon: Icons.update,
                  text: 'matchStatus'.tr,
                  valueProperty: matchModel.matchStatus.obs,
                  enumValues: MatchStatus.values
                      .where((status) => status != MatchStatus.ended)
                      .toList(),
                  translatedValues: MatchStatus.values
                      .map((status) => status.translated)
                      .toList(),
                  onChanged: (MatchStatus? newStatus) {
                    if (newStatus != null) {
                      matchesController.changeMatchStatus(
                          matchModel.id, newStatus);
                    }
                  },
                ),
                const SizedBox(height: 20),
              ],
              _buildUserButtons(user1, user2),
              const SizedBox(height: 20),
              _buildComparisonTable(user1, user2),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDurationIndicator(DateTime matchTime) {
    final difference = DateTime.now().difference(matchTime);
    final days = difference.inDays;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Icon(Icons.timer, color: tPrimaryColor),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Match Duration',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  days == 0
                      ? 'Created today'
                      : days == 1
                          ? '1 day ago'
                          : '$days days ago',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: tPrimaryColor,
                  ),
                ),
              ],
            ),
            Spacer(),
            Text(
              DateFormat('yyyy-MM-dd').format(matchTime),
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotesSection(MatchModel matchModel) {
    TextEditingController notesController =
        TextEditingController(text: matchModel.notes);
    return Column(
      children: [
        _buildDurationIndicator(matchModel.matchTime),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('notes'.tr,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                TextField(
                  controller: notesController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'enterNotesHere'.tr,
                  ),
                ),
                const SizedBox(height: 10),
                Center(
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: tPrimaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      matchesController.editMatchNote(
                          matchModel.id, notesController.text);
                    },
                    child: Text('saveNotes'.tr),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTemplateSection() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.format_list_bulleted, color: tPrimaryColor),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: tPrimaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: tPrimaryColor),
                ),
                child: Row(
                  children: [
                    Icon(Icons.star, color: tPrimaryColor, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      'Message Templates',
                      style: TextStyle(
                        color: tPrimaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: NotificationTemplates.templates.map((template) {
              return ActionChip(
                avatar: Icon(Icons.label, color: tPrimaryColor, size: 16),
                label: Text(
                  template.name,
                  style: TextStyle(
                    color: tPrimaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                backgroundColor: tPrimaryColor.withOpacity(0.15),
                side: BorderSide(color: tPrimaryColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                onPressed: () {
                  combinedSubjectController.text = template.subject;
                  combinedMessageController.text = template.content;
                  // Show a snackbar to confirm template selection
                  Get.snackbar(
                    'Template Selected',
                    'Using template: ${template.name}',
                    backgroundColor: tPrimaryColor.withOpacity(0.1),
                    colorText: tPrimaryColor,
                    duration: Duration(seconds: 2),
                    snackPosition: SnackPosition.BOTTOM,
                  );
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationForm(UserModel user1, UserModel user2) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: combinedSubjectController,
          decoration: InputDecoration(
            labelText: 'Email Subject',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            prefixIcon: Icon(Icons.subject, color: tPrimaryColor),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: combinedMessageController,
          maxLines: 5,
          decoration: InputDecoration(
            labelText: 'Message Content',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            helperText: 'Use {name} to automatically insert recipient name',
            prefixIcon: Padding(
              padding: const EdgeInsets.only(bottom: 80),
              child: Icon(Icons.message, color: tPrimaryColor),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRecipientsInfo(UserModel user1, UserModel user2) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.people, color: tPrimaryColor),
              const SizedBox(width: 8),
              Text(
                'Recipients:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildRecipientDetails('User 1', user1),
          const SizedBox(height: 8),
          _buildRecipientDetails('User 2', user2),
        ],
      ),
    );
  }

  Widget _buildRecipientDetails(String label, UserModel user) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ${user.privateData.fullName}',
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
          Text('  • Email: ${user.privateData.email}'),
          Text('  • Phone: ${user.privateData.phoneNo}'),
        ],
      ),
    );
  }

  Widget _buildSendButton(UserModel user1, UserModel user2) {
    return Center(
      child: TextButton.icon(
        style: TextButton.styleFrom(
          backgroundColor: tPrimaryColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        icon: Icon(
          Icons.send,
          color: tWhiteColor,
        ),
        label: Text('Send to Both Users'),
        onPressed: () => _handleSendNotification(user1, user2),
      ),
    );
  }

  Future<void> _handleSendNotification(UserModel user1, UserModel user2) async {
    // Validate inputs
    if (combinedMessageController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Message content cannot be empty',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (combinedSubjectController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Email subject cannot be empty',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // Show confirmation dialog
    bool? confirm = await Get.dialog<bool>(
      AlertDialog(
        title: Text('Confirm Notification'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Are you sure you want to send this notification to:'),
              const SizedBox(height: 8),
              Text('1. ${user1.privateData.fullName}'),
              Text('   Email: ${user1.privateData.email}'),
              Text('   Phone: ${user1.privateData.phoneNo}'),
              const SizedBox(height: 8),
              Text('2. ${user2.privateData.fullName}'),
              Text('   Email: ${user2.privateData.email}'),
              Text('   Phone: ${user2.privateData.phoneNo}'),
              const SizedBox(height: 16),
              Text('Subject: ${combinedSubjectController.text}'),
              const SizedBox(height: 8),
              Text('Message:'),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(combinedMessageController.text),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: tPrimaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 3,
            ),
            onPressed: () => Get.back(result: true),
            child: Text('Send'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      Get.dialog(
        const Center(
          child: CircularProgressIndicator(),
        ),
        barrierDismissible: false,
      );

      final result = await matchesController.sendNotificationToUsers(
        user1Email: user1.privateData.email,
        user1Phone: user1.privateData.phoneNo,
        user1Name: user1.privateData.fullName,
        user2Email: user2.privateData.email,
        user2Phone: user2.privateData.phoneNo,
        user2Name: user2.privateData.fullName,
        subject: combinedSubjectController.text,
        message: combinedMessageController.text,
      );

      Get.back(); // Close loading dialog

      await Get.dialog(
        AlertDialog(
          title: Text(result['success'] == true ? 'Success' : 'Result'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (result['successes']?.isNotEmpty == true) ...[
                Text(
                  'Successfully sent:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 4),
                Text(result['successes']),
              ],
              if (result['errors']?.isNotEmpty == true) ...[
                if (result['successes']?.isNotEmpty == true)
                  const SizedBox(height: 12),
                Text(
                  'Errors:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  result['errors'],
                  style: TextStyle(color: Colors.red),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Get.back();
                // Only clear if there were no errors
                if (result['errors']?.isEmpty ?? true) {
                  combinedSubjectController.clear();
                  combinedMessageController.clear();
                }
              },
              child: Text('OK'),
            ),
          ],
        ),
      );
    } catch (e) {
      Get.back(); // Close loading dialog
      Get.snackbar(
        'Error',
        'Failed to send notifications: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: Duration(seconds: 5),
      );
    }
  }

  Future<void> _handleEndMatch(String matchId) async {
    try {
      final callable = FirebaseFunctions.instanceFor(region: 'europe-north1')
          .httpsCallable('endMatch');

      // Show loading dialog
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      final result = await callable.call({'matchId': matchId});

      // Close loading dialog
      Get.back();

      if (result.data['success'] == true) {
        Get.snackbar(
          'Success',
          'Match ended successfully',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        // Optionally navigate back or refresh the screen
        Get.back();
      } else {
        Get.snackbar(
          'Error',
          'Failed to end match',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      // Close loading dialog if still showing
      if (Get.isDialogOpen ?? false) Get.back();

      Get.snackbar(
        'Error',
        'Failed to end match: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Widget _buildCombinedNotificationSection(UserModel user1, UserModel user2) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.notifications, color: tPrimaryColor),
                const SizedBox(width: 8),
                Text(
                  'Send Notification',
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildTemplateSection(),
            const SizedBox(height: 20),
            _buildNotificationForm(user1, user2),
            const SizedBox(height: 20),
            _buildRecipientsInfo(user1, user2),
            const SizedBox(height: 20),
            _buildSendButton(user1, user2),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeBookingSection(MatchModel matchModel) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.calendar_month, color: tPrimaryColor),
                const SizedBox(width: 8),
                Text(
                  'Time Slots',
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Spacer(),
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: tPrimaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () => _showAddTimeSlotDialog(),
                  child: Text('Add Time Slot'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Obx(() {
              final currentMatch =
                  matchesController.matches.firstWhere((m) => m.id == matchId);
              final timeSlots = currentMatch.timeSlots;

              if (timeSlots.isEmpty) {
                return Center(
                  child: Text(
                    'No time slots added yet',
                    style: TextStyle(color: Colors.grey),
                  ),
                );
              }
              return ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: timeSlots.length,
                separatorBuilder: (_, __) => SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final slot = timeSlots[index];
                  return _buildTimeSlotCard(slot, currentMatch.users);
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  TimeSlotResponse? _getUserResponseForSlot(TimeSlot slot, String userId) {
    try {
      return slot.responses.firstWhere((response) => response.userId == userId);
    } catch (e) {
      return null;
    }
  }

  Widget _buildUserResponseRow({
    required String userLabel,
    required String userName,
    required String userId,
    required TimeSlot slot,
    required bool isUser1,
  }) {
    final userResponse = _getUserResponseForSlot(slot, userId);

    Color responseColor;
    IconData responseIcon;
    String responseText;

    if (userResponse == null) {
      responseColor = Colors.grey;
      responseIcon = Icons.help_outline;
      responseText = 'No Response';
    } else if (userResponse.response) {
      responseColor = Colors.green;
      responseIcon = Icons.check_circle;
      responseText = 'Accepted';
    } else {
      responseColor = Colors.red;
      responseIcon = Icons.cancel;
      responseText = 'Declined';
    }

    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: responseColor.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isUser1 ? Colors.blue[100] : Colors.purple[100],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                isUser1 ? '1' : '2',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isUser1 ? Colors.blue[700] : Colors.purple[700],
                  fontSize: 18,
                ),
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userLabel,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  userName,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: responseColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: responseColor.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  responseIcon,
                  color: responseColor,
                  size: 18,
                ),
                SizedBox(width: 6),
                Text(
                  responseText,
                  style: TextStyle(
                    color: responseColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          if (userResponse != null) ...[
            SizedBox(width: 8),
            Text(
              DateFormat('MMM dd, HH:mm').format(userResponse.respondedAt),
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[500],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTimeSlotCard(TimeSlot slot, List<String> userIds) {
    bool hasAllResponses = slot.responses.length == userIds.length;
    bool allAccepted = hasAllResponses &&
        slot.responses.every((response) => response.response);

    final user1 =
        userIds.isNotEmpty ? adminController.searchUsers(userIds[0]) : null;
    final user2 =
        userIds.length > 1 ? adminController.searchUsers(userIds[1]) : null;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(12),
        color: allAccepted ? Colors.green[50] : null,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
            offset: Offset(0, 2),
          ),
        ],
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: tPrimaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.event, color: tPrimaryColor, size: 18),
                    SizedBox(width: 6),
                    Text(
                      slot.formattedDate,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: tPrimaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: tPrimaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.access_time, color: tPrimaryColor, size: 18),
                    SizedBox(width: 6),
                    Text(
                      slot.timeRange,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: tPrimaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              if (allAccepted)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check, color: Colors.white, size: 16),
                      SizedBox(width: 4),
                      Text(
                        'Both Accepted',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              SizedBox(width: 8),
              IconButton(
                icon: Icon(Icons.delete_outline, color: Colors.red),
                onPressed: () => _confirmDeleteTimeSlot(slot.id),
                tooltip: 'Delete time slot',
              ),
            ],
          ),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.people, color: tPrimaryColor, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'User Responses',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: tPrimaryColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                _buildUserResponseRow(
                  userLabel: 'User 1',
                  userName: user1?.privateData.fullName ?? 'Unknown User',
                  userId: userIds.isNotEmpty ? userIds[0] : '',
                  slot: slot,
                  isUser1: true,
                ),
                SizedBox(height: 8),
                _buildUserResponseRow(
                  userLabel: 'User 2',
                  userName: user2?.privateData.fullName ?? 'Unknown User',
                  userId: userIds.length > 1 ? userIds[1] : '',
                  slot: slot,
                  isUser1: false,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showAddTimeSlotDialog() async {
    dateController.clear();
    startTimeController.clear();
    endTimeController.clear();

    DateTime? selectedDate;

    await Get.dialog(
      AlertDialog(
        title: Text('Add Time Slot'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
              onTap: () async {
                final date = await showDatePicker(
                  context: Get.context!,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(Duration(days: 90)),
                );
                if (date != null) {
                  selectedDate = date;
                  dateController.text =
                      "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
                }
              },
              child: IgnorePointer(
                child: TextField(
                  controller: dateController,
                  decoration: InputDecoration(
                    labelText: 'Date',
                    border: OutlineInputBorder(),
                    suffixIcon: Icon(Icons.calendar_today),
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () async {
                      final time = await showTimePicker(
                        context: Get.context!,
                        initialTime: TimeOfDay.now(),
                      );
                      if (time != null) {
                        startTimeController.text = time.format(Get.context!);
                      }
                    },
                    child: IgnorePointer(
                      child: TextField(
                        controller: startTimeController,
                        decoration: InputDecoration(
                          labelText: 'Start Time',
                          border: OutlineInputBorder(),
                          suffixIcon: Icon(Icons.access_time),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: InkWell(
                    onTap: () async {
                      final time = await showTimePicker(
                        context: Get.context!,
                        initialTime: TimeOfDay.now(),
                      );
                      if (time != null) {
                        endTimeController.text = time.format(Get.context!);
                      }
                    },
                    child: IgnorePointer(
                      child: TextField(
                        controller: endTimeController,
                        decoration: InputDecoration(
                          labelText: 'End Time',
                          border: OutlineInputBorder(),
                          suffixIcon: Icon(Icons.access_time),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: tPrimaryColor,
            ),
            onPressed: () {
              if (dateController.text.isEmpty ||
                  startTimeController.text.isEmpty ||
                  endTimeController.text.isEmpty) {
                Get.snackbar(
                  'Error',
                  'Please fill in all fields',
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
                return;
              }

              final timeSlot = TimeSlot(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                date: selectedDate!,
                startTime: startTimeController.text,
                endTime: endTimeController.text,
                responses: [],
              );

              matchesController.addTimeSlot(matchId, timeSlot);
              Get.back();
            },
            child: Text('Add'),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDeleteTimeSlot(String timeSlotId) async {
    final confirm = await Get.dialog<bool>(
      AlertDialog(
        title: Text('Delete Time Slot'),
        content: Text('Are you sure you want to delete this time slot?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Get.back(result: true),
            child: Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      matchesController.deleteTimeSlot(matchId, timeSlotId);
    }
  }

  Widget _buildUserButtons(UserModel user1, UserModel user2) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        TextButton(
          style: TextButton.styleFrom(
            backgroundColor: tPrimaryColor,
            foregroundColor: Colors.white,
          ),
          onPressed: () => Get.toNamed(
            AppRoutes.adminUserDetails,
            arguments: {'user': user1},
          ),
          child: Text(user1.privateData.fullName),
        ),
        TextButton(
          style: TextButton.styleFrom(
            backgroundColor: tPrimaryColor,
            foregroundColor: Colors.white,
          ),
          onPressed: () => Get.toNamed(
            AppRoutes.adminUserDetails,
            arguments: {'user': user2},
          ),
          child: Text(user2.privateData.fullName),
        ),
      ],
    );
  }

  Widget _buildComparisonTable(UserModel user1, UserModel user2) {
    return Table(
      border: TableBorder.all(),
      children: [
        _buildTableRow('property'.tr, 'user1'.tr, 'user2'.tr, isHeader: true),
        _buildTableRow('fullName'.tr, user1.privateData.fullName,
            user2.privateData.fullName),
        _buildTableRow(
            'email'.tr, user1.privateData.email, user2.privateData.email),
        _buildTableRow(
            'phone'.tr, user1.privateData.phoneNo, user2.privateData.phoneNo),
        _buildTableRow('personalNumber'.tr, user1.privateData.personalNumber,
            user2.privateData.personalNumber),
        _buildTableRow(
            'registrationDate'.tr,
            _formatDateTime(user1.privateData.userRegDate),
            _formatDateTime(user2.privateData.userRegDate)),
        _buildTableRow('age'.tr, user1.publicData.age.toString(),
            user2.publicData.age.toString()),
        _buildTableRow('height'.tr, user1.publicData.height.toString(),
            user2.publicData.height.toString()),
        _buildTableRow('kids'.tr, user1.publicData.kids.toString(),
            user2.publicData.kids.toString()),
        _buildTableRow(
            'gender'.tr,
            user1.publicData.gender.translated.toString().split('.').last,
            user2.publicData.gender.translated.toString().split('.').last),
        _buildTableRow(
            'maritalStatus'.tr,
            user1.publicData.maritalStatus.translated(user1.publicData.gender),
            user1.publicData.maritalStatus.translated(user2.publicData.gender)),
        _buildTableRow('nationality'.tr, user1.publicData.nationality.name,
            user2.publicData.nationality.name),
        _buildTableRow(
            'prayer'.tr,
            user1.publicData.prayer ? 'yes'.tr : 'no'.tr,
            user2.publicData.prayer ? 'yes'.tr : 'no'.tr),
        _buildTableRow(
            'fasting'.tr,
            user1.publicData.fasting ? 'yes'.tr : 'no'.tr,
            user2.publicData.fasting ? 'yes'.tr : 'no'.tr),
        _buildTableRow(
            'alcohol'.tr,
            user1.publicData.alcohol ? 'yes'.tr : 'no'.tr,
            user2.publicData.alcohol ? 'yes'.tr : 'no'.tr),
        _buildTableRow(
            'smoking'.tr,
            user1.publicData.smoking ? 'yes'.tr : 'no'.tr,
            user2.publicData.smoking ? 'yes'.tr : 'no'.tr),
        _buildTableRow(
            'hijab'.tr,
            user1.publicData.hijab != null
                ? (user1.publicData.hijab! ? 'yes'.tr : 'no'.tr)
                : 'n/a'.tr,
            user2.publicData.hijab != null
                ? (user2.publicData.hijab! ? 'yes'.tr : 'no'.tr)
                : 'n/a'.tr),
        _buildTableRow(
            'education'.tr,
            user1.publicData.education.translated.toString().split('.').last,
            user2.publicData.education.translated.toString().split('.').last),
        _buildTableRow('jobTitle'.tr, user1.publicData.userJobTitle,
            user2.publicData.userJobTitle),
        _buildTableRow('bio'.tr, user1.publicData.userBio ?? 'n/a'.tr,
            user2.publicData.userBio ?? 'n/a'.tr),
        _buildTableRow(
            'aboutPartner'.tr,
            user1.publicData.aboutPartner ?? 'n/a'.tr,
            user2.publicData.aboutPartner ?? 'n/a'.tr),
        _buildTableRow(
            'motherTongue'.tr,
            user1.publicData.motherTongue.toString().split('.').last,
            user2.publicData.motherTongue.toString().split('.').last),
        _buildTableRow(
            'county'.tr,
            user1.publicData.county.translated.toString().split('.').last,
            user2.publicData.county.translated.toString().split('.').last),
        _buildTableRow(
            'religion'.tr,
            user1.publicData.religion.translated.toString().split('.').last,
            user2.publicData.religion.translated.toString().split('.').last),
      ],
    );
  }

  TableRow _buildTableRow(String property, String user1Value, String user2Value,
      {bool isHeader = false}) {
    return TableRow(
      children: [
        _buildTableCell(property, isHeader: isHeader),
        _buildTableCell(user1Value, isHeader: isHeader),
        _buildTableCell(user2Value, isHeader: isHeader),
      ],
    );
  }

  Widget _buildTableCell(String value, {bool isHeader = false}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SelectableText(
        value,
        style: TextStyle(
          fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    return DateFormat('yyyy-MM-dd HH:mm').format(dateTime);
  }
}

class AdminMatchStatusDropDownCard extends StatelessWidget {
  const AdminMatchStatusDropDownCard({
    super.key,
    required this.icon,
    required this.text,
    required this.valueProperty,
    required this.enumValues,
    required this.translatedValues,
    required this.onChanged,
  });

  final IconData icon;
  final String text;
  final Rx<MatchStatus?> valueProperty;
  final List<MatchStatus> enumValues;
  final List<String> translatedValues;
  final void Function(MatchStatus?) onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog<void>(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text(text),
              content: SingleChildScrollView(
                child: Wrap(
                  spacing: 10,
                  children: List.generate(enumValues.length, (index) {
                    final value = enumValues[index];
                    final translatedValue = translatedValues[index];
                    return ChoiceChip(
                      label: Text(translatedValue),
                      selected: valueProperty.value == value,
                      selectedColor: tPrimaryColor,
                      backgroundColor: Colors.grey.withValues(alpha: 0.5),
                      elevation: 8,
                      onSelected: (selected) {
                        if (selected) {
                          valueProperty.value = value;
                          onChanged(value);
                          Navigator.of(context).pop();
                        }
                      },
                    );
                  }),
                ),
              ),
            );
          },
        );
      },
      child: Card(
        shadowColor: tPrimaryColor,
        surfaceTintColor: Colors.grey.withValues(alpha: 0.5),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(
                icon,
                color: tPrimaryColor,
              ),
              Obx(() => Text(
                    valueProperty.value == null
                        ? text
                        : valueProperty.value?.translated ?? text,
                    style: const TextStyle(
                      fontSize: 16,
                    ),
                  )),
              const Icon(Icons.arrow_forward_ios, color: tPrimaryColor),
            ],
          ),
        ),
      ),
    );
  }
}
