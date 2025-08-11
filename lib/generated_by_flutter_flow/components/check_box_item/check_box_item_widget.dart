import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'check_box_item_model.dart';
export 'check_box_item_model.dart';

class CheckBoxItemWidget extends StatefulWidget {
  const CheckBoxItemWidget({
    super.key,
    required this.checkBoxItem,
  });

  final CheckBoxStruct? checkBoxItem;

  @override
  State<CheckBoxItemWidget> createState() => _CheckBoxItemWidgetState();
}

class _CheckBoxItemWidgetState extends State<CheckBoxItemWidget> {
  late CheckBoxItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CheckBoxItemModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Theme(
                    data: ThemeData(
                      checkboxTheme: CheckboxThemeData(
                        visualDensity: VisualDensity.compact,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      unselectedWidgetColor:
                      FlutterFlowTheme.of(context).alternate,
                    ),
                    child: Checkbox(
                      value: _model.checkboxValue ??=
                          widget!.checkBoxItem!.checked,
                      onChanged: widget!.checkBoxItem!.none!
                          ? null
                          : (newValue) async {
                        safeSetState(
                                () => _model.checkboxValue = newValue!);
                      },
                      side: (FlutterFlowTheme.of(context).alternate != null)
                          ? BorderSide(
                        width: 2,
                        color: FlutterFlowTheme.of(context).alternate!,
                      )
                          : null,
                      activeColor: FlutterFlowTheme.of(context).orangePrimary,
                      checkColor: widget!.checkBoxItem!.none!
                          ? FlutterFlowTheme.of(context).orangePrimary
                          : FlutterFlowTheme.of(context).info,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(16, 0, 0, 0),
                    child: Text(
                      valueOrDefault<String>(
                        widget!.checkBoxItem?.name,
                        'name',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.roboto(
                          fontWeight: FontWeight.w500,
                          fontStyle: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontStyle,
                        ),
                        fontSize: 21,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w500,
                        fontStyle: FlutterFlowTheme.of(context)
                            .bodyMedium
                            .fontStyle,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                valueOrDefault<String>(
                  widget!.checkBoxItem?.time,
                  'time',
                ),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.roboto(
                    fontWeight: FontWeight.normal,
                    fontStyle:
                    FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).blackTitle,
                  fontSize: 18,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.normal,
                  fontStyle:
                  FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
              ),
            ],
          ),
          if (widget!.checkBoxItem?.reason != ' ' && widget!.checkBoxItem?.reason != null)
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(45, 0, 0, 0),
              child: Text(
                '이유: ${widget!.checkBoxItem?.reason}',
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.roboto(
                    fontWeight:
                    FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                    fontStyle:
                    FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).orangePrimary,
                  fontSize: 12,
                  letterSpacing: 0.0,
                  fontWeight:
                  FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                  fontStyle:
                  FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
