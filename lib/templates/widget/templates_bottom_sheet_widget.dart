import 'package:flutter/material.dart';
import 'package:l10n_package/l10n_package.dart';

class TemplatesBottomSheetWidget extends StatelessWidget {
  const TemplatesBottomSheetWidget({
    required this.addNewTemplate,
    required this.addSharedTemplate,
    super.key,
  });

  final VoidCallback addNewTemplate;
  final VoidCallback addSharedTemplate;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.create),
            title: Text(
              '${S.of(context).create} ${S.of(context).template}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            subtitle: Text(
              '${S.of(context).createNew} ${S.of(context).template}',
            ),
            onTap: () {
              Navigator.pop(context);

              addNewTemplate.call();
            },
          ),
          const Divider(indent: 64),
          ListTile(
            leading: const Icon(Icons.folder_shared),
            title: Text(
              '${S.of(context).import} ${S.of(context).template}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            subtitle: Text(
              '${S.of(context).import} ${S.of(context).template}',
            ),
            onTap: () {
              Navigator.pop(context);
              addSharedTemplate.call();
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
