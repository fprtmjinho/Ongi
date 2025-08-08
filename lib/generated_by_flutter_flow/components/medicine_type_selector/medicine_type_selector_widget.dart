import '../../../backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'medicine_type_selector_model.dart';
export 'medicine_type_selector_model.dart';

class MedicineTypeSelectorWidget extends StatefulWidget {
  final void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete;
  const MedicineTypeSelectorWidget({super.key, required this.onApiComplete});

  @override
  State<MedicineTypeSelectorWidget> createState() =>
      _MedicineTypeSelectorWidgetState();
}

class _MedicineTypeSelectorWidgetState
    extends State<MedicineTypeSelectorWidget> {
  late MedicineTypeSelectorModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MedicineTypeSelectorModel());

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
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
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(20, 21, 20, 21),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '약 이름',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                font: GoogleFonts.roboto(
                  fontWeight:
                  FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                  fontStyle:
                  FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
                color: FlutterFlowTheme.of(context).grayText,
                fontSize: 21,
                letterSpacing: 0.0,
                fontWeight:
                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                fontStyle:
                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0, 8, 0, 0),
              child: Container(
                width: double.infinity,
                child: TextFormField(
                  controller: _model.textController,
                  focusNode: _model.textFieldFocusNode,
                  autofocus: false,
                  obscureText: false,
                  decoration: InputDecoration(
                    isDense: true,
                    labelStyle:
                    FlutterFlowTheme.of(context).labelMedium.override(
                      font: GoogleFonts.roboto(
                        fontWeight: FlutterFlowTheme.of(context)
                            .labelMedium
                            .fontWeight,
                        fontStyle: FlutterFlowTheme.of(context)
                            .labelMedium
                            .fontStyle,
                      ),
                      fontSize: 15,
                      letterSpacing: 0.0,
                      fontWeight: FlutterFlowTheme.of(context)
                          .labelMedium
                          .fontWeight,
                      fontStyle: FlutterFlowTheme.of(context)
                          .labelMedium
                          .fontStyle,
                    ),
                    hintText: '약 이름을 입력해주세요.',
                    hintStyle:
                    FlutterFlowTheme.of(context).labelMedium.override(
                      font: GoogleFonts.roboto(
                        fontWeight: FlutterFlowTheme.of(context)
                            .labelMedium
                            .fontWeight,
                        fontStyle: FlutterFlowTheme.of(context)
                            .labelMedium
                            .fontStyle,
                      ),
                      color: Color(0xFFA9A7A7),
                      fontSize: 15,
                      letterSpacing: 0.0,
                      fontWeight: FlutterFlowTheme.of(context)
                          .labelMedium
                          .fontWeight,
                      fontStyle: FlutterFlowTheme.of(context)
                          .labelMedium
                          .fontStyle,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0x00000000),
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0x00000000),
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: FlutterFlowTheme.of(context).error,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: FlutterFlowTheme.of(context).error,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    filled: true,
                    fillColor: FlutterFlowTheme.of(context).grayThird,
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.roboto(
                      fontWeight: FlutterFlowTheme.of(context)
                          .bodyMedium
                          .fontWeight,
                      fontStyle:
                      FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    fontSize: 15,
                    letterSpacing: 0.0,
                    fontWeight:
                    FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                    fontStyle:
                    FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  cursorColor: FlutterFlowTheme.of(context).primaryText,
                  validator:
                  _model.textControllerValidator.asValidator(context),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0, 20, 0, 0),
              child: FFButtonWidget(
                onPressed: () async {
                  if (_model.textController.text != null &&
                      _model.textController.text != '') {
                    await actions.showMedicineMealDialog(
                      context,
                      _model.textController.text,
                      null,
                      false,
                      null,
                      widget.onApiComplete
                    );
                  }
                },
                text: '식전/식후 복용 약',
                options: FFButtonOptions(
                  width: double.infinity,
                  height: 45,
                  padding: EdgeInsetsDirectional.fromSTEB(16, 0, 16, 0),
                  iconPadding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                  color: FlutterFlowTheme.of(context).white,
                  textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                    font: GoogleFonts.roboto(
                      fontWeight: FlutterFlowTheme.of(context)
                          .titleSmall
                          .fontWeight,
                      fontStyle:
                      FlutterFlowTheme.of(context).titleSmall.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).grayText,
                    fontSize: 15,
                    letterSpacing: 0.0,
                    fontWeight:
                    FlutterFlowTheme.of(context).titleSmall.fontWeight,
                    fontStyle:
                    FlutterFlowTheme.of(context).titleSmall.fontStyle,
                  ),
                  elevation: 0,
                  borderSide: BorderSide(
                    color: FlutterFlowTheme.of(context).grayPrimary,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0, 20, 0, 0),
              child: FFButtonWidget(
                onPressed: () async {
                  if (_model.textController.text != null &&
                      _model.textController.text != '') {
                    await actions.showMedicineOnTimeDialog(
                      context,
                      _model.textController.text,
                      null,
                      false,
                      null,
                      widget.onApiComplete
                    );
                  }
                },
                text: '정시 복용 약',
                options: FFButtonOptions(
                  width: double.infinity,
                  height: 45,
                  padding: EdgeInsetsDirectional.fromSTEB(16, 0, 16, 0),
                  iconPadding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                  color: FlutterFlowTheme.of(context).white,
                  textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                    font: GoogleFonts.roboto(
                      fontWeight: FlutterFlowTheme.of(context)
                          .titleSmall
                          .fontWeight,
                      fontStyle:
                      FlutterFlowTheme.of(context).titleSmall.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).grayText,
                    fontSize: 15,
                    letterSpacing: 0.0,
                    fontWeight:
                    FlutterFlowTheme.of(context).titleSmall.fontWeight,
                    fontStyle:
                    FlutterFlowTheme.of(context).titleSmall.fontStyle,
                  ),
                  elevation: 0,
                  borderSide: BorderSide(
                    color: FlutterFlowTheme.of(context).grayPrimary,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
