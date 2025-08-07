import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'orange_button_model.dart';
export 'orange_button_model.dart';

class OrangeButtonWidget extends StatefulWidget {
  const OrangeButtonWidget({super.key});

  @override
  State<OrangeButtonWidget> createState() => _OrangeButtonWidgetState();
}

class _OrangeButtonWidgetState extends State<OrangeButtonWidget> {
  late OrangeButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OrangeButtonModel());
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
        color: FlutterFlowTheme.of(context).orangePrimary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Align(
        alignment: AlignmentDirectional(0, 0),
        child: Text(
          '다음',
          style: FlutterFlowTheme.of(context).bodyMedium.override(
            font: GoogleFonts.roboto(
              fontWeight:
              FlutterFlowTheme.of(context).bodyMedium.fontWeight,
              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
            ),
            color: FlutterFlowTheme.of(context).white,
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
