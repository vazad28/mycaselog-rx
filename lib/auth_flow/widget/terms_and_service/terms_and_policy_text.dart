import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import 'terms_and_policy_page.dart';

class TermsAndPolicyText extends StatelessWidget {
  const TermsAndPolicyText({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: RichText(
        key: const Key('loginWithEmailForm_terms_and_privacy_policy'),
        text: TextSpan(
          children: <TextSpan>[
            TextSpan(
              text: S.of(context).termsAndPrivacyPolicyPreText,
              style: theme.textTheme.bodySmall?.apply(
                color: theme.colorScheme.onSurface.withAlpha(200),
              ),
            ),
            TextSpan(
              text: S.of(context).termsAndPrivacyPolicyLinkText,
              style: theme.textTheme.bodySmall?.apply(
                color: theme.colorScheme.onSurface.withAlpha(200),
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () => _showSheet(context),
            ),
            TextSpan(
              text: '.',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  void _showSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true, // set this to true
      builder: (_) {
        return DraggableScrollableSheet(
          expand: false,
          builder: (_, controller) {
            return Container(
              color: Colors.blue[500],
              child: Material(
                clipBehavior: Clip.antiAlias,
                color: Theme.of(context).colorScheme.surface,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(AppSpacing.md),
                    topRight: Radius.circular(AppSpacing.md),
                  ),
                ),
                child: TermsAndPolicyPage(controller: controller),
              ),
            );
          },
        );
      },
    );
  }
}
