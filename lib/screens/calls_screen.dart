import 'package:flutter/material.dart';

class CallsScreen extends StatelessWidget {
  const CallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample data
    final List<Map<String, dynamic>> callHistory = [
      {'name': 'John Doe', 'status': 'answered', 'time': 'Today, 10:30 AM'},
      {'name': 'Jane Smith', 'status': 'missed', 'time': 'Today, 9:15 AM'},
      {'name': 'Michael Johnson', 'status': 'answered', 'time': 'Yesterday, 4:45 PM'},
      {'name': 'Unknown', 'status': 'rejected', 'time': 'Yesterday, 2:00 PM'},
    ];

    IconData getStatusIcon(String status) {
      switch (status) {
        case 'answered':
          return Icons.call_made;
        case 'missed':
          return Icons.call_missed;
        case 'rejected':
          return Icons.call_end;
        default:
          return Icons.call;
      }
    }

    Color getStatusColor(String status) {
      switch (status) {
        case 'answered':
          return Colors.green;
        case 'missed':
          return Colors.red;
        case 'rejected':
          return Colors.orange;
        default:
          return Colors.grey;
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView.separated(
        itemCount: callHistory.length,
        padding: const EdgeInsets.all(16.0),
        separatorBuilder: (context, index) => const Divider(height: 20),
        itemBuilder: (context, index) {
          final call = callHistory[index];
          final status = call['status'];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: getStatusColor(status).withOpacity(0.1),
              child: Icon(getStatusIcon(status), color: getStatusColor(status)),
            ),
            title: Text(call['name'], style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(call['time']),
            trailing: IconButton(
              icon: const Icon(Icons.info_outline, color: Colors.blue),
              onPressed: () {
                // Show call details
              },
            ),
          );
        },
      ),
    );
  }
}