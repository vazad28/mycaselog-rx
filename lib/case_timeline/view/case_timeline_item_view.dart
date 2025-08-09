import 'package:animations/animations.dart';
import 'package:collection/collection.dart';
import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_mixins.dart';
import '../../core/failure/app_failures.dart';
import '../../core/providers/providers.dart';
import '../../media_gallery/media_gallery.dart';
import '../case_timeline.dart';

part 'case_timeline_item/case_timeline_item_header.dart';
part 'case_timeline_item/case_timeline_item_media.dart';
part 'case_timeline_item/case_timeline_item_notes.dart';

class CaseTimelineItemView extends ConsumerStatefulWidget {
  const CaseTimelineItemView({
    required this.timelineItemOriginal,
    required this.isFirst,
    super.key,
  });

  final TimelineItemModel timelineItemOriginal;
  final bool isFirst;

  @override
  // ignore: library_private_types_in_public_api
  _CaseTimelineItemViewState createState() => _CaseTimelineItemViewState();
}

class _CaseTimelineItemViewState extends ConsumerState<CaseTimelineItemView> {
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Stack(
      children: [
        // Date Container
        Container(
          height: kMinInteractiveDimension,
          padding: const EdgeInsets.only(
            left: kToolbarHeight + (kMinInteractiveDimension * 0.5),
            bottom: 8,
          ),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Text(
              widget.timelineItemOriginal.date.formatMDY(),
              style:
                  textTheme.labelSmall?.copyWith(color: colorScheme.onSurface),
            ),
          ),
        ),
        // Card Container
        Container(
          color: Colors.transparent,
          margin: const EdgeInsets.only(top: 42, left: 8, right: 8),
          child: Material(
            type: MaterialType.card,
            borderRadius: BorderRadius.circular(8),
            shadowColor: colorScheme.shadow.withAlpha(50),
            elevation: 2,
            child: MaterialCard.outlined(
              borderColor: colorScheme.surfaceContainerHighest,
              padding: EdgeInsets.zero,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  CaseTimelineItemHeader(
                    key: Key(
                      '__CaseTimelineHeader-${widget.timelineItemOriginal.dateKey}',
                    ),
                    timelineItemModel: widget.timelineItemOriginal,
                  ),
                  // Media
                  CaseTimelineItemMedia(
                    key: Key(
                      '__CaseTimelineMedia-${widget.timelineItemOriginal.dateKey}',
                    ),
                    timelineItemModel: widget.timelineItemOriginal,
                  ),
                  // Notes
                  CaseTimelineItemNotes(
                    key: Key(
                      '__CaseTimelineNotes-${widget.timelineItemOriginal.dateKey}',
                    ),
                    timelineItemModel: widget.timelineItemOriginal,
                  ),
                ],
              ),
            ),
          ),
        ),
        // Target Shape Container
        Container(
          margin:
              const EdgeInsets.only(left: kMinInteractiveDimension, top: 32),
          child: const TargetShapeCircle(),
        ),
        // Vertical Divider Container
        Container(
          padding: const EdgeInsets.only(left: kMinInteractiveDimension),
          height: kMinInteractiveDimension,
          child: VerticalDivider(
            color: colorScheme.surfaceContainerHighest,
            thickness: 2,
          ),
        ),
      ],
    );
  }
}
