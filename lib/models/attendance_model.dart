class AttendanceModel {
  final String id;
  final String staffId;
  final DateTime checkInTime;
  final double latitude;
  final double longitude;

  AttendanceModel({
    required this.id,
    required this.staffId,
    required this.checkInTime,
    required this.latitude,
    required this.longitude,
  });
}
