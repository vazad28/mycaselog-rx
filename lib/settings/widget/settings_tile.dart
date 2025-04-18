import 'package:flutter/material.dart';

class SettingsTile extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const SettingsTile({required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

class ToggleTile extends StatefulWidget {
  const ToggleTile({required this.title, super.key, this.value = false});

  final String title;
  final bool value;

  @override
  State<ToggleTile> createState() => _ToggleTileState();
}

class _ToggleTileState extends State<ToggleTile> {
  late bool isToggled;

  @override
  void initState() {
    super.initState();
    isToggled = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: Text(widget.title),
      value: isToggled,
      onChanged: (val) => setState(() => isToggled = val),
    );
  }
}
