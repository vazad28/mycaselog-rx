part of './assistants_list_page.dart';

class AddAssistantPage extends StatefulWidget {
  const AddAssistantPage({super.key, this.assistant});
  final AssistantModel? assistant;

  @override
  State<AddAssistantPage> createState() => _AddAssistantPageState();
}

class _AddAssistantPageState extends State<AddAssistantPage> {
  late final TextEditingController nameCtrl;
  late final TextEditingController phoneCtrl;
  late final TextEditingController photoCtrl;

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController(text: widget.assistant?.name);
    phoneCtrl = TextEditingController(text: widget.assistant?.phone);
    photoCtrl = TextEditingController(text: widget.assistant?.photoUrl);
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    phoneCtrl.dispose();
    photoCtrl.dispose();
    super.dispose();
  }

  void save() {
    final updated = widget.assistant ?? AssistantModelX.zero()
      ..name = nameCtrl.text.trim()
      ..phone = phoneCtrl.text.trim()
      ..photoUrl =
          photoCtrl.text.trim().isNotEmpty ? photoCtrl.text.trim() : null;

    Navigator.of(context).pop(updated);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title:
          Text(widget.assistant == null ? 'Add Assistant' : 'Edit Assistant'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Name')),
          TextField(
              controller: phoneCtrl,
              decoration: const InputDecoration(labelText: 'Phone')),
          TextField(
              controller: photoCtrl,
              decoration: const InputDecoration(labelText: 'Photo URL')),
        ],
      ),
      actions: [
        FormSubmitButtonBar(
          onSubmit: save,
          onCancel: () => Navigator.pop(context),
        )
      ],
    );
  }
}
