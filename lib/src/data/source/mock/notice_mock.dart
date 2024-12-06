import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/data/constants/emoticon.dart';
import 'package:taskit/src/data/constants/entry_status.dart';
import 'package:taskit/src/data/constants/task_role.dart';
import 'package:taskit/src/data/models/member/member.dart';
import 'package:taskit/src/data/models/task/entry_member.dart';
import 'package:taskit/src/data/models/task/notice.dart';
import 'package:taskit/src/providers/notifiers/members_notifier.dart';

class NoticeMock {
  static List<Notice> generateNotices(Ref ref, {int count = 30}) {
    final random = Random();
    final now = DateTime.now();

    // Sample titles and descriptions for notices
    final titles = [
      "Project Update",
      "Meeting Schedule",
      "Policy Changes",
      "Urgent Announcement",
      "Training Session",
      "Holiday Notification",
      "System Downtime",
      "Health & Safety Update",
      "Feedback Request",
      "Budget Approval",
      "Team Building Event",
      "New Hire Orientation",
      "Security Guidelines Update",
      "Quarterly Performance Review",
      "Weekly Status Report",
      "Software Upgrade Notice",
      "Remote Work Policy",
      "Annual General Meeting",
      "Customer Feedback Report",
      "IT Maintenance Alert",
    ];

    final descriptions = [
      "Please read and acknowledge the changes.",
      "Join the meeting at the scheduled time.",
      "Your feedback is highly appreciated.",
      "This is a mandatory action for all members.",
      "Ensure compliance by the due date.",
      "Further details will follow in the next update.",
      "This notice requires your immediate attention.",
      "Please respond within the specified time.",
      "Action is required only for assigned members.",
      "No response needed unless specified otherwise.",
      "We value your input on the upcoming project.",
      "All team members must complete the survey.",
      "Review and sign the attached document.",
      "Prepare for the event as per the instructions.",
      "This update affects all employees globally.",
      "Ensure your availability for the scheduled event.",
      "Reach out to the HR department for questions.",
      "Follow the new guidelines starting next week.",
      "Technical support will be unavailable during this time.",
      "Adhere to the revised deadlines mentioned in the notice.",
    ];

    final members = ref.read(membersProvider);

    // Generate 30 notices
    return List.generate(30, (index) {
      final createdDate = now.subtract(Duration(
          days: random.nextInt(30))); // Created within the last 30 days
      final dueDate = createdDate.add(Duration(
          days: random.nextInt(10) +
              1)); // Due within 1 to 10 days after creation

      // Optional consent-related fields
      final consentRequired = random.nextBool();
      final mandatoryAcceptance = consentRequired ? random.nextBool() : false;

      final title = titles[random.nextInt(titles.length)];
      final description = descriptions[random.nextInt(descriptions.length)];
      final emoticon = Emoticon.values[random.nextInt(Emoticon.values.length)];
      final status =
          EntryStatus.values[random.nextInt(EntryStatus.values.length)];
      final noticeMembers = _getRandomMembers(random, members);

      final searchIndex = [
        title.toLowerCase(),
        description.toLowerCase(),
        emoticon.name.toLowerCase(),
        status.name.toLowerCase(),
        ...members.map((m) => m.name.toLowerCase()),
      ].join(' ');

      return Notice(
        id: index + 1,
        title: title,
        description: description,
        createdDate: createdDate,
        dueDate: dueDate,
        consentRequired: consentRequired,
        mandatoryAcceptance: mandatoryAcceptance,
        positiveActionText: consentRequired ? "Agree" : "Acknowledge",
        negativeActionText: consentRequired ? "Disagree" : "",
        status: status,
        emoticon: emoticon,
        members: noticeMembers,
        searchIndex: searchIndex,
      );
    });
  }

  static List<EntryMember> _getRandomMembers(
      Random random, List<Member> members) {
    List<EntryMember> taskMembers = [];
    final memberCount = random.nextInt(members.length) + 1; // At least 1 member

    // Randomly select unique members
    final selectedMembers = members.toList()..shuffle(random);
    final crowd = selectedMembers.take(memberCount).toList().map((m) {
      return EntryMember(
        id: m.id,
        name: m.name,
        role: TaskRole.viewer,
      );
    }).toList();

    taskMembers.addAll(crowd);

    return taskMembers.toSet().toList();
  }
}
