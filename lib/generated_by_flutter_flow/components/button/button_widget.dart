import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'button_model.dart';
export 'button_model.dart';

class ButtonWidget extends StatefulWidget {
  const ButtonWidget({
    super.key,
    required this.name,
    required this.backgroundColor,
    required this.textColor,
    required this.action,
  });

  final String? name;
  final Color? backgroundColor;
  final Color? textColor;
  final Future Function()? action;

  @override
  State<ButtonWidget> createState() => _ButtonWidgetState();
}

class _ButtonWidgetState extends State<ButtonWidget> {
  late ButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FFButtonWidget(
      onPressed: () async {
        await widget.action?.call();
      },
      text: widget!.name!,
      options: FFButtonOptions(
        width: double.infinity,
        height: 54,
        padding: EdgeInsetsDirectional.fromSTEB(16, 0, 16, 0),
        iconPadding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
        color: widget!.backgroundColor,
        textStyle: FlutterFlowTheme.of(context).titleSmall.override(
          font: GoogleFonts.roboto(
            fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
            fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
          ),
          color: widget!.textColor,
          fontSize: 24,
          letterSpacing: 0.0,
          fontWeight: FlutterFlowTheme.of(context).titleSmall.fontWeight,
          fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
        ),
        elevation: 0,
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
