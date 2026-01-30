import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/activity.dart';

class ActivityItem extends StatelessWidget {
  final Activity activity;
  final VoidCallback onTap;

  const ActivityItem({
    super.key,
    required this.activity,
    required this.onTap,
  });

  IconData _getIconForType(ActivityType type) {
    switch (type) {
      case ActivityType.conversation:
        return Icons.chat_bubble_outline;
      case ActivityType.fileUpload:
        return Icons.upload_file_outlined;
      case ActivityType.projectCreated:
        return Icons.folder_outlined;
      case ActivityType.taskCompleted:
        return Icons.check_circle_outline;
    }
  }

  String _formatTimestamp(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return DateFormat('MMM d').format(dateTime);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: theme.colorScheme.primaryContainer,
        child: Icon(
          _getIconForType(activity.type),
          size: 20,
          color: theme.colorScheme.onPrimaryContainer,
        ),
      ),
      title: Text(
        activity.title,
        style: theme.textTheme.bodyMedium,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: activity.projectName != null
          ? Text(
              activity.projectName!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.6),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            )
          : null,
      trailing: Text(
        _formatTimestamp(activity.timestamp),
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.6),
        ),
      ),
      onTap: onTap,
    );
  }
}
