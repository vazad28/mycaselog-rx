import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../search_synonym.dart';

class SearchSynonymPage extends ConsumerWidget {
  const SearchSynonymPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final synonyms = ref.watch(searchSynonymNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Synonyms'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showEditDialog(context, ref, null),
          ),
        ],
      ),
      body: synonyms == null
          ? const Center(child: Text('Create synonyms for search index'))
          : ListView.builder(
              itemCount: synonyms.length,
              itemBuilder: (context, index) {
                final synonym = synonyms[index];
                return ListTile(
                  title: Text(synonym.primaryTerm),
                  subtitle: Text(synonym.synonymTerms.join(', ')),
                  onTap: () => _showEditDialog(context, ref, synonym),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _confirmDelete(context, ref, synonym),
                  ),
                );
              },
            ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    SearchSynonym synonym,
  ) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Confirm Deletion'),
          content:
              Text('Are you sure you want to delete "${synonym.primaryTerm}"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                ref
                    .read(searchSynonymNotifierProvider.notifier)
                    .deleteSynonym(synonym);
                Navigator.of(context).pop();
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showEditDialog(
    BuildContext context,
    WidgetRef ref,
    SearchSynonym? synonym,
  ) async {
    final isEditing = synonym != null;
    final res = await context.showMultiInputDialog<Map<String, dynamic>?>(
      title: isEditing ? 'Edit Synonym' : 'Add Synonym',
      dialogModels: [
        InputDialogModel(
          label: SearchSynonymProps.primaryTerm.name,
          enabled: !isEditing,
          value: synonym?.primaryTerm,
        ), // Prevent changing the primary key),
        InputDialogModel(
          multiline: true,
          label: SearchSynonymProps.synonymTerms.name,
          value: synonym?.synonymTerms.join(','),
        ),
      ],
    );

    if (res == null) return;

    final primaryTerm = res[SearchSynonymProps.primaryTerm.name] as String;
    final terms = (res[SearchSynonymProps.synonymTerms.name] as String)
        .split(',')
        .map((e) => e.trim().toLowerCase()) //important for search
        .toList();

    if (isEditing) {
      ref
          .read(searchSynonymNotifierProvider.notifier)
          .updateSynonym(synonym, terms);
    } else if (primaryTerm.isNotEmpty && terms.isNotEmpty) {
      // important to add toLowerCase for primary term
      ref
          .read(searchSynonymNotifierProvider.notifier)
          .addSynonym(primaryTerm.toLowerCase(), terms);
    }
  }
}
