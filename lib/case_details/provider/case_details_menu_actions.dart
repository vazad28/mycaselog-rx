import 'package:flutter/material.dart';
import 'package:ui_package/ui_package.dart';

/// Cases actions
enum CaseDetailsActionEnum {
  duplicateCase,
  deleteCase,
  generateCasePdf,
}

Map<String, BottomSheetAction<CaseDetailsActionEnum>> get caseDetailsActions =>
    {
      CaseDetailsActionEnum.generateCasePdf.name:
          BottomSheetAction<CaseDetailsActionEnum>(
        title: CaseDetailsActionEnum.generateCasePdf.titleCase,
        value: CaseDetailsActionEnum.generateCasePdf,
        icon: Icons.picture_as_pdf,
      ),
      CaseDetailsActionEnum.duplicateCase.name:
          BottomSheetAction<CaseDetailsActionEnum>(
        title: CaseDetailsActionEnum.duplicateCase.titleCase,
        value: CaseDetailsActionEnum.duplicateCase,
        icon: Icons.copy,
      ),
      CaseDetailsActionEnum.deleteCase.name:
          BottomSheetAction<CaseDetailsActionEnum>(
        title: CaseDetailsActionEnum.deleteCase.titleCase,
        value: CaseDetailsActionEnum.deleteCase,
        icon: Icons.delete,
      ),
    };
