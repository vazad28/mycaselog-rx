import 'package:flutter/material.dart';

import '../../../assets.gen.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({this.size = const Size(300, 300), super.key});

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints.loose(size),
        child: Assets.logo.appLogoIcon.image(
          fit: BoxFit.scaleDown,
        ),
      ),
    );
  }
}
