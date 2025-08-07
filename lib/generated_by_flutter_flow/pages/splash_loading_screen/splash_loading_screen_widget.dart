import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'splash_loading_screen_model.dart';
export 'splash_loading_screen_model.dart';

class SplashLoadingScreenWidget extends StatefulWidget {
  const SplashLoadingScreenWidget({super.key});

  static String routeName = 'SplashLoadingScreen';
  static String routePath = '/splash-loading';

  @override
  State<SplashLoadingScreenWidget> createState() =>
      _SplashLoadingScreenWidgetState();
}

class _SplashLoadingScreenWidgetState extends State<SplashLoadingScreenWidget> {
  late SplashLoadingScreenModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SplashLoadingScreenModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await actions.movePage(
        context,
        '/account-select',
        1500,
        Unit.MilliSecond,
      );
    });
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
          child: Align(
            alignment: AlignmentDirectional(0, 0),
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
              ),
              child: Align(
                alignment: AlignmentDirectional(0, 0),
                child: custom_widgets.LoadingIndicator(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
