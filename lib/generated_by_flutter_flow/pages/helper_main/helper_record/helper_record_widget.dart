import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/generated_by_flutter_flow/components/helper_main_title/helper_main_title_widget.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'helper_record_model.dart';
export 'helper_record_model.dart';

class HelperRecordWidget extends StatefulWidget {
  const HelperRecordWidget({
    super.key,
    required this.userData,
  });

  final UserDataStruct? userData;

  static String routeName = 'helper_record';
  static String routePath = '/helperRecord';

  @override
  State<HelperRecordWidget> createState() => _HelperRecordWidgetState();
}

class _HelperRecordWidgetState extends State<HelperRecordWidget> {
  late HelperRecordModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HelperRecordModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: Color(0xFFF7F7F7),
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(25, 27, 25, 0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  wrapWithModel(
                    model: _model.helperMainTitleModel,
                    updateCallback: () => safeSetState(() {}),
                    child: HelperMainTitleWidget(
                      name: widget!.userData!.guardianName,
                      page: EHelperMainPageTap.Record,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0, 33, 0, 0),
                    child: custom_widgets.HelperCustomCalendar(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
