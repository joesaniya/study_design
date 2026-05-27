import 'package:flutter/material.dart';
import '../models/meeting.dart';

class MeetingController extends ChangeNotifier {
  // Initialize mock items: 3 pending and 3 past sessions to match your screenshot perfectly!
  final List<Meeting> _meetings = [
    // 3 Pending Sessions
    Meeting(
      id: 'm1',
      language: 'English',
      date: '15.02',
      timeSlot: '10:00-11:00',
      topic: 'Conversational English • Speaking Practice',
      tutorNames: ['Lisa Hofmann'],
      tutorAvatars: ['https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100'],
      isPending: true,
    ),
    Meeting(
      id: 'm2',
      language: 'German',
      date: '16.02',
      timeSlot: '14:00-15:30',
      topic: 'Grammar Essentials • Writing Focus',
      tutorNames: ['Markus Weber'],
      tutorAvatars: ['https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100'],
      isPending: true,
    ),
    Meeting(
      id: 'm3',
      language: 'English',
      date: '18.02',
      timeSlot: '09:00-10:00',
      topic: 'Business English • Presentation Prep',
      tutorNames: ['Sarah Jenkins'],
      tutorAvatars: ['https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100'],
      isPending: true,
    ),
    // 3 Past Sessions (from screenshot)
    Meeting(
      id: 'm4',
      language: 'English',
      date: '14.02',
      timeSlot: '21:00-22:00',
      topic: 'In-depth study • Grammar Focus',
      tutorNames: ['Lisa Hofmann'],
      tutorAvatars: ['https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100'],
      isPending: false,
      isRated: false,
    ),
    Meeting(
      id: 'm5',
      language: 'English',
      date: '14.02',
      timeSlot: '21:00-22:00',
      topic: 'In-depth study • Grammar Focus',
      tutorNames: ['Lisa Hofmann', 'David Miller', 'Emma Watson'],
      tutorAvatars: [
        'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100',
        'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100',
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100',
      ],
      isPending: false,
      isRated: false,
    ),
    Meeting(
      id: 'm6',
      language: 'French',
      date: '12.02',
      timeSlot: '18:00-19:30',
      topic: 'Pronunciation • French Conversation',
      tutorNames: ['Jean-Pierre'],
      tutorAvatars: ['https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100'],
      isPending: false,
      isRated: true, // rated out of the box to test states
    ),
  ];

  // Tab filter: true represents Pending, false represents Past (matches Past selected in screenshot!)
  bool _showPending = false;
  bool get showPending => _showPending;

  List<Meeting> get meetings {
    return _meetings.where((m) => m.isPending == _showPending).toList();
  }

  List<Meeting> get allMeetings => List.unmodifiable(_meetings);

  int get pendingCount => _meetings.where((m) => m.isPending).length;
  int get pastCount => _meetings.where((m) => !m.isPending).length;

  void setTab(bool showPending) {
    _showPending = showPending;
    notifyListeners();
  }

  void rateTutor(String meetingId) {
    final index = _meetings.indexWhere((m) => m.id == meetingId);
    if (index != -1) {
      _meetings[index] = _meetings[index].copyWith(isRated: true);
      notifyListeners();
    }
  }
}
