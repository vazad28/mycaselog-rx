import 'package:flutter/material.dart';
import 'package:ui_package/ui_package.dart';

/// Cases actions
enum CaseDetailsActionEnum {
  duplicateCase,
  deleteCase,
  generateCasePdf,
}

// class CaseDetailsAction extends AppAction {
//   CaseDetailsAction({
//     required CaseDetailsActionEnum super.action,
//     String? title,
//     super.isActive,
//     super.leading,
//     super.subTitle,
//     super.trailing,
//   }) : super(title: title ?? action.name);
// }

Map<String, BottomSheetAction<CaseDetailsActionEnum>> get caseDetailsActions =>
    {
      CaseDetailsActionEnum.generateCasePdf.name:
          BottomSheetAction<CaseDetailsActionEnum>(
        title: CaseDetailsActionEnum.generateCasePdf.name.camelToTitleCase,
        value: CaseDetailsActionEnum.generateCasePdf,
        icon: Icons.picture_as_pdf,
      ),
      CaseDetailsActionEnum.duplicateCase.name:
          BottomSheetAction<CaseDetailsActionEnum>(
        title: CaseDetailsActionEnum.duplicateCase.name.camelToTitleCase,
        value: CaseDetailsActionEnum.duplicateCase,
        icon: Icons.copy,
      ),
      CaseDetailsActionEnum.deleteCase.name:
          BottomSheetAction<CaseDetailsActionEnum>(
        title: CaseDetailsActionEnum.deleteCase.name.camelToTitleCase,
        value: CaseDetailsActionEnum.deleteCase,
        icon: Icons.delete,
      ),
    };
