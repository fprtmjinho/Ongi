import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/generated_by_flutter_flow/components/medicine_meal_info/medicine_meal_info_widget.dart';
import '/generated_by_flutter_flow/components/medicine_on_time_info/medicine_on_time_info_widget.dart';
import 'dart:ui';
import 'medicine_info_widget.dart' show MedicineInfoWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MedicineInfoModel extends FlutterFlowModel<MedicineInfoWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for medicine_meal_info component.
  late MedicineMealInfoModel medicineMealInfoModel;
  // Model for medicine_onTime_info component.
  late MedicineOnTimeInfoModel medicineOnTimeInfoModel;

  @override
  void initState(BuildContext context) {
    medicineMealInfoModel = createModel(context, () => MedicineMealInfoModel());
    medicineOnTimeInfoModel =
        createModel(context, () => MedicineOnTimeInfoModel());
  }

  @override
  void dispose() {
    medicineMealInfoModel.dispose();
    medicineOnTimeInfoModel.dispose();
  }
}
