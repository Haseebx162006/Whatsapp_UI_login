import 'package:flutter/material.dart';
import '../models/chat.dart';
import '../data/sample_data.dart';

class CallsTab extends StatelessWidget {
  const CallsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final calls = SampleData.getCalls();

    return ListView.builder(
      itemCount: calls.length,
      itemBuilder: (context, index) {
        final call = calls[index];
        return CallListTile(
          call: call,
          onTap: () {
            // TODO: Make a call or show call details
          },
        );
      },
    );
  }
}

class CallListTile extends StatelessWidget {
  final Call call;
  final VoidCallback onTap;

  const CallListTile({
    super.key,
    required this.call,
    required this.onTap,
  });

  String _formatCallTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inDays == 0) {
      final hour = time.hour;
      final minute = time.minute.toString().padLeft(2, '0');
      final period = hour >= 12 ? 'PM' : 'AM';
      final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
      return '$displayHour:$minute $period';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      final weekdays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
      return weekdays[time.weekday - 1];
    } else {
      return '${time.day}/${time.month}/${time.year}';
    }
  }

  IconData _getCallIcon() {
    switch (call.status) {
      case CallStatus.incoming:
        return Icons.call_received;
      case CallStatus.outgoing:
        return Icons.call_made;
      case CallStatus.missed:
        return Icons.call_received;
    }
  }

  Color _getCallIconColor() {
    switch (call.status) {
      case CallStatus.incoming:
        return const Color(0xFF25D366);
      case CallStatus.outgoing:
        return const Color(0xFF25D366);
      case CallStatus.missed:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(call.avatarUrl),
              backgroundColor: Colors.grey[300],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    call.name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: call.status == CallStatus.missed
                          ? Colors.red
                          : Colors.black87,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        _getCallIcon(),
                        size: 16,
                        color: _getCallIconColor(),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _formatCallTime(call.time),
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(
                call.type == CallType.video
                    ? Icons.videocam
                    : Icons.phone,
                color: const Color(0xFF075E54),
              ),
              onPressed: () {
                // TODO: Make a call
              },
            ),
          ],
        ),
      ),
    );
  }
}
