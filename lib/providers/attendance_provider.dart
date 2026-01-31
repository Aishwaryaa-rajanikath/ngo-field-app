import 'package:flutter/foundation.dart';
import '../models/attendance_model.dart';
import '../core/services/location_service.dart';

class AttendanceProvider extends ChangeNotifier {
  AttendanceModel? _attendance;
  bool _isCheckedIn = false;

  bool get isCheckedIn => _isCheckedIn;
  AttendanceModel? get attendance => _attendance;

  Future<void> checkIn(String staffId) async {
    final position = await LocationService.getCurrentLocation();

    _attendance = AttendanceModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      staffId: staffId,
      checkInTime: DateTime.now(),
      latitude: position.latitude,
      longitude: position.longitude,
    );

    _isCheckedIn = true;
    notifyListeners();
  }

  void checkOut() {
    _attendance = null;
    _isCheckedIn = false;
    notifyListeners();
  }
}
