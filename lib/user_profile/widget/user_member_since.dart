import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../user_profile.dart';

class UserMemberSinceWidget extends ConsumerWidget with UserProfileMixin {
  const UserMemberSinceWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final memberSync = userMemberSince(ref);

    final time = memberSync?.formatMDY();

    return Text(
      "member since : ${time ?? 'very early on'}",
      style: Theme.of(context).textTheme.bodySmall,
      textAlign: TextAlign.center,
    );
  }
}
