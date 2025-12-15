import 'package:flutter/material.dart';
import 'package:msorted/utils/constants/colors.dart';

class Notification {
  final String id;
  final String title;
  final String message;
  final DateTime time;
  final bool isRead;
  final NotificationType type;

  Notification({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    this.isRead = false,
    required this.type,
  });
}

enum NotificationType { info, warning, success, error }

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  static const routeName = '/notifications/';

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // Dummy data
  final List<Notification> _notifications = [
    Notification(
      id: '1',
      title: 'Payment Successful',
      message: 'Your payment of ₹5000 has been processed successfully.',
      time: DateTime.now().subtract(const Duration(minutes: 5)),
      type: NotificationType.success,
    ),
    Notification(
      id: '2',
      title: 'Balance Low',
      message: 'Your account balance is below ₹1000. Consider adding funds.',
      time: DateTime.now().subtract(const Duration(hours: 2)),
      type: NotificationType.warning,
    ),
    Notification(
      id: '3',
      title: 'New Feature Available',
      message: 'Try our new budget planning tool to better manage your finances.',
      time: DateTime.now().subtract(const Duration(days: 1)),
      isRead: true,
      type: NotificationType.info,
    ),
    Notification(
      id: '4',
      title: 'Failed Transaction',
      message: 'Your recent transaction of ₹2000 to XXXX4532 failed. Please try again.',
      time: DateTime.now().subtract(const Duration(days: 2)),
      type: NotificationType.error,
    ),
    Notification(
      id: '5',
      title: 'Monthly Report',
      message: 'Your spending report for April is now available.',
      time: DateTime.now().subtract(const Duration(days: 3)),
      isRead: true,
      type: NotificationType.info,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all),
            onPressed: () {
              setState(() {
                for (var notification in _notifications) {
                  notification = Notification(
                    id: notification.id,
                    title: notification.title,
                    message: notification.message,
                    time: notification.time,
                    isRead: true,
                    type: notification.type,
                  );
                }
              });
            },
            tooltip: 'Mark all as read',
          ),
        ],
      ),
      body: _notifications.isEmpty
          ? const Center(
              child: Text('No notifications'),
            )
          : ListView.separated(
              itemCount: _notifications.length,
              separatorBuilder: (context, index) => const Divider(height: 1, color: ColorPalate.borderGrey),
              itemBuilder: (context, index) {
                final notification = _notifications[index];
                return NotificationTile(
                  notification: notification,
                  onTap: () {
                    setState(() {
                      _notifications[index] = Notification(
                        id: notification.id,
                        title: notification.title,
                        message: notification.message,
                        time: notification.time,
                        isRead: true,
                        type: notification.type,
                      );
                    });
                  },
                );
              },
            ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  final Notification notification;
  final VoidCallback onTap;

  const NotificationTile({
    Key? key,
    required this.notification,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: _getNotificationIcon(),
      title: Text(
        notification.title,
        style: TextStyle(
          fontWeight: notification.isRead ? FontWeight.normal : FontWeight.bold,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(notification.message),
          const SizedBox(height: 4),
          Text(
            _getTimeString(),
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
      isThreeLine: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      tileColor: notification.isRead ? null : Colors.blue.withOpacity(0.05),
      onTap: onTap,
    );
  }

  Widget _getNotificationIcon() {
    IconData iconData;
    Color iconColor;

    switch (notification.type) {
      case NotificationType.success:
        iconData = Icons.check_circle;
        iconColor = Colors.green;
        break;
      case NotificationType.warning:
        iconData = Icons.warning_amber;
        iconColor = Colors.amber;
        break;
      case NotificationType.error:
        iconData = Icons.error;
        iconColor = Colors.red;
        break;
      case NotificationType.info:
        iconData = Icons.info;
        iconColor = Colors.blue;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: iconColor.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(iconData, color: iconColor),
    );
  }

  String _getTimeString() {
    final now = DateTime.now();
    final difference = now.difference(notification.time);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
    } else {
      return '${notification.time.day}/${notification.time.month}/${notification.time.year}';
    }
  }
}
