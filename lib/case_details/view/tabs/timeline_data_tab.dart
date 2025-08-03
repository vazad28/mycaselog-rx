part of '../case_details_view.dart';

class CaseDetailsTimelineTab extends ConsumerWidget {
  const CaseDetailsTimelineTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final caseDetails = ref.watch(caseDetailsNotifierProvider);

    final kChatInputBoxHeight =
        kToolbarHeight + MediaQuery.of(AppVars.rootContext).viewPadding.bottom;

    return caseDetails.maybeWhen(
      orElse: () => const Loading(),
      data: (caseModel) => Stack(
        children: [
          Builder(
            builder: (context) => CustomScrollView(
              slivers: <Widget>[
                SliverToBoxAdapter(
                  child: Container(
                    alignment: AlignmentDirectional.topStart,
                    padding: const EdgeInsets.only(left: kToolbarHeight - 11),
                    width: 4,
                    height: kToolbarHeight * 2,
                    child: VerticalDivider(
                      color: context.colorScheme.surfaceContainerHighest,
                      thickness: 2,
                      width: kMinInteractiveDimension * 0.5,
                    ),
                  ),
                ),
                CaseTimelinePage(
                  key: Key('CaseTimelineScreen-${caseModel.id}'),
                  caseID: caseModel.id,
                ),
                SliverToBoxAdapter(
                  child: SizedBox(height: kChatInputBoxHeight),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: SizedBox(
              width: double.infinity,
              height: kChatInputBoxHeight,
              child: TimelineChatInput(caseModel: caseModel),
            ),
          ),
        ],
      ),
    );
  }
}
