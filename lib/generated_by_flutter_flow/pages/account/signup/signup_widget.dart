import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/generated_by_flutter_flow/components/orange_button/orange_button_widget.dart';
import '/generated_by_flutter_flow/components/white_button/white_button_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
as smooth_page_indicator;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'signup_model.dart';
export 'signup_model.dart';

class SignupWidget extends StatefulWidget {
  const SignupWidget({super.key});

  static String routeName = 'signup';
  static String routePath = '/signup';

  @override
  State<SignupWidget> createState() => _SignupWidgetState();
}

class _SignupWidgetState extends State<SignupWidget> {
  late SignupModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SignupModel());

    _model.textController1 ??= TextEditingController();
    _model.textFieldFocusNode1 ??= FocusNode();

    _model.textController2 ??= TextEditingController();
    _model.textFieldFocusNode2 ??= FocusNode();

    _model.textController3 ??= TextEditingController();
    _model.textFieldFocusNode3 ??= FocusNode();

    _model.textController4 ??= TextEditingController();
    _model.textFieldFocusNode4 ??= FocusNode();

    _model.textController5 ??= TextEditingController();
    _model.textFieldFocusNode5 ??= FocusNode();

    _model.textController6 ??= TextEditingController();
    _model.textFieldFocusNode6 ??= FocusNode();

    _model.textController7 ??= TextEditingController();
    _model.textFieldFocusNode7 ??= FocusNode();

    _model.textController8 ??= TextEditingController();
    _model.textFieldFocusNode8 ??= FocusNode();

    _model.textController9 ??= TextEditingController();
    _model.textFieldFocusNode9 ??= FocusNode();

    _model.textController10 ??= TextEditingController();
    _model.textFieldFocusNode10 ??= FocusNode();

    _model.textController11 ??= TextEditingController();
    _model.textFieldFocusNode11 ??= FocusNode();
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: () async {
          if (_model.pageViewController!.hasClients && _model.pageViewController!.page! > 0) {
            _model.pageViewController!.previousPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.ease,
            );
            return false;
          }
          return true;
        },
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
            body: SafeArea(
              top: true,
              child: Container(
                width: double.infinity,
                height: double.infinity,
                child: Stack(
                  children: [
                    PageView(
                      physics: const NeverScrollableScrollPhysics(),
                      controller: _model.pageViewController ??=
                          PageController(initialPage: 0),
                      scrollDirection: Axis.horizontal,
                      children: [
                        Container(
                          width: double.infinity,
                          height: double.infinity,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).secondaryBackground,
                          ),
                          child: Stack(
                            children: [
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                ),
                                child: Padding(
                                  padding:
                                  EdgeInsetsDirectional.fromSTEB(49, 46, 0, 0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '서비스 이용동의',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                          font: GoogleFonts.roboto(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .blackTitle,
                                          fontSize: 27,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                          FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .fontStyle,
                                        ),
                                      ),
                                      Text(
                                        '서비스 이용을 위해 약관에 동의해주세요.',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                          font: GoogleFonts.roboto(
                                            fontWeight:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontWeight,
                                            fontStyle:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .grayText,
                                          fontSize: 18,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                          FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .fontWeight,
                                          fontStyle:
                                          FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .fontStyle,
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0, 62, 45, 0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Theme(
                                              data: ThemeData(
                                                checkboxTheme: CheckboxThemeData(
                                                  visualDensity:
                                                  VisualDensity.compact,
                                                  materialTapTargetSize:
                                                  MaterialTapTargetSize
                                                      .shrinkWrap,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                    BorderRadius.circular(4),
                                                  ),
                                                ),
                                                unselectedWidgetColor:
                                                FlutterFlowTheme.of(context)
                                                    .alternate,
                                              ),
                                              child: Checkbox(
                                                value: _model.checkboxValue1 ??=
                                                false,
                                                onChanged: (newValue) async {
                                                  safeSetState(() => _model
                                                      .checkboxValue1 = newValue!);
                                                  if (newValue!) {
                                                    safeSetState(() {
                                                      _model.checkboxValue2 = true;
                                                    });
                                                    safeSetState(() {
                                                      _model.checkboxValue3 = true;
                                                    });
                                                    safeSetState(() {
                                                      _model.checkboxValue4 = true;
                                                    });
                                                  } else {
                                                    safeSetState(() {
                                                      _model.checkboxValue2 = false;
                                                    });
                                                    safeSetState(() {
                                                      _model.checkboxValue3 = false;
                                                    });
                                                    safeSetState(() {
                                                      _model.checkboxValue4 = false;
                                                    });
                                                  }
                                                },
                                                side: (FlutterFlowTheme.of(context)
                                                    .alternate !=
                                                    null)
                                                    ? BorderSide(
                                                  width: 2,
                                                  color: FlutterFlowTheme.of(
                                                      context)
                                                      .alternate!,
                                                )
                                                    : null,
                                                activeColor:
                                                FlutterFlowTheme.of(context)
                                                    .orangePrimary,
                                                checkColor:
                                                FlutterFlowTheme.of(context)
                                                    .info,
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16, 0, 0, 0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    '전체 동의',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FontWeight.w600,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .blackTitle,
                                                      fontSize: 18,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FontWeight.w600,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                  Text(
                                                    '서비스 이용을 위해 아래 약관에 모두 동의합니다.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .secondaryText,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0, 20, 45, 20),
                                        child: Container(
                                          width: double.infinity,
                                          height: 1,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            border: Border.all(
                                              color: FlutterFlowTheme.of(context)
                                                  .graySub,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0, 0, 45, 0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Theme(
                                                  data: ThemeData(
                                                    checkboxTheme:
                                                    CheckboxThemeData(
                                                      visualDensity:
                                                      VisualDensity.compact,
                                                      materialTapTargetSize:
                                                      MaterialTapTargetSize
                                                          .shrinkWrap,
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            4),
                                                      ),
                                                    ),
                                                    unselectedWidgetColor:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                                  ),
                                                  child: Checkbox(
                                                    value: _model.checkboxValue2 ??=
                                                    false,
                                                    onChanged: (newValue) async {
                                                      safeSetState(() =>
                                                      _model.checkboxValue2 =
                                                      newValue!);
                                                    },
                                                    side: (FlutterFlowTheme.of(
                                                        context)
                                                        .alternate !=
                                                        null)
                                                        ? BorderSide(
                                                      width: 2,
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .alternate!,
                                                    )
                                                        : null,
                                                    activeColor:
                                                    FlutterFlowTheme.of(context)
                                                        .orangePrimary,
                                                    checkColor:
                                                    FlutterFlowTheme.of(context)
                                                        .info,
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(16, 0, 0, 0),
                                                  child: Text(
                                                    '개인정보 제공 동의 (필수)',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayText,
                                                      fontSize: 15,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Text(
                                              '보기',
                                              style: FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .override(
                                                font: GoogleFonts.roboto(
                                                  fontWeight:
                                                  FlutterFlowTheme.of(
                                                      context)
                                                      .bodyMedium
                                                      .fontWeight,
                                                  fontStyle:
                                                  FlutterFlowTheme.of(
                                                      context)
                                                      .bodyMedium
                                                      .fontStyle,
                                                ),
                                                color: Color(0xFFA9A7A7),
                                                fontSize: 12,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                                fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0, 0, 45, 0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Theme(
                                                  data: ThemeData(
                                                    checkboxTheme:
                                                    CheckboxThemeData(
                                                      visualDensity:
                                                      VisualDensity.compact,
                                                      materialTapTargetSize:
                                                      MaterialTapTargetSize
                                                          .shrinkWrap,
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            4),
                                                      ),
                                                    ),
                                                    unselectedWidgetColor:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                                  ),
                                                  child: Checkbox(
                                                    value: _model.checkboxValue3 ??=
                                                    false,
                                                    onChanged: (newValue) async {
                                                      safeSetState(() =>
                                                      _model.checkboxValue3 =
                                                      newValue!);
                                                    },
                                                    side: (FlutterFlowTheme.of(
                                                        context)
                                                        .alternate !=
                                                        null)
                                                        ? BorderSide(
                                                      width: 2,
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .alternate!,
                                                    )
                                                        : null,
                                                    activeColor:
                                                    FlutterFlowTheme.of(context)
                                                        .orangePrimary,
                                                    checkColor:
                                                    FlutterFlowTheme.of(context)
                                                        .info,
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(16, 0, 0, 0),
                                                  child: Text(
                                                    '보이스 알림 제공 동의 (필수)',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayText,
                                                      fontSize: 15,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Text(
                                              '보기',
                                              style: FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .override(
                                                font: GoogleFonts.roboto(
                                                  fontWeight:
                                                  FlutterFlowTheme.of(
                                                      context)
                                                      .bodyMedium
                                                      .fontWeight,
                                                  fontStyle:
                                                  FlutterFlowTheme.of(
                                                      context)
                                                      .bodyMedium
                                                      .fontStyle,
                                                ),
                                                color: Color(0xFFA9A7A7),
                                                fontSize: 12,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                                fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0, 0, 45, 0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Theme(
                                                  data: ThemeData(
                                                    checkboxTheme:
                                                    CheckboxThemeData(
                                                      visualDensity:
                                                      VisualDensity.compact,
                                                      materialTapTargetSize:
                                                      MaterialTapTargetSize
                                                          .shrinkWrap,
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            4),
                                                      ),
                                                    ),
                                                    unselectedWidgetColor:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                                  ),
                                                  child: Checkbox(
                                                    value: _model.checkboxValue4 ??=
                                                    false,
                                                    onChanged: (newValue) async {
                                                      safeSetState(() =>
                                                      _model.checkboxValue4 =
                                                      newValue!);
                                                    },
                                                    side: (FlutterFlowTheme.of(
                                                        context)
                                                        .alternate !=
                                                        null)
                                                        ? BorderSide(
                                                      width: 2,
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .alternate!,
                                                    )
                                                        : null,
                                                    activeColor:
                                                    FlutterFlowTheme.of(context)
                                                        .orangePrimary,
                                                    checkColor:
                                                    FlutterFlowTheme.of(context)
                                                        .info,
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(16, 0, 0, 0),
                                                  child: Text(
                                                    '백그라운드 작동 동의 (필수)',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayText,
                                                      fontSize: 15,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Text(
                                              '보기',
                                              style: FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .override(
                                                font: GoogleFonts.roboto(
                                                  fontWeight:
                                                  FlutterFlowTheme.of(
                                                      context)
                                                      .bodyMedium
                                                      .fontWeight,
                                                  fontStyle:
                                                  FlutterFlowTheme.of(
                                                      context)
                                                      .bodyMedium
                                                      .fontStyle,
                                                ),
                                                color: Color(0xFFA9A7A7),
                                                fontSize: 12,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                                fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Align(
                                alignment: AlignmentDirectional(0, 1),
                                child: Padding(
                                  padding:
                                  EdgeInsetsDirectional.fromSTEB(0, 0, 0, 54),
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                    ),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          37, 0, 37, 0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              await actions.movePage(
                                                context,
                                                '/login',
                                                0,
                                                Unit.None,
                                              );
                                            },
                                            child: wrapWithModel(
                                              model: _model.whiteButtonModel1,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: WhiteButtonWidget(),
                                            ),
                                          ),
                                          InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              if (_model.checkboxValue2! &&
                                                  _model.checkboxValue3! &&
                                                  _model.checkboxValue4!) {
                                                await _model.pageViewController
                                                    ?.nextPage(
                                                  duration:
                                                  Duration(milliseconds: 300),
                                                  curve: Curves.ease,
                                                );
                                              }
                                            },
                                            child: wrapWithModel(
                                              model: _model.orangeButtonModel1,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: OrangeButtonWidget(),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          height: double.infinity,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).secondaryBackground,
                          ),
                          child: Stack(
                            children: [
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                ),
                                child: Padding(
                                  padding:
                                  EdgeInsetsDirectional.fromSTEB(49, 46, 46, 0),
                                  child: SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '회원가입',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                            font: GoogleFonts.roboto(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .blackTitle,
                                            fontSize: 27,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontStyle,
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsetsDirectional.fromSTEB(
                                              0, 27, 0, 0),
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(0, 0, 0, 8),
                                                  child: Text(
                                                    '전화번호',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayText,
                                                      fontSize: 15,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ),
                                                Row(
                                                  mainAxisSize: MainAxisSize.max,
                                                  children: [
                                                    Expanded(
                                                      child: Padding(
                                                        padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                            0, 0, 5, 0),
                                                        child: Container(
                                                          width: double.infinity,
                                                          child: TextFormField(
                                                            controller: _model
                                                                .textController1,
                                                            focusNode: _model
                                                                .textFieldFocusNode1,
                                                            autofocus: false,
                                                            obscureText: false,
                                                            decoration:
                                                            InputDecoration(
                                                              isDense: true,
                                                              labelStyle:
                                                              FlutterFlowTheme.of(
                                                                  context)
                                                                  .labelMedium
                                                                  .override(
                                                                font: GoogleFonts
                                                                    .roboto(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                      context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                      context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                    context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                    context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                              hintText:
                                                              '입력 형식 : 010-1234-5678',
                                                              hintStyle:
                                                              FlutterFlowTheme.of(
                                                                  context)
                                                                  .labelMedium
                                                                  .override(
                                                                font: GoogleFonts
                                                                    .roboto(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                      context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                      context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                    context)
                                                                    .grayPrimary,
                                                                fontSize:
                                                                12,
                                                                letterSpacing:
                                                                0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                    context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                    context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                              enabledBorder:
                                                              OutlineInputBorder(
                                                                borderSide:
                                                                BorderSide(
                                                                  color: Color(
                                                                      0x00000000),
                                                                  width: 1,
                                                                ),
                                                                borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                    5),
                                                              ),
                                                              focusedBorder:
                                                              OutlineInputBorder(
                                                                borderSide:
                                                                BorderSide(
                                                                  color: Color(
                                                                      0x00000000),
                                                                  width: 1,
                                                                ),
                                                                borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                    5),
                                                              ),
                                                              errorBorder:
                                                              OutlineInputBorder(
                                                                borderSide:
                                                                BorderSide(
                                                                  color: FlutterFlowTheme
                                                                      .of(context)
                                                                      .error,
                                                                  width: 1,
                                                                ),
                                                                borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                    5),
                                                              ),
                                                              focusedErrorBorder:
                                                              OutlineInputBorder(
                                                                borderSide:
                                                                BorderSide(
                                                                  color: FlutterFlowTheme
                                                                      .of(context)
                                                                      .error,
                                                                  width: 1,
                                                                ),
                                                                borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                    5),
                                                              ),
                                                              filled: true,
                                                              fillColor:
                                                              FlutterFlowTheme.of(
                                                                  context)
                                                                  .grayInputField,
                                                            ),
                                                            style:
                                                            FlutterFlowTheme.of(
                                                                context)
                                                                .bodyMedium
                                                                .override(
                                                              font: GoogleFonts
                                                                  .roboto(
                                                                fontWeight: FlutterFlowTheme.of(
                                                                    context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                    context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                              letterSpacing:
                                                              0.0,
                                                              fontWeight: FlutterFlowTheme.of(
                                                                  context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                              fontStyle: FlutterFlowTheme.of(
                                                                  context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                            ),
                                                            cursorColor:
                                                            FlutterFlowTheme.of(
                                                                context)
                                                                .primaryText,
                                                            validator: _model
                                                                .textController1Validator
                                                                .asValidator(
                                                                context),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    FFButtonWidget(
                                                      onPressed: () async {
                                                        _model.sendResult =
                                                        await actions.sandSMS(
                                                          context,
                                                          _model
                                                              .textController1.text,
                                                        );

                                                        safeSetState(() {});
                                                      },
                                                      text: '인증번호 받기',
                                                      options: FFButtonOptions(
                                                        height: 45,
                                                        padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                            16, 0, 16, 0),
                                                        iconPadding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                            0, 0, 0, 0),
                                                        color: FlutterFlowTheme.of(
                                                            context)
                                                            .graySub,
                                                        textStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .titleSmall
                                                            .override(
                                                          font: GoogleFonts
                                                              .roboto(
                                                            fontWeight: FlutterFlowTheme.of(
                                                                context)
                                                                .titleSmall
                                                                .fontWeight,
                                                            fontStyle: FlutterFlowTheme.of(
                                                                context)
                                                                .titleSmall
                                                                .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                              .of(context)
                                                              .grayText,
                                                          fontSize: 12,
                                                          letterSpacing:
                                                          0.0,
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .titleSmall
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .titleSmall
                                                              .fontStyle,
                                                        ),
                                                        elevation: 0,
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                if (_model.sendResult ==
                                                    PhoneState.Send)
                                                  Text(
                                                    '입력하신 번호로 인증번호를 전송했어요.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsetsDirectional.fromSTEB(
                                              0, 27, 0, 0),
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(0, 0, 0, 8),
                                                  child: Text(
                                                    '인증번호',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayText,
                                                      fontSize: 15,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ),
                                                Row(
                                                  mainAxisSize: MainAxisSize.max,
                                                  children: [
                                                    Expanded(
                                                      child: Padding(
                                                        padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                            0, 0, 5, 0),
                                                        child: Container(
                                                          width: double.infinity,
                                                          child: TextFormField(
                                                            controller: _model
                                                                .textController2,
                                                            focusNode: _model
                                                                .textFieldFocusNode2,
                                                            autofocus: false,
                                                            obscureText: false,
                                                            decoration:
                                                            InputDecoration(
                                                              isDense: true,
                                                              labelStyle:
                                                              FlutterFlowTheme.of(
                                                                  context)
                                                                  .labelMedium
                                                                  .override(
                                                                font: GoogleFonts
                                                                    .roboto(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                      context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                      context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                    context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                    context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                              hintText:
                                                              '인증번호를 입력해주세요.',
                                                              hintStyle:
                                                              FlutterFlowTheme.of(
                                                                  context)
                                                                  .labelMedium
                                                                  .override(
                                                                font: GoogleFonts
                                                                    .roboto(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                      context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                      context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                    context)
                                                                    .grayPrimary,
                                                                fontSize:
                                                                12,
                                                                letterSpacing:
                                                                0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                    context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                    context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                              enabledBorder:
                                                              OutlineInputBorder(
                                                                borderSide:
                                                                BorderSide(
                                                                  color: Color(
                                                                      0x00000000),
                                                                  width: 1,
                                                                ),
                                                                borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                    5),
                                                              ),
                                                              focusedBorder:
                                                              OutlineInputBorder(
                                                                borderSide:
                                                                BorderSide(
                                                                  color: Color(
                                                                      0x00000000),
                                                                  width: 1,
                                                                ),
                                                                borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                    5),
                                                              ),
                                                              errorBorder:
                                                              OutlineInputBorder(
                                                                borderSide:
                                                                BorderSide(
                                                                  color: FlutterFlowTheme
                                                                      .of(context)
                                                                      .error,
                                                                  width: 1,
                                                                ),
                                                                borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                    5),
                                                              ),
                                                              focusedErrorBorder:
                                                              OutlineInputBorder(
                                                                borderSide:
                                                                BorderSide(
                                                                  color: FlutterFlowTheme
                                                                      .of(context)
                                                                      .error,
                                                                  width: 1,
                                                                ),
                                                                borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                    5),
                                                              ),
                                                              filled: true,
                                                              fillColor:
                                                              FlutterFlowTheme.of(
                                                                  context)
                                                                  .grayInputField,
                                                            ),
                                                            style:
                                                            FlutterFlowTheme.of(
                                                                context)
                                                                .bodyMedium
                                                                .override(
                                                              font: GoogleFonts
                                                                  .roboto(
                                                                fontWeight: FlutterFlowTheme.of(
                                                                    context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                    context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                              letterSpacing:
                                                              0.0,
                                                              fontWeight: FlutterFlowTheme.of(
                                                                  context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                              fontStyle: FlutterFlowTheme.of(
                                                                  context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                            ),
                                                            cursorColor:
                                                            FlutterFlowTheme.of(
                                                                context)
                                                                .primaryText,
                                                            validator: _model
                                                                .textController2Validator
                                                                .asValidator(
                                                                context),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    FFButtonWidget(
                                                      onPressed: () async {
                                                        if (_model.sendResult ==
                                                            PhoneState.Send) {
                                                          _model.codeResult =
                                                          await actions
                                                              .checkSMSCode(
                                                            context,
                                                            _model.textController2
                                                                .text,
                                                            _model.textController1
                                                                .text,
                                                          );
                                                        }

                                                        safeSetState(() {});
                                                      },
                                                      text: '확인',
                                                      options: FFButtonOptions(
                                                        height: 45,
                                                        padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                            16, 0, 16, 0),
                                                        iconPadding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                            0, 0, 0, 0),
                                                        color: FlutterFlowTheme.of(
                                                            context)
                                                            .graySub,
                                                        textStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .titleSmall
                                                            .override(
                                                          font: GoogleFonts
                                                              .roboto(
                                                            fontWeight: FlutterFlowTheme.of(
                                                                context)
                                                                .titleSmall
                                                                .fontWeight,
                                                            fontStyle: FlutterFlowTheme.of(
                                                                context)
                                                                .titleSmall
                                                                .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                              .of(context)
                                                              .grayText,
                                                          fontSize: 12,
                                                          letterSpacing:
                                                          0.0,
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .titleSmall
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .titleSmall
                                                              .fontStyle,
                                                        ),
                                                        elevation: 0,
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                if (_model.codeResult ==
                                                    PhoneState.Confirm)
                                                  Text(
                                                    '인증이 완료되었습니다.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Align(
                                alignment: AlignmentDirectional(0, 1),
                                child: Padding(
                                  padding:
                                  EdgeInsetsDirectional.fromSTEB(0, 0, 0, 54),
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                    ),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          37, 0, 37, 0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              await _model.pageViewController
                                                  ?.previousPage(
                                                duration:
                                                Duration(milliseconds: 300),
                                                curve: Curves.ease,
                                              );
                                            },
                                            child: wrapWithModel(
                                              model: _model.whiteButtonModel2,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: WhiteButtonWidget(),
                                            ),
                                          ),
                                          InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              if (_model.codeResult ==
                                                  PhoneState.Confirm) {
                                                await _model.pageViewController
                                                    ?.nextPage(
                                                  duration:
                                                  Duration(milliseconds: 300),
                                                  curve: Curves.ease,
                                                );
                                              }
                                            },
                                            child: wrapWithModel(
                                              model: _model.orangeButtonModel2,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: OrangeButtonWidget(),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          height: double.infinity,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).secondaryBackground,
                          ),
                          child: Stack(
                            children: [
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                ),
                                child: Padding(
                                  padding:
                                  EdgeInsetsDirectional.fromSTEB(44, 46, 45, 0),
                                  child: SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '회원가입',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                            font: GoogleFonts.roboto(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .blackTitle,
                                            fontSize: 27,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontStyle,
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsetsDirectional.fromSTEB(
                                              0, 27, 0, 0),
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(0, 0, 0, 8),
                                                  child: Text(
                                                    '아이디',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayText,
                                                      fontSize: 15,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ),
                                                Row(
                                                  mainAxisSize: MainAxisSize.max,
                                                  children: [
                                                    Expanded(
                                                      child: Padding(
                                                        padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                            0, 0, 5, 0),
                                                        child: Container(
                                                          width: double.infinity,
                                                          child: TextFormField(
                                                            controller: _model
                                                                .textController3,
                                                            focusNode: _model
                                                                .textFieldFocusNode3,
                                                            autofocus: false,
                                                            obscureText: false,
                                                            decoration:
                                                            InputDecoration(
                                                              isDense: true,
                                                              labelStyle:
                                                              FlutterFlowTheme.of(
                                                                  context)
                                                                  .labelMedium
                                                                  .override(
                                                                font: GoogleFonts
                                                                    .roboto(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                      context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                      context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                    context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                    context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                              hintText:
                                                              '아이디를 입력해주세요.',
                                                              hintStyle:
                                                              FlutterFlowTheme.of(
                                                                  context)
                                                                  .labelMedium
                                                                  .override(
                                                                font: GoogleFonts
                                                                    .roboto(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                      context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                      context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                    context)
                                                                    .grayPrimary,
                                                                fontSize:
                                                                12,
                                                                letterSpacing:
                                                                0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                    context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                    context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                              enabledBorder:
                                                              OutlineInputBorder(
                                                                borderSide:
                                                                BorderSide(
                                                                  color: Color(
                                                                      0x00000000),
                                                                  width: 1,
                                                                ),
                                                                borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                    5),
                                                              ),
                                                              focusedBorder:
                                                              OutlineInputBorder(
                                                                borderSide:
                                                                BorderSide(
                                                                  color: Color(
                                                                      0x00000000),
                                                                  width: 1,
                                                                ),
                                                                borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                    5),
                                                              ),
                                                              errorBorder:
                                                              OutlineInputBorder(
                                                                borderSide:
                                                                BorderSide(
                                                                  color: FlutterFlowTheme
                                                                      .of(context)
                                                                      .error,
                                                                  width: 1,
                                                                ),
                                                                borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                    5),
                                                              ),
                                                              focusedErrorBorder:
                                                              OutlineInputBorder(
                                                                borderSide:
                                                                BorderSide(
                                                                  color: FlutterFlowTheme
                                                                      .of(context)
                                                                      .error,
                                                                  width: 1,
                                                                ),
                                                                borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                    5),
                                                              ),
                                                              filled: true,
                                                              fillColor:
                                                              FlutterFlowTheme.of(
                                                                  context)
                                                                  .grayInputField,
                                                            ),
                                                            style:
                                                            FlutterFlowTheme.of(
                                                                context)
                                                                .bodyMedium
                                                                .override(
                                                              font: GoogleFonts
                                                                  .roboto(
                                                                fontWeight: FlutterFlowTheme.of(
                                                                    context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                    context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                              letterSpacing:
                                                              0.0,
                                                              fontWeight: FlutterFlowTheme.of(
                                                                  context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                              fontStyle: FlutterFlowTheme.of(
                                                                  context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                            ),
                                                            cursorColor:
                                                            FlutterFlowTheme.of(
                                                                context)
                                                                .primaryText,
                                                            validator: _model
                                                                .textController3Validator
                                                                .asValidator(
                                                                context),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    FFButtonWidget(
                                                      onPressed: () async {
                                                        _model.idResult =
                                                        await actions
                                                            .checkIdDuplication(
                                                          context,
                                                          _model
                                                              .textController3.text,
                                                        );
                                                        _model.idState =
                                                            _model.idResult;
                                                        _model.signup3State =
                                                            Signup3State.Id;
                                                        safeSetState(() {});

                                                        safeSetState(() {});
                                                      },
                                                      text: '중복확인',
                                                      options: FFButtonOptions(
                                                        height: 45,
                                                        padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                            16, 0, 16, 0),
                                                        iconPadding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                            0, 0, 0, 0),
                                                        color: FlutterFlowTheme.of(
                                                            context)
                                                            .graySub,
                                                        textStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .titleSmall
                                                            .override(
                                                          font: GoogleFonts
                                                              .roboto(
                                                            fontWeight: FlutterFlowTheme.of(
                                                                context)
                                                                .titleSmall
                                                                .fontWeight,
                                                            fontStyle: FlutterFlowTheme.of(
                                                                context)
                                                                .titleSmall
                                                                .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                              .of(context)
                                                              .grayText,
                                                          fontSize: 12,
                                                          letterSpacing:
                                                          0.0,
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .titleSmall
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .titleSmall
                                                              .fontStyle,
                                                        ),
                                                        elevation: 0,
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                if ((_model.idState ==
                                                    IdCheckState.Empty) &&
                                                    (_model.signup3State ==
                                                        Signup3State.Id))
                                                  Text(
                                                    '아이디를 입력해주세요.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                if ((_model.idState ==
                                                    IdCheckState.Duplication) &&
                                                    (_model.signup3State ==
                                                        Signup3State.Id))
                                                  Text(
                                                    '중복 확인 버튼을 눌러주세요.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                if ((_model.idState ==
                                                    IdCheckState
                                                        .DuplicationCheck) &&
                                                    (_model.signup3State ==
                                                        Signup3State.Id))
                                                  Text(
                                                    '이미 사용 중인 아이디입니다. 다른 아이디를 입력해주세요.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                if ((_model.idState ==
                                                    IdCheckState.Special) &&
                                                    (_model.signup3State ==
                                                        Signup3State.Id))
                                                  Text(
                                                    '아이디에 특수문자와 띄어쓰기는 사용할 수 없습니다.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                if ((_model.idState ==
                                                    IdCheckState.Length) &&
                                                    (_model.signup3State ==
                                                        Signup3State.Id))
                                                  Text(
                                                    '아이디는 2자 이상 16자 이하로 입력해주세요.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsetsDirectional.fromSTEB(
                                              0, 27, 0, 0),
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(0, 0, 0, 8),
                                                  child: Text(
                                                    '비밀번호',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayText,
                                                      fontSize: 15,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  child: TextFormField(
                                                    controller:
                                                    _model.textController4,
                                                    focusNode:
                                                    _model.textFieldFocusNode4,
                                                    autofocus: false,
                                                    obscureText:
                                                    !_model.passwordVisibility1,
                                                    decoration: InputDecoration(
                                                      isDense: true,
                                                      labelStyle: FlutterFlowTheme
                                                          .of(context)
                                                          .labelMedium
                                                          .override(
                                                        font:
                                                        GoogleFonts.roboto(
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontStyle,
                                                      ),
                                                      hintText: '비밀번호를 입력해주세요.',
                                                      hintStyle: FlutterFlowTheme
                                                          .of(context)
                                                          .labelMedium
                                                          .override(
                                                        font:
                                                        GoogleFonts.roboto(
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontStyle,
                                                        ),
                                                        color:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .grayPrimary,
                                                        fontSize: 12,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontStyle,
                                                      ),
                                                      enabledBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Color(0x00000000),
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      focusedBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Color(0x00000000),
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      errorBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .error,
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      focusedErrorBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .error,
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      filled: true,
                                                      fillColor:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayInputField,
                                                      suffixIcon: InkWell(
                                                        onTap: () => safeSetState(
                                                              () => _model
                                                              .passwordVisibility1 =
                                                          !_model
                                                              .passwordVisibility1,
                                                        ),
                                                        focusNode: FocusNode(
                                                            skipTraversal: true),
                                                        child: Icon(
                                                          _model.passwordVisibility1
                                                              ? Icons
                                                              .visibility_outlined
                                                              : Icons
                                                              .visibility_off_outlined,
                                                          size: 22,
                                                        ),
                                                      ),
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                    cursorColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                    validator: _model
                                                        .textController4Validator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                                Text(
                                                  '8자 이상, 영문 대·소문자, 숫자, 특수문자(!@#\$%^&* 등) 포함',
                                                  style: FlutterFlowTheme.of(
                                                      context)
                                                      .bodyMedium
                                                      .override(
                                                    font: GoogleFonts.roboto(
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                        context)
                                                        .grayText,
                                                    fontSize: 11,
                                                    letterSpacing: 0.0,
                                                    fontWeight:
                                                    FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                    fontStyle:
                                                    FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .fontStyle,
                                                  ),
                                                ),
                                                if ((_model.passwordState ==
                                                    PasswordCheckState.Empty) &&
                                                    (_model.signup3State ==
                                                        Signup3State.Password))
                                                  Text(
                                                    '비밀번호를 입력해주세요.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                if ((_model.passwordState ==
                                                    PasswordCheckState
                                                        .SameId) &&
                                                    (_model.signup3State ==
                                                        Signup3State.Password))
                                                  Text(
                                                    '아이디와 비밀번호를 다르게 설정해주세요.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                if ((_model.passwordState ==
                                                    PasswordCheckState
                                                        .NotSameType) &&
                                                    (_model.signup3State ==
                                                        Signup3State.Password))
                                                  Text(
                                                    '비밀번호가 형식에 맞지 않습니다. 다시 입력해주세요.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsetsDirectional.fromSTEB(
                                              0, 27, 0, 0),
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(0, 0, 0, 8),
                                                  child: Text(
                                                    '비밀번호 확인',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayText,
                                                      fontSize: 15,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  child: TextFormField(
                                                    controller:
                                                    _model.textController5,
                                                    focusNode:
                                                    _model.textFieldFocusNode5,
                                                    autofocus: false,
                                                    obscureText:
                                                    !_model.passwordVisibility2,
                                                    decoration: InputDecoration(
                                                      isDense: true,
                                                      labelStyle: FlutterFlowTheme
                                                          .of(context)
                                                          .labelMedium
                                                          .override(
                                                        font:
                                                        GoogleFonts.roboto(
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontStyle,
                                                      ),
                                                      hintText:
                                                      '비밀번호를 다시 한 번 입력해주세요.',
                                                      hintStyle: FlutterFlowTheme
                                                          .of(context)
                                                          .labelMedium
                                                          .override(
                                                        font:
                                                        GoogleFonts.roboto(
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontStyle,
                                                        ),
                                                        color:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .grayPrimary,
                                                        fontSize: 12,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontStyle,
                                                      ),
                                                      enabledBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Color(0x00000000),
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      focusedBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Color(0x00000000),
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      errorBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .error,
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      focusedErrorBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .error,
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      filled: true,
                                                      fillColor:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayInputField,
                                                      suffixIcon: InkWell(
                                                        onTap: () => safeSetState(
                                                              () => _model
                                                              .passwordVisibility2 =
                                                          !_model
                                                              .passwordVisibility2,
                                                        ),
                                                        focusNode: FocusNode(
                                                            skipTraversal: true),
                                                        child: Icon(
                                                          _model.passwordVisibility2
                                                              ? Icons
                                                              .visibility_outlined
                                                              : Icons
                                                              .visibility_off_outlined,
                                                          size: 22,
                                                        ),
                                                      ),
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                    cursorColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                    validator: _model
                                                        .textController5Validator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                                if ((_model.passwordCheckState ==
                                                    PasswordCheckState.Empty) &&
                                                    (_model.signup3State ==
                                                        Signup3State.PasswordCheck))
                                                  Text(
                                                    '비밀번호를 입력해주세요.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                if ((_model.passwordCheckState ==
                                                    PasswordCheckState
                                                        .NotSame) &&
                                                    (_model.signup3State ==
                                                        Signup3State.PasswordCheck))
                                                  Text(
                                                    '비밀번호가 일치하지 않습니다.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsetsDirectional.fromSTEB(
                                              0, 27, 0, 0),
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(0, 0, 0, 8),
                                                  child: Text(
                                                    '성함',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayText,
                                                      fontSize: 15,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  child: TextFormField(
                                                    controller:
                                                    _model.textController6,
                                                    focusNode:
                                                    _model.textFieldFocusNode6,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      isDense: true,
                                                      labelStyle: FlutterFlowTheme
                                                          .of(context)
                                                          .labelMedium
                                                          .override(
                                                        font:
                                                        GoogleFonts.roboto(
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontStyle,
                                                      ),
                                                      hintText: '성함을 입력해주세요.',
                                                      hintStyle: FlutterFlowTheme
                                                          .of(context)
                                                          .labelMedium
                                                          .override(
                                                        font:
                                                        GoogleFonts.roboto(
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontStyle,
                                                        ),
                                                        color:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .grayPrimary,
                                                        fontSize: 12,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontStyle,
                                                      ),
                                                      enabledBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Color(0x00000000),
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      focusedBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Color(0x00000000),
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      errorBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .error,
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      focusedErrorBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .error,
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      filled: true,
                                                      fillColor:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayInputField,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                    cursorColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                    validator: _model
                                                        .textController6Validator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                                if ((_model.name == false) &&
                                                    (_model.signup3State ==
                                                        Signup3State.Name))
                                                  Text(
                                                    '성함을 입력해주세요.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Align(
                                alignment: AlignmentDirectional(0, 1),
                                child: Padding(
                                  padding:
                                  EdgeInsetsDirectional.fromSTEB(0, 0, 0, 54),
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                    ),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          37, 0, 37, 0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              await _model.pageViewController
                                                  ?.previousPage(
                                                duration:
                                                Duration(milliseconds: 300),
                                                curve: Curves.ease,
                                              );
                                            },
                                            child: wrapWithModel(
                                              model: _model.whiteButtonModel3,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: WhiteButtonWidget(),
                                            ),
                                          ),
                                          InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              if (_model.idState ==
                                                  IdCheckState.Confirm) {
                                                if (_model.textController4.text !=
                                                    null &&
                                                    _model.textController4.text !=
                                                        '') {
                                                  if (_model.textController3.text !=
                                                      _model.textController4.text) {
                                                    _model.signupThridCheckResult =
                                                    await actions
                                                        .signupThirdCheck(
                                                      context,
                                                      _model.textController3.text,
                                                      _model.textController4.text,
                                                      _model.textController5.text,
                                                      _model.textController6.text,
                                                    );
                                                    if (_model
                                                        .signupThridCheckResult
                                                        ?.password !=
                                                        PasswordCheckState
                                                            .NotSameType) {
                                                      if (_model
                                                          .signupThridCheckResult
                                                          ?.passwordCheck !=
                                                          PasswordCheckState
                                                              .Empty) {
                                                        if (_model
                                                            .signupThridCheckResult
                                                            ?.passwordCheck !=
                                                            PasswordCheckState
                                                                .NotSame) {
                                                          if (_model
                                                              .signupThridCheckResult
                                                              ?.name ==
                                                              true) {
                                                            if (_model
                                                                .signupThridCheckResult
                                                                ?.success ==
                                                                true) {
                                                              await _model
                                                                  .pageViewController
                                                                  ?.nextPage(
                                                                duration: Duration(
                                                                    milliseconds:
                                                                    300),
                                                                curve: Curves.ease,
                                                              );
                                                              _model.signup3State =
                                                                  Signup3State
                                                                      .Confirm;
                                                              safeSetState(() {});
                                                            }
                                                          } else {
                                                            _model.signup3State =
                                                                Signup3State.Name;
                                                            _model.name = false;
                                                            safeSetState(() {});
                                                          }
                                                        } else {
                                                          _model.signup3State =
                                                              Signup3State
                                                                  .PasswordCheck;
                                                          _model.passwordCheckState =
                                                              PasswordCheckState
                                                                  .NotSame;
                                                          safeSetState(() {});
                                                        }
                                                      } else {
                                                        _model.signup3State =
                                                            Signup3State
                                                                .PasswordCheck;
                                                        _model.passwordCheckState =
                                                            PasswordCheckState
                                                                .Empty;
                                                        safeSetState(() {});
                                                      }
                                                    } else {
                                                      _model.signup3State =
                                                          Signup3State.Password;
                                                      _model.passwordState =
                                                          PasswordCheckState
                                                              .NotSameType;
                                                      safeSetState(() {});
                                                    }
                                                  } else {
                                                    _model.passwordState =
                                                        PasswordCheckState.SameId;
                                                    _model.signup3State =
                                                        Signup3State.Password;
                                                    safeSetState(() {});
                                                  }
                                                } else {
                                                  _model.signup3State =
                                                      Signup3State.Password;
                                                  _model.passwordState =
                                                      PasswordCheckState.Empty;
                                                  safeSetState(() {});
                                                }
                                              } else {
                                                _model.idState =
                                                    IdCheckState.Duplication;
                                                _model.signup3State =
                                                    Signup3State.Id;
                                                safeSetState(() {});
                                              }

                                              safeSetState(() {});
                                            },
                                            child: wrapWithModel(
                                              model: _model.orangeButtonModel3,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: OrangeButtonWidget(),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          height: double.infinity,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).secondaryBackground,
                          ),
                          child: Stack(
                            children: [
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                ),
                                child: Padding(
                                  padding:
                                  EdgeInsetsDirectional.fromSTEB(49, 46, 46, 0),
                                  child: SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '어르신 개인 정보 입력',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                            font: GoogleFonts.roboto(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .blackTitle,
                                            fontSize: 27,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontStyle,
                                          ),
                                        ),
                                        Text(
                                          '어르신의 개인정보를 입력해주세요.',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                            font: GoogleFonts.roboto(
                                              fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                              fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .grayText,
                                            fontSize: 18,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontWeight,
                                            fontStyle:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontStyle,
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsetsDirectional.fromSTEB(
                                              0, 27, 0, 0),
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(0, 0, 0, 8),
                                                  child: Text(
                                                    '성함',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayText,
                                                      fontSize: 15,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  child: TextFormField(
                                                    controller:
                                                    _model.textController7,
                                                    focusNode:
                                                    _model.textFieldFocusNode7,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      isDense: true,
                                                      labelStyle: FlutterFlowTheme
                                                          .of(context)
                                                          .labelMedium
                                                          .override(
                                                        font:
                                                        GoogleFonts.roboto(
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontStyle,
                                                      ),
                                                      hintText: '성함을 입력해주세요.',
                                                      hintStyle: FlutterFlowTheme
                                                          .of(context)
                                                          .labelMedium
                                                          .override(
                                                        font:
                                                        GoogleFonts.roboto(
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontStyle,
                                                        ),
                                                        color:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .grayPrimary,
                                                        fontSize: 12,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontStyle,
                                                      ),
                                                      enabledBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Color(0x00000000),
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      focusedBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Color(0x00000000),
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      errorBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .error,
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      focusedErrorBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .error,
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      filled: true,
                                                      fillColor:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayInputField,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                    cursorColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                    validator: _model
                                                        .textController7Validator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                                if (_model.signupForthCheckResult
                                                    ?.name ==
                                                    false)
                                                  Text(
                                                    '성함을 입력해주세요.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsetsDirectional.fromSTEB(
                                              0, 27, 0, 0),
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(0, 0, 0, 8),
                                                  child: Text(
                                                    '연령',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayText,
                                                      fontSize: 15,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  child: TextFormField(
                                                    controller:
                                                    _model.textController8,
                                                    focusNode:
                                                    _model.textFieldFocusNode8,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      isDense: true,
                                                      labelStyle: FlutterFlowTheme
                                                          .of(context)
                                                          .labelMedium
                                                          .override(
                                                        font:
                                                        GoogleFonts.roboto(
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontStyle,
                                                      ),
                                                      hintText: '연령을 입력해주세요.',
                                                      hintStyle: FlutterFlowTheme
                                                          .of(context)
                                                          .labelMedium
                                                          .override(
                                                        font:
                                                        GoogleFonts.roboto(
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontStyle,
                                                        ),
                                                        color:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .grayPrimary,
                                                        fontSize: 12,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontStyle,
                                                      ),
                                                      enabledBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Color(0x00000000),
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      focusedBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Color(0x00000000),
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      errorBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .error,
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      focusedErrorBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .error,
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      filled: true,
                                                      fillColor:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayInputField,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                    keyboardType:
                                                    TextInputType.number,
                                                    cursorColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                    validator: _model
                                                        .textController8Validator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                                if (_model.signupForthCheckResult
                                                    ?.age ==
                                                    false)
                                                  Text(
                                                    '연령을 선택해주세요.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsetsDirectional.fromSTEB(
                                              0, 27, 0, 0),
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(0, 0, 0, 8),
                                                  child: Text(
                                                    '보호자와 노약자의 관계',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayText,
                                                      fontSize: 15,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  child: TextFormField(
                                                    controller:
                                                    _model.textController9,
                                                    focusNode:
                                                    _model.textFieldFocusNode9,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      isDense: true,
                                                      labelStyle: FlutterFlowTheme
                                                          .of(context)
                                                          .labelMedium
                                                          .override(
                                                        font:
                                                        GoogleFonts.roboto(
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontStyle,
                                                      ),
                                                      hintText: '관계를 선택해주세요.',
                                                      hintStyle: FlutterFlowTheme
                                                          .of(context)
                                                          .labelMedium
                                                          .override(
                                                        font:
                                                        GoogleFonts.roboto(
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontStyle,
                                                        ),
                                                        color:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .grayPrimary,
                                                        fontSize: 12,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontStyle,
                                                      ),
                                                      enabledBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Color(0x00000000),
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      focusedBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Color(0x00000000),
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      errorBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .error,
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      focusedErrorBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .error,
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      filled: true,
                                                      fillColor:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayInputField,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                    cursorColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                    validator: _model
                                                        .textController9Validator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                                if (_model.signupForthCheckResult
                                                    ?.relation ==
                                                    false)
                                                  Text(
                                                    '관계를 선택해주세요.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsetsDirectional.fromSTEB(
                                              0, 27, 0, 0),
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(0, 0, 0, 8),
                                                  child: Text(
                                                    '전화번호',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayText,
                                                      fontSize: 15,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  child: TextFormField(
                                                    controller:
                                                    _model.textController10,
                                                    focusNode:
                                                    _model.textFieldFocusNode10,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      isDense: true,
                                                      labelStyle: FlutterFlowTheme
                                                          .of(context)
                                                          .labelMedium
                                                          .override(
                                                        font:
                                                        GoogleFonts.roboto(
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontStyle,
                                                      ),
                                                      hintText:
                                                      '입력 형식 : 010-1234-5678',
                                                      hintStyle: FlutterFlowTheme
                                                          .of(context)
                                                          .labelMedium
                                                          .override(
                                                        font:
                                                        GoogleFonts.roboto(
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontStyle,
                                                        ),
                                                        color:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .grayPrimary,
                                                        fontSize: 12,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontStyle,
                                                      ),
                                                      enabledBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Color(0x00000000),
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      focusedBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Color(0x00000000),
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      errorBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .error,
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      focusedErrorBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .error,
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      filled: true,
                                                      fillColor:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayInputField,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                    cursorColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                    validator: _model
                                                        .textController10Validator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                                if (_model.signupForthCheckResult
                                                    ?.phone ==
                                                    false)
                                                  Text(
                                                    '전화번호를 입력해주세요.',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontSize: 12,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Align(
                                alignment: AlignmentDirectional(0, 1),
                                child: Padding(
                                  padding:
                                  EdgeInsetsDirectional.fromSTEB(0, 0, 0, 54),
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                    ),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          37, 0, 37, 0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              await _model.pageViewController
                                                  ?.previousPage(
                                                duration:
                                                Duration(milliseconds: 300),
                                                curve: Curves.ease,
                                              );
                                            },
                                            child: wrapWithModel(
                                              model: _model.whiteButtonModel4,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: WhiteButtonWidget(),
                                            ),
                                          ),
                                          InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              _model.signupForthCheckResult =
                                              await actions.signupForthCheck(
                                                context,
                                                _model.textController7.text,
                                                int.tryParse(
                                                    _model.textController8.text),
                                                _model.textController9.text,
                                                _model.textController10.text,
                                              );
                                              if (_model.signupForthCheckResult
                                                  ?.success ==
                                                  true) {
                                                await _model.pageViewController
                                                    ?.nextPage(
                                                  duration:
                                                  Duration(milliseconds: 300),
                                                  curve: Curves.ease,
                                                );
                                              } else {
                                                safeSetState(() {});
                                              }

                                              safeSetState(() {});
                                            },
                                            child: wrapWithModel(
                                              model: _model.orangeButtonModel4,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: OrangeButtonWidget(),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          height: double.infinity,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).secondaryBackground,
                          ),
                          child: Stack(
                            children: [
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                ),
                                child: Padding(
                                  padding:
                                  EdgeInsetsDirectional.fromSTEB(49, 46, 46, 0),
                                  child: SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '알림 방식 설정',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                            font: GoogleFonts.roboto(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .blackTitle,
                                            fontSize: 27,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontStyle,
                                          ),
                                        ),
                                        Text(
                                          '응답 누락 횟수가 초과하면 어르신의 안전  확인을 위하여 보호자에게 긴급 상황 알림을 전송하게 됩니다.',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                            font: GoogleFonts.roboto(
                                              fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                              fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .grayText,
                                            fontSize: 16,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontWeight,
                                            fontStyle:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontStyle,
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsetsDirectional.fromSTEB(
                                              0, 27, 0, 0),
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(0, 0, 0, 8),
                                                  child: Text(
                                                    '응답 누락 허용 횟수 입력',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayText,
                                                      fontSize: 15,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  child: TextFormField(
                                                    controller:
                                                    _model.textController11,
                                                    focusNode:
                                                    _model.textFieldFocusNode11,
                                                    autofocus: false,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      isDense: true,
                                                      labelStyle: FlutterFlowTheme
                                                          .of(context)
                                                          .labelMedium
                                                          .override(
                                                        font:
                                                        GoogleFonts.roboto(
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontStyle,
                                                      ),
                                                      hintText:
                                                      '횟수 입력하기(1회, 2회, 3회 ... )',
                                                      hintStyle: FlutterFlowTheme
                                                          .of(context)
                                                          .labelMedium
                                                          .override(
                                                        font:
                                                        GoogleFonts.roboto(
                                                          fontWeight:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontWeight,
                                                          fontStyle:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .labelMedium
                                                              .fontStyle,
                                                        ),
                                                        color:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .grayPrimary,
                                                        fontSize: 12,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .labelMedium
                                                            .fontStyle,
                                                      ),
                                                      enabledBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Color(0x00000000),
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      focusedBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: Color(0x00000000),
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      errorBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .error,
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      focusedErrorBorder:
                                                      OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color:
                                                          FlutterFlowTheme.of(
                                                              context)
                                                              .error,
                                                          width: 1,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                      ),
                                                      filled: true,
                                                      fillColor:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayInputField,
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                    cursorColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                    validator: _model
                                                        .textController11Validator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsetsDirectional.fromSTEB(
                                              0, 27, 0, 0),
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: FlutterFlowTheme.of(context)
                                                  .secondaryBackground,
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(0, 0, 0, 8),
                                                  child: Text(
                                                    '미응답 시 재알림 간격',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts.roboto(
                                                        fontWeight:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .grayText,
                                                      fontSize: 15,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  ),
                                                ),
                                                FlutterFlowRadioButton(
                                                  options: ['30분', '1시간'].toList(),
                                                  onChanged: (val) =>
                                                      safeSetState(() {}),
                                                  controller: _model
                                                      .radioButtonValueController ??=
                                                      FormFieldController<String>(
                                                          null),
                                                  optionHeight: 32,
                                                  optionWidth: 100,
                                                  textStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .override(
                                                    font:
                                                    GoogleFonts.roboto(
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .labelMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .labelMedium
                                                          .fontStyle,
                                                    ),
                                                    letterSpacing: 0.0,
                                                    fontWeight:
                                                    FlutterFlowTheme.of(
                                                        context)
                                                        .labelMedium
                                                        .fontWeight,
                                                    fontStyle:
                                                    FlutterFlowTheme.of(
                                                        context)
                                                        .labelMedium
                                                        .fontStyle,
                                                  ),
                                                  selectedTextStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                    font:
                                                    GoogleFonts.roboto(
                                                      fontWeight:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                    letterSpacing: 0.0,
                                                    fontWeight:
                                                    FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                    fontStyle:
                                                    FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .fontStyle,
                                                  ),
                                                  buttonPosition:
                                                  RadioButtonPosition.left,
                                                  direction: Axis.horizontal,
                                                  radioButtonColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                                  inactiveRadioButtonColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                                  toggleable: false,
                                                  horizontalAlignment:
                                                  WrapAlignment.start,
                                                  verticalAlignment:
                                                  WrapCrossAlignment.start,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Align(
                                alignment: AlignmentDirectional(0, 1),
                                child: Padding(
                                  padding:
                                  EdgeInsetsDirectional.fromSTEB(0, 0, 0, 54),
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                    ),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          37, 0, 37, 0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              await _model.pageViewController
                                                  ?.previousPage(
                                                duration:
                                                Duration(milliseconds: 300),
                                                curve: Curves.ease,
                                              );
                                            },
                                            child: wrapWithModel(
                                              model: _model.whiteButtonModel5,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: WhiteButtonWidget(),
                                            ),
                                          ),
                                          InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              if (_model.textController11.text !=
                                                  null &&
                                                  _model.textController11.text !=
                                                      '') {
                                                _model.signupResult =
                                                await actions.signup(
                                                  context,
                                                  _model.textController3.text,
                                                  _model.textController4.text,
                                                  _model.textController1.text,
                                                  _model.textController6.text,
                                                  _model.textController10.text,
                                                  _model.textController7.text,
                                                  _model.textController8.text,
                                                  _model.textController9.text,
                                                  _model.radioButtonValue!,
                                                  _model.textController11.text,
                                                  _model.checkboxValue2!,
                                                  _model.checkboxValue3!,
                                                  _model.checkboxValue4!,
                                                );
                                              }
                                              if (_model.signupResult!) {
                                                await _model.pageViewController
                                                    ?.nextPage(
                                                  duration:
                                                  Duration(milliseconds: 300),
                                                  curve: Curves.ease,
                                                );
                                                safeSetState(() {});
                                              }

                                            },
                                            child: wrapWithModel(
                                              model: _model.orangeButtonModel5,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: OrangeButtonWidget(),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          height: double.infinity,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).secondaryBackground,
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(38, 0, 38, 0),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Text(
                                        '회원가입이\n완료되었습니다!',
                                        textAlign: TextAlign.center,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                          font: GoogleFonts.roboto(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .blackTitle,
                                          fontSize: 34,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                          FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .fontStyle,
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0, 9, 0, 0),
                                        child: Text(
                                          '🎉 온기와 함께 목소리로 이어지는 따뜻한 일상을 시작하세요.',
                                          textAlign: TextAlign.center,
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                            font: GoogleFonts.roboto(
                                              fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                              fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .grayText,
                                            fontSize: 12,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontWeight,
                                            fontStyle:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontStyle,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0, 32, 0, 0),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(8),
                                          child: SvgPicture.asset(
                                            'assets/images/signUp_check.svg',
                                            width: 90,
                                            height: 90,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                FFButtonWidget(
                                  onPressed: () async {
                                    await actions.movePage(
                                      context,
                                      '/login',
                                      0,
                                      Unit.None,
                                    );
                                  },
                                  text: '로그인 하러 가기',
                                  options: FFButtonOptions(
                                    width: double.infinity,
                                    height: 54,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16, 0, 16, 0),
                                    iconPadding:
                                    EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                                    color:
                                    FlutterFlowTheme.of(context).orangePrimary,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                      font: GoogleFonts.roboto(
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: Colors.white,
                                      fontSize: 21,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    elevation: 0,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Align(
                      alignment: AlignmentDirectional(0, -1),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 16),
                        child: smooth_page_indicator.SmoothPageIndicator(
                          controller: _model.pageViewController ??=
                              PageController(initialPage: 0),
                          count: 6,
                          axisDirection: Axis.horizontal,
                          onDotClicked: (i) async {
                            await _model.pageViewController!.animateToPage(
                              i,
                              duration: Duration(milliseconds: 500),
                              curve: Curves.ease,
                            );
                            safeSetState(() {});
                          },
                          effect: smooth_page_indicator.SlideEffect(
                            spacing: 8,
                            radius: 8,
                            dotWidth: 8,
                            dotHeight: 8,
                            dotColor: FlutterFlowTheme.of(context).accent1,
                            activeDotColor: FlutterFlowTheme.of(context).primary,
                            paintStyle: PaintingStyle.fill,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        )
    );
  }
}
