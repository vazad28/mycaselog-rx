import 'package:flutter/material.dart';
import 'package:ui_package/ui_package.dart';

import 'tabs/basic_data_tab.dart';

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
              key: Key('__templateCaseDataTab__'), child: Placeholder(),
              //CaseDetailsTemplatedTab(),
              ),
        ),
        const KeepAliveWrapper(
            key: Key('__templateCaseDataTab__'), child: Placeholder(),
            //CaseDetailsTimelineTab(),
            ),
      ],
    );
  }
}
