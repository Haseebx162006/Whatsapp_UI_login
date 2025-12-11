import 'package:flutter/material.dart';
import '../models/chat.dart';
import '../data/sample_data.dart';

class StatusTab extends StatelessWidget {
  const StatusTab({super.key});

  @override
  Widget build(BuildContext context) {
    final statuses = SampleData.getStatuses();
    final myStatus = statuses.firstWhere((status) => status.isMyStatus);
    final otherStatuses = statuses.where((status) => !status.isMyStatus).toList();
    
    final recentStatuses = otherStatuses.where((status) => !status.isViewed).toList();
    final viewedStatuses = otherStatuses.where((status) => status.isViewed).toList();

    return ListView(
      children: [
        // My Status Section
        Container(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StatusListTile(
                status: myStatus,
                onTap: () {
                  // TODO: Open my status or add new status
                },
              ),
              const Divider(height: 1),
            ],
          ),
        ),
        
        // Recent Updates Section
        if (recentStatuses.isNotEmpty) ...[
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[100],
            child: Text(
              'Recent updates',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Container(
            color: Colors.white,
            child: Column(
              children: [
                ...recentStatuses.map((status) => StatusListTile(
                  status: status,
                  onTap: () {
                    // TODO: View status
                  },
                )),
              ],
            ),
          ),
        ],
        
        // Viewed Updates Section
        if (viewedStatuses.isNotEmpty) ...[
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[100],
            child: Text(
              'Viewed updates',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Container(
            color: Colors.white,
            child: Column(
              children: [
                ...viewedStatuses.map((status) => StatusListTile(
                  status: status,
                  onTap: () {
                    // TODO: View status
                  },
                )),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class StatusListTile extends StatelessWidget {
  final Status status;
  final VoidCallback onTap;

  const StatusListTile({
    super.key,
    required this.status,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: status.isMyStatus
                          ? Colors.grey[300]!
                          : status.isViewed
                              ? Colors.grey[300]!
                              : const Color(0xFF25D366),
                      width: 2.5,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 25,
                    backgroundImage: NetworkImage(status.avatarUrl),
                    backgroundColor: Colors.grey[300],
                  ),
                ),
                if (status.isMyStatus)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: const Color(0xFF25D366),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.add,
                        size: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    status.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    status.time,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
