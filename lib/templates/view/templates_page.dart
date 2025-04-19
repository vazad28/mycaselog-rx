import 'package:auto_route/auto_route.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';

import '../../router/app_router.gr.dart';

@RoutePage()
class TemplatesPage extends StatelessWidget {
  const TemplatesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder list for now — this will be wired to your provider later
    final templates = <Map<String, dynamic>>[
      {'title': 'Appendectomy', 'speciality': 'General Surgery'},
      {'title': 'CABG', 'speciality': 'Cardiothoracic'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Templates')),
      body: ListView.builder(
        itemCount: templates.length,
        itemBuilder: (context, index) {
          final template = templates[index];
          return ListTile(
            title: Text(template['title'].toString()),
            subtitle: Text(template['speciality'].toString()),
            onTap: () {
              // Navigate to AddTemplatePage for editing
              //context.router.push(AddTemplateRoute(existingTemplate: template));
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to AddTemplatePage for creating new
          context.router
              .push(AddTemplateRoute(existingTemplate: TemplateModelX.zero()));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
