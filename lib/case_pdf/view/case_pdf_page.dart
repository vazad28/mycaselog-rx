import 'dart:io';

import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/app_mixins.dart';
import '../../core/failure/app_failure.dart';
import '../../core/providers/providers.dart';
import '../../core/widgets/async_widgets.dart';
import '../provider/case_pdf_provider.dart';
import 'case_pdf_preview.dart';

@RoutePage()
class CasePdfPage extends ConsumerStatefulWidget {
  const CasePdfPage({required this.caseID, super.key});

  final String caseID;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CasePdfPageState();
}

class _CasePdfPageState extends ConsumerState<CasePdfPage> with AppMixins {
  int? currentPage = 0;
  String errorMessage = '';
  bool isReady = false;
  int? pages = 0;

  DialogService get dialogService => ref.read(dialogServiceProvider);

  @override
  Widget build(BuildContext context) {
    final casePdfState =
        ref.watch(casePdfNotifierProvider(widget.caseID, Theme.of(context)));

    return Scaffold(
      appBar: AppBar(
        //backgroundColor: context.colorScheme.primaryContainer,
        title: const Text('Pdf Document'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () => shareFile(casePdfState.value?.pdfFile),
          ),
          // PdfPrintAction(jobName: '${widget.caseID}-pdf file'),
          // PdfShareAction(filename: '${widget.caseID}-pdf file'),
        ],
      ),
      body: AsyncValueWidget(
        value: casePdfState,
        data: (casePdfModel) {
          try {
            return PdfPreview(
              maxPageWidth: 700,
              canDebug: false,
              useActions: false,
              actionBarTheme: const PdfActionBarTheme(
                crossAxisAlignment: WrapCrossAlignment.start,
              ),
              build: (format) => makeCasePdf(
                casePdfModel: casePdfModel,
                pdfPageFormat: format,
                themeData: Theme.of(context),
              ),
              //actions: actions,
            );
          } on Exception catch (err) {
            return Center(
              child: Text(err.toString()),
            );
          }
        },
      ),
    );
  }

  /// controller methods
  void onRender(int? pdfPages) {
    setState(() {
      pages = pdfPages;
      isReady = true;
    });
  }

  Future<void> shareFile(File? pdfFile) async {
    await Future<void>.delayed(const Duration(milliseconds: 1000));
    try {
      if (pdfFile == null) throw Exception('Pdf file not available');

      final shareResult =
          await dialogService.shareFile([pdfFile.path], 'Pdf case file');

      if (shareResult.status == ShareResultStatus.success) {
        dialogService.showSnackBar('success');
      }
    } on Exception catch (e) {
      e.toAppFailure().log();
      e.toAppFailure().showSnackBar(
            customMessage: 'Error in sharing case pdf file',
          );
    }
  }
}
