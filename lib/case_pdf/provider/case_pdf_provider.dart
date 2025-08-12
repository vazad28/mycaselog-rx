import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:media_manager/media_manager.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../case_timeline/case_timeline.dart';
import '../../core/failure/app_failures.dart';
import '../../core/providers/providers.dart';

part '../../generated/case_pdf/provider/case_pdf_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Model classes
/// ////////////////////////////////////////////////////////////////////
class CasePdfModel {
  CasePdfModel({
    required this.caseModel,
    required this.timelines,
    required this.fieldsData,
    this.pdfFile,
  });

  final CaseModel? caseModel;
  final Iterable<TimelineItemPdf>? timelines;
  final Map<String, dynamic> fieldsData;
  final File? pdfFile;
}

class TimelineItemPdf {
  TimelineItemPdf({
    required this.mediaFiles,
    required this.notes,
    this.eventDate,
  });

  final String? eventDate;
  final List<File?> mediaFiles;
  final List<String?> notes;
}

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class CasePdfNotifier extends _$CasePdfNotifier {
  @override
  AsyncValue<CasePdfModel> build(String caseID, ThemeData themeData) {
    _createPdfData();
    return const AsyncLoading();
  }

  Map<String, dynamic> _createFieldsData(CaseModel caseModel) {
    final fieldValues =
        jsonDecode(caseModel.fieldValuesJson ?? '{}') as Map<String, dynamic>;

    final templateModel = ref
        .read(dbProvider)
        .templatesCollection
        .getTemplateWithVersion(caseModel.templateID, caseModel.versionID);
    if (templateModel == null) return {};

    // 1. Create a map of <fieldSlug, idx> from templateFields
    // This map will be used for quick lookups and sorting based on idx
    final slugToIdxMap = <String, int>{};

    for (final field in templateModel.fields) {
      slugToIdxMap[field.slug] = field.idx;
    }

    // 2. Separate fieldValues into two groups: those in templateFields and those not
    final recognizedEntries = <MapEntry<String, dynamic>>[];
    final unrecognizedEntries = <MapEntry<String, dynamic>>[];

    fieldValues.forEach((key, value) {
      if (slugToIdxMap.containsKey(key)) {
        recognizedEntries.add(MapEntry(key, value));
      } else {
        unrecognizedEntries.add(MapEntry(key, value));
      }
    });

    // 3. Sort the recognizedEntries based on their idx from slugToIdxMap
    recognizedEntries.sort((a, b) {
      final idxA =
          slugToIdxMap[a.key]!; // We know these keys exist in slugToIdxMap
      final idxB =
          slugToIdxMap[b.key]!; // We know these keys exist in slugToIdxMap
      return idxA.compareTo(idxB);
    });

    // 4. Create the reordered map using LinkedHashMap to preserve order
    final reorderedFieldValues = <String, dynamic>{};

    // Add the sorted recognized entries
    for (final entry in recognizedEntries) {
      reorderedFieldValues[entry.key] = entry.value;
    }

    // Add the unrecognized entries (maintaining their original relative order)
    for (final entry in unrecognizedEntries) {
      reorderedFieldValues[entry.key] = entry.value;
    }

    return reorderedFieldValues;
  }

  Future<List<File?>> mediaFiles(List<MediaModel> mediaList) async {
    final mediaFiles = <File?>[];
    for (final mediaModel in mediaList) {
      final photoUri =
          mediaModel.thumbUri ?? mediaModel.mediumUri ?? mediaModel.fileUri;

      if (photoUri == null) continue;

      final mngr =
          MediaCacheManager(photoUri).cacheManager ?? AppCacheManager.instance;

      final file = await mngr.getSingleFile(photoUri);
      mediaFiles.add(file);
    }
    return mediaFiles;
  }

  Future<void> _createPdfData() async {
    final caseModelManaged =
        ref.watch(dbProvider).casesCollection.getSingle(caseID);

    if (caseModelManaged == null) {
      throw Exception('Case not found in database');
    }

    final caseModel = caseModelManaged.toUnmanaged();

    final fieldsData = _createFieldsData(caseModel);

    try {
      // Get timeline items
      final timelineItems =
          ref.read(caseTimelineNotifierProvider(caseModel.caseID));

      // Check if data is available
      if (timelineItems.value == null) return;

      // Create a list of timelines for PDF generation
      final timelines = await Future.wait(
        timelineItems.value!.map((e) async {
          // Get data for timeline
          final notes = e.noteList.map((noteModel) => noteModel.note).toList();
          final medias = await mediaFiles(e.mediaList);

          // Skip if no media and no notes
          if (notes.isEmpty && medias.isEmpty) return null;

          return TimelineItemPdf(
            mediaFiles: medias,
            notes: notes,
            eventDate: e.dateKey,
          );
        }),
      );

      final dir = (await getTemporaryDirectory()).path;
      final path = '$dir/${caseModel.caseID}.pdf';

      final casePdfModel = CasePdfModel(
        caseModel: caseModel,
        timelines: timelines.nonNulls,
        fieldsData: fieldsData,
        pdfFile: File(path),
      );

      state = AsyncData(casePdfModel);
    } on Exception catch (e, st) {
      e.toAppFailure(stackTrace: st).log();
      rethrow;
    }
  }
}
