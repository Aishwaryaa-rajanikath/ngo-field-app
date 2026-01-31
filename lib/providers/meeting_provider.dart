import 'package:flutter/foundation.dart';

class Meeting {
  final String id;
  final String title;
  final String description;
  final DateTime dateTime;
  final List<String> attendees;
  final String location;

  Meeting({
    required this.id,
    required this.title,
    required this.description,
    required this.dateTime,
    required this.attendees,
    required this.location,
  });
}

class MeetingProvider with ChangeNotifier {
  List<Meeting> _meetings = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Meeting> get meetings => _meetings;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchMeetings() async {
    _setLoading(true);
    _clearError();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      _meetings = [
        Meeting(
          id: '1',
          title: 'Monthly Review',
          description: 'Monthly progress review meeting',
          dateTime: DateTime.now().add(const Duration(days: 1)),
          attendees: ['admin@ngo.com', 'trustee@ngo.com'],
          location: 'Conference Room A',
        ),
        Meeting(
          id: '2',
          title: 'Project Planning',
          description: 'Planning for upcoming projects',
          dateTime: DateTime.now().add(const Duration(days: 3)),
          attendees: ['admin@ngo.com', 'staff@ngo.com'],
          location: 'Meeting Room B',
        ),
      ];

      notifyListeners();
    } catch (e) {
      _setError('Failed to fetch meetings: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> addMeeting(Meeting meeting) async {
    _setLoading(true);
    _clearError();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      _meetings.add(meeting);
      notifyListeners();
    } catch (e) {
      _setError('Failed to add meeting: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteMeeting(String meetingId) async {
    _setLoading(true);
    _clearError();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      _meetings.removeWhere((meeting) => meeting.id == meetingId);
      notifyListeners();
    } catch (e) {
      _setError('Failed to delete meeting: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }
}