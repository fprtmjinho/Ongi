import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/generated_by_flutter_flow/components/medicine_meal_info/medicine_meal_info_widget.dart';
import '/generated_by_flutter_flow/components/medicine_on_time_info/medicine_on_time_info_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'medicine_info_model.dart';
export 'medicine_info_model.dart';

class MedicineInfoWidget extends StatefulWidget {
  final void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete;
  const MedicineInfoWidget({
    super.key,
    required this.data,
    required this.onApiComplete
  });

  final MedicineInfoStruct? data;

  @override
  State<MedicineInfoWidget> createState() => _MedicineInfoWidgetState();
}

class _MedicineInfoWidgetState extends State<MedicineInfoWidget> {
  late MedicineInfoModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MedicineInfoModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(20, 21, 20, 0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  valueOrDefault<String>(
                    widget!.data?.name,
                    'name',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.roboto(
                      fontWeight: FontWeight.w500,
                      fontStyle:
                      FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).grayText,
                    fontSize: 21,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w500,
                    fontStyle:
                    FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(0, 0, 16, 0),
                      child: InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          await actions.deleteMedicine(
                            context,
                            widget!.data!,
                              widget.onApiComplete
                          );
                        },
                        child: Text(
                          '삭제',
                          style:
                          FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.roboto(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).error,
                            fontSize: 15,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        if(widget.data!.state == MedicineInfoState.Meal){
                          await actions.showMedicineMealDialog(
                              context,
                              widget.data!.name,
                              widget.data!.id,
                              true,
                              widget.data!.mealInfo,
                              widget.onApiComplete
                          );
                        } else{
                          await actions.showMedicineOnTimeDialog(
                              context,
                              widget.data!.name,
                              widget.data!.id,
                              true,
                              widget.data!.onTimeInfo,
                              widget.onApiComplete
                          );
                        }
                      },
                      child: Text(
                        '수정',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.roboto(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).grayPrimary,
                          fontSize: 15,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontStyle,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (widget!.data?.state == MedicineInfoState.Meal)
            wrapWithModel(
              model: _model.medicineMealInfoModel,
              updateCallback: () => safeSetState(() {}),
              child: MedicineMealInfoWidget(
                data: widget!.data!.mealInfo,
              ),
            ),
          if (widget!.data?.state == MedicineInfoState.OnTime)
            wrapWithModel(
              model: _model.medicineOnTimeInfoModel,
              updateCallback: () => safeSetState(() {}),
              child: MedicineOnTimeInfoWidget(
                data: widget!.data!.onTimeInfo,
                onComplete: null,
              ),
            ),
        ],
      ),
    );
  }
}
