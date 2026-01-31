import 'package:flutter/material.dart';
import '../screens/auth/login_screen.dart';
import '../screens/admin/admin_dashboard.dart';
import '../screens/admin/meeting_management.dart';
import '../screens/donor/donor_dashboard.dart';
import '../screens/field_staff/field_staff_dashboard.dart';
import '../screens/field_staff/attendance_screen.dart';
import '../screens/field_staff/daily_form.dart';
import '../screens/field_staff/gps_tracking.dart';
import '../screens/trustee/trustee_dashboard.dart';
import '../screens/trustee/notifications.dart';

class AppRoutes {
  static const login = '/login';
  static const adminDashboard = '/adminDashboard';
  static const fieldStaffDashboard = '/fieldStaffDashboard';
  static const trusteeDashboard = '/trusteeDashboard';
  static const donorDashboard = '/donorDashboard';
  static const meetingManagement = '/meetingManagement';
  static const meetingList = '/meetingList';
  static const attendanceScreen = '/attendance';
  static const attendanceList = '/attendanceList';
  static const dailyForm = '/dailyForm';
  static const gpsTracking = '/gpsTracking';
  static const notifications = '/notifications';
  static const staffManagement = '/staffManagement';
  static const reportList = '/reportList';

  static final routes = {
    login: (context) => const LoginScreen(),
    adminDashboard: (context) => const AdminDashboard(),
    fieldStaffDashboard: (context) => const FieldStaffDashboard(),
    trusteeDashboard: (context) => const TrusteeDashboard(),
    donorDashboard: (context) => const DonorDashboard(),
    meetingManagement: (context) => const MeetingManagement(),
    meetingList: (context) => const MeetingManagement(),
    attendanceScreen: (context) => const AttendanceScreen(),
    attendanceList: (context) => const AttendanceScreen(),
    dailyForm: (context) => const DailyForm(),
    gpsTracking: (context) => const GpsTracking(),
    notifications: (context) => const NotificationsScreen(),
    staffManagement: (context) => const StaffManagementScreen(),
    reportList: (context) => const ReportListScreen(),
  };
}

class StaffManagementScreen extends StatelessWidget {
  const StaffManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Staff Management')),
      body: const Center(child: Text('Staff Management Screen')),
    );
  }
}

class ReportListScreen extends StatelessWidget {
  const ReportListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reports')),
      body: const Center(child: Text('Reports Screen')),
    );
  }
}
