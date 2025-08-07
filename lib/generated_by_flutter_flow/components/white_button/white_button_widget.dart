import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'white_button_model.dart';
export 'white_button_model.dart';

class WhiteButtonWidget extends StatefulWidget {
  const WhiteButtonWidget({super.key});

  @override
  State<WhiteButtonWidget> createState() => _WhiteButtonWidgetState();
}

class _WhiteButtonWidgetState extends State<WhiteButtonWidget> {
  late WhiteButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WhiteButtonModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 48,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: FlutterFlowTheme.of(context).grayText,
          width: 1,
        ),
      ),
      child: Align(
        alignment: AlignmentDirectional(0, 0),
        child: Text(
          '이전',
          style: FlutterFlowTheme.of(context).bodyMedium.override(
            font: GoogleFonts.roboto(
              fontWeight:
              FlutterFlowTheme.of(context).bodyMedium.fontWeight,
              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
            ),
            color: FlutterFlowTheme.of(context).grayText,
            fontSize: 24,
            letterSpacing: 0.0,
            fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
            fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
          ),
        ),
      ),
    );
  }
}
