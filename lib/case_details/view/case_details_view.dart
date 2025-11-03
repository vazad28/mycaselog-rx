import 'dart:convert';

import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../../case_timeline/case_timeline.dart';
import '../../core/app_mixins.dart';
import '../../core/app_vars.dart';
import '../../core/enums/app_enums.dart';
import '../../core/widgets/async_widgets.dart';
import '../provider/case_details_provider.dart';
import '../widget/case_details_field.dart';

part 'tabs/basic_data_tab.dart';
part 'tabs/templated_data_tab.dart';
part 'tabs/timeline_data_tab.dart';

class CaseDetailsView extends StatelessWidget {
  const CaseDetailsView({
    required this.tabController,
    required this.onTap,
    super.key,
  });

  final void Function(int) onTap;
  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      controller: tabController,
      children: [
        GestureDetector(
          onTap: () => onTap(0),
          child: const KeepAliveWrapper(
            key: Key('__basicCaseDataTab__'),
            child: CaseDetailsBasicDataTab(),
          ),
        ),
        GestureDetector(
          onTap: () => onTap(1),
          child: const KeepAliveWrapper(
            key: Key('__templateCaseDataTab__'),
            child: CaseDetailsTemplatedDataTab(),
          ),
        ),
        const KeepAliveWrapper(
          key: Key('__templateCaseDataTab__'),
          child: CaseDetailsTimelineTab(),
        ),
      ],
    );
  }
}
