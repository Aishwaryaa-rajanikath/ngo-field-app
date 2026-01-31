import 'package:flutter/material.dart';
import '../../core/constants/strings.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.notifications),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _dummyNotifications.length,
        itemBuilder: (context, index) {
          final notification = _dummyNotifications[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: notification['isRead'] ? Colors.grey : Colors.blue,
                child: Icon(
                  notification['icon'],
                  color: Colors.white,
                ),
              ),
              title: Text(
                notification['title'],
                style: TextStyle(
                  fontWeight: notification['isRead'] 
                      ? FontWeight.normal 
                      : FontWeight.bold,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(notification['message']),
                  const SizedBox(height: 4),
                  Text(
                    notification['time'],
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              isThreeLine: true,
              onTap: () {
                // Mark as read and show details
                _showNotificationDetails(context, notification);
              },
            ),
          );
        },
      ),
    );
  }

  void _showNotificationDetails(BuildContext context, Map<String, dynamic> notification) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(notification['title']),
        content: Text(notification['message']),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  static final List<Map<String, dynamic>> _dummyNotifications = [
    {
      'title': 'New Meeting Scheduled',
      'message': 'A new meeting has been scheduled for tomorrow at 10 AM.',
      'time': '2 hours ago',
      'icon': Icons.meeting_room,
      'isRead': false,
    },
    {
      'title': 'Attendance Report',
      'message': 'Monthly attendance report is now available.',
      'time': '1 day ago',
      'icon': Icons.assessment,
      'isRead': true,
    },
    {
      'title': 'System Update',
      'message': 'The system will be updated tonight from 12 AM to 2 AM.',
      'time': '2 days ago',
      'icon': Icons.system_update,
      'isRead': true,
    },
  ];
}