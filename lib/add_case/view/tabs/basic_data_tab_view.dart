import 'package:flutter/material.dart';
import 'package:ui_package/ui_package.dart';

import '../forms/basic_data_form.dart';
import '../forms/patient_data_form.dart';

class BasicDataTabView extends StatelessWidget {
  const BasicDataTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(left: 12, right: 12),
      children: const [
        ///<-- Patient data form
        LabeledDivider(
          label: 'Patient data',
          height: 36,
        ),
        PatientDataForm(),
        // <-- Basic case data frorm
        LabeledDivider(
          label: 'Basic case data',
          height: 36,
        ),
        BasicDataForm(),
      ],
    );
  }
}
