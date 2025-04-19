import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Assuming you named it this way
import 'package:auto_route/auto_route.dart';
import 'package:ui_package/ui_package.dart';

import '../../router/app_router.gr.dart';

class TemplateListTile extends StatelessWidget {
  const TemplateListTile({
    super.key,
    required this.templateModel,
  });

  final TemplateModel templateModel;

  String _formatDate(int? timestamp) {
    if (timestamp == null || timestamp == 0) return 'N/A';
    return DateFormat.yMMMd()
        .format(DateTime.fromMillisecondsSinceEpoch(timestamp));
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        context.pushRoute(AddTemplateRoute(existingTemplate: templateModel));
      },
      trailing: PopupMenuButton<_TemplateMenuAction>(
        icon: const Icon(Icons.more_vert),
        onSelected: (value) {
          switch (value) {
            case _TemplateMenuAction.share:
              // handle share/unshare toggle
              break;
            case _TemplateMenuAction.toggle:
              // handle enable/disable toggle
              break;
            case _TemplateMenuAction.duplicate:
              // handle duplicate
              break;
          }
        },
        itemBuilder: (context) => [
          PopupMenuItem(
            value: _TemplateMenuAction.share,
            child: Text(templateModel.shared ? 'Unshare' : 'Share'),
          ),
          PopupMenuItem(
            value: _TemplateMenuAction.toggle,
            child: Text(templateModel.removed != 0 ? 'Enable' : 'Disable'),
          ),
          const PopupMenuItem(
            value: _TemplateMenuAction.duplicate,
            child: Text('Duplicate'),
          ),
        ],
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            templateModel.title?.isNotEmpty == true
                ? templateModel.title!
                : 'Untitled',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(
            templateModel.type ?? 'Unknown type',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.event, size: 14, color: Colors.grey.shade600),
              const SizedBox(width: 4),
              Text('Created: ${_formatDate(templateModel.createdAt)}',
                  style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(width: 16),
              Icon(Icons.update, size: 14, color: Colors.grey.shade600),
              const SizedBox(width: 4),
              Text('Updated: ${_formatDate(templateModel.timestamp)}',
                  style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ],
      ),
    );
  }
}

enum _TemplateMenuAction {
  share,
  toggle,
  duplicate,
}
