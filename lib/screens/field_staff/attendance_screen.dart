import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/attendance_provider.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final attendanceProvider = Provider.of<AttendanceProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Attendance')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              attendanceProvider.isCheckedIn
                  ? 'Status: Checked In'
                  : 'Status: Not Checked In',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: attendanceProvider.isCheckedIn
                  ? null
                  : () {
                      attendanceProvider.checkIn('STAFF001');
                    },
              child: const Text('Check In'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: attendanceProvider.isCheckedIn
                  ? () {
                      attendanceProvider.checkOut();
                    }
                  : null,
              child: const Text('Check Out'),
            ),
          ],
        ),
      ),
    );
  }
}
