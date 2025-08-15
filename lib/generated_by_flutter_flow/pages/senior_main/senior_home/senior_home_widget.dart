import 'dart:io';

import 'package:ongi/controller/controller_manager.dart';
import 'package:ongi/controller/senior_home_controller.dart';
import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../app_state.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:provider/provider.dart';

import 'senior_home_model.dart';
export 'senior_home_model.dart';

class SeniorHomeWidget extends StatefulWidget {
  const SeniorHomeWidget({
    super.key,
    required this.first,
    required this.second,
    required this.addition,
    required this.sound,
    required this.itemList,
  });

  final SeniorHomeStruct? first;
  final SeniorHomeStruct? second;
  final int? addition;
  final String? sound;
  final List<SeniorHomeStruct>? itemList;

  static String routeName = 'senior_home';
  static String routePath = '/seniorHome';

  @override
  State<SeniorHomeWidget> createState() => _SeniorHomeWidgetState();
}

class _SeniorHomeWidgetState extends State<SeniorHomeWidget> {
  late SeniorHomeModel _model;
  bool _permissionGranted = false;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SeniorHomeModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.first = widget!.first;
      _model.second = widget!.second;
      _model.itemList = widget!.itemList!.toList().cast<SeniorHomeStruct>();
      safeSetState(() {});
      await actions.startAlarmChecker(
        context,
      );
      if (FFAppState().isAlarm) {
        _model.soundPlayer ??= AudioPlayer();
        if (_model.soundPlayer!.playing) {
          await _model.soundPlayer!.stop();
        }
        _model.soundPlayer!.setVolume(5);
        try {
          await _model.soundPlayer!.setUrl(widget.sound!); // string 형식의 URL
          await _model.soundPlayer!.play();

          _model.soundPlayer!.playerStateStream.listen((state) async {
            if (state.processingState == ProcessingState.completed) {
              print("🎵 오디오 재생 완료");
              await _model.soundPlayer!.stop(); // 불필요하지만 안전하게 한 번 더
            }
          });
        } catch (e) {
          print('오디오 재생 중 오류 발생: $e');
        }
      }
    });
    requestMotionPermission();
  }
  Future<void> requestMotionPermission() async {
    bool granted = false;

    if (Platform.isIOS) {
      // iOS는 모션 센서 권한 요청
      final status = await Permission.sensors.request();
      granted = status.isGranted;
    } else if (Platform.isAndroid) {
      // Android는 활동 인식 권한 요청 (API 29 이상)
      final status = await Permission.activityRecognition.request();
      granted = status.isGranted;
    } else {
      // 다른 플랫폼은 허용 처리 또는 필요시 별도 구현
      granted = true;
    }

    setState(() {
      _permissionGranted = granted;
    });
  }
  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xf7f7f7),
        body: SafeArea(
          top: true,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: Color(0xFFF7F7F7),
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(15, 11, 25, 0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(23, 30, 0, 0),
                      child: Text(
                        '오늘은',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.roboto(
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).blackTitle,
                          fontSize: 21,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          fontStyle: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontStyle,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(23, 0, 0, 0),
                      child: Text(
                        functions.getSeniorString(),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.roboto(
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).blackTitle,
                          fontSize: 21,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          fontStyle: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontStyle,
                        ),
                      ),
                    ),
                    if (_model!.first != null)
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(10, 31, 0, 0),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: FFAppState().isAlarm
                                  ? FlutterFlowTheme.of(context).orangePrimary
                                  : FlutterFlowTheme.of(context).grayPrimary,
                              width: 2,
                            ),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              if (FFAppState().isAlarm)
                                RichText(
                                  textScaler: MediaQuery.of(context).textScaler,
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: _model.first?.name ?? '',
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
                                          color:
                                          FlutterFlowTheme.of(context)
                                              .orangePrimary,
                                          fontSize: 27,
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
                                      TextSpan(
                                        text: '\n드실 시간이에요',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                          font: GoogleFonts.roboto(
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontStyle,
                                          ),
                                          color:
                                          FlutterFlowTheme.of(context)
                                              .orangePrimary,
                                          fontSize: 27,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                          FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .fontStyle,
                                        ),
                                      )
                                    ],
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
                                      color: FFAppState().isAlarm
                                          ? FlutterFlowTheme.of(context)
                                          .orangePrimary
                                          : FlutterFlowTheme.of(context)
                                          .grayText,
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
                              if (FFAppState().isAlarm == false)
                                RichText(
                                  textScaler: MediaQuery.of(context).textScaler,
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: _model!.first?.name ?? '',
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
                                          color:
                                          FlutterFlowTheme.of(context)
                                              .grayText,
                                          fontSize: 27,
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
                                      TextSpan(
                                        text: '알림이',
                                        style: TextStyle(
                                          color: FlutterFlowTheme.of(context)
                                              .grayText,
                                          fontSize: 27,
                                        ),
                                      ),
                                      TextSpan(
                                        text: '\n울릴예정이에요',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                          font: GoogleFonts.roboto(
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontStyle,
                                          ),
                                          color:
                                          FlutterFlowTheme.of(context)
                                              .grayText,
                                          fontSize: 27,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                          FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .fontStyle,
                                        ),
                                      )
                                    ],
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
                                    30, 18, 30, 0),
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: FFAppState().isAlarm
                                        ? FlutterFlowTheme.of(context).white
                                        : FlutterFlowTheme.of(context)
                                        .grayPrimary,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: FFAppState().isAlarm
                                          ? FlutterFlowTheme.of(context)
                                          .orangePrimary
                                          : FlutterFlowTheme.of(context)
                                          .grayPrimary,
                                      width: 2,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0, 10, 0, 10),
                                    child: Text(
                                      _model.first?.time ?? '',
                                      textAlign: TextAlign.center,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                        font: GoogleFonts.roboto(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                          FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .fontStyle,
                                        ),
                                        color: FFAppState().isAlarm
                                            ? FlutterFlowTheme.of(context)
                                            .orangePrimary
                                            : FlutterFlowTheme.of(context)
                                            .white,
                                        fontSize: 52,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle:
                                        FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    30, 32, 30, 29),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    FFButtonWidget(
                                      onPressed:   !FFAppState().isAlarm ? null : () async {
                                        if(FFAppState().isAlarm){
                                          await actions.confirmNotification(context);
                                          _model.first = widget.itemList!.length < 1 ? null : widget!.itemList![1];
                                          _model.second = widget.itemList!.length < 2 ? null : widget!.itemList![2];
                                          if (_model.itemList.length >= 1){
                                            _model.removeAtIndexFromItemList(0);
                                          }
                                          FFAppState().isAlarm = false;
                                          safeSetState(() {});
                                        }
                                      },
                                      text: '확인',
                                      options: FFButtonOptions(
                                        width: 114,
                                        height: 52,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16, 0, 16, 0),
                                        iconPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                            0, 0, 0, 0),
                                        color: FFAppState().isAlarm
                                            ? FlutterFlowTheme.of(context)
                                            .orangePrimary
                                            : FlutterFlowTheme.of(context)
                                            .white,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                          font: GoogleFonts.roboto(
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                            FlutterFlowTheme.of(context)
                                                .titleSmall
                                                .fontStyle,
                                          ),
                                          color: FFAppState().isAlarm
                                              ? FlutterFlowTheme.of(context)
                                              .white
                                              : FlutterFlowTheme.of(context)
                                              .grayPrimary,
                                          fontSize: 24,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                          FlutterFlowTheme.of(context)
                                              .titleSmall
                                              .fontStyle,
                                        ),
                                        elevation: 0,
                                        borderSide: BorderSide(
                                          color: FFAppState().isAlarm
                                              ? FlutterFlowTheme.of(context)
                                              .orangePrimary
                                              : FlutterFlowTheme.of(context)
                                              .grayPrimary,
                                        ),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed:  !FFAppState().isAlarm ? null : () async {
                                        if(FFAppState().isAlarm){
                                          bool? updated = await getController<SeniorHomeController>().showSeniorAlarmPassDialog(context);
                                          if (updated == true) {
                                            setState(() {
                                              _model.first = widget.itemList!.length < 1 ? null : widget!.itemList![1];
                                              _model.second = widget.itemList!.length < 2 ? null : widget!.itemList![2];
                                              if (_model.itemList.length >= 1){
                                                _model.removeAtIndexFromItemList(0);
                                              }
                                              FFAppState().isAlarm = false;
                                            });
                                          }
                                        }
                                        // await actions.denyNotification(context, reason);
                                      },
                                      text: '다음에',
                                      options: FFButtonOptions(
                                        width: 114,
                                        height: 52,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16, 0, 16, 0),
                                        iconPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                            0, 0, 0, 0),
                                        color: FFAppState().isAlarm
                                            ? FlutterFlowTheme.of(context)
                                            .grayPrimary
                                            : FlutterFlowTheme.of(context)
                                            .white,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                          font: GoogleFonts.roboto(
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                            FlutterFlowTheme.of(context)
                                                .titleSmall
                                                .fontStyle,
                                          ),
                                          color: FFAppState().isAlarm
                                              ? FlutterFlowTheme.of(context)
                                              .white
                                              : FlutterFlowTheme.of(context)
                                              .grayText,
                                          fontSize: 24,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                          FlutterFlowTheme.of(context)
                                              .titleSmall
                                              .fontStyle,
                                        ),
                                        elevation: 0,
                                        borderSide: BorderSide(
                                          color: FlutterFlowTheme.of(context)
                                              .grayPrimary,
                                        ),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(10, 32, 0, 0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '남은 알림',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                font: GoogleFonts.roboto(
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                                color:
                                FlutterFlowTheme.of(context).blackTitle,
                                fontSize: 24,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                            ),
                            Padding(
                              padding:
                              EdgeInsetsDirectional.fromSTEB(0, 21, 0, 0),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context).white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: FlutterFlowTheme.of(context)
                                        .grayPrimary,
                                    width: 1,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      32, 25, 32, 25),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      if (_model!.second != null)
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                          children: [
                                            RichText(
                                              textScaler: MediaQuery.of(context)
                                                  .textScaler,
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: '다음 ',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts
                                                          .roboto(
                                                        fontWeight:
                                                        FontWeight.w600,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      color: FlutterFlowTheme
                                                          .of(context)
                                                          .orangePrimary,
                                                      fontSize: 21,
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
                                                  TextSpan(
                                                    text:
                                                    '${_model!.second?.type == AlarmType.Meal ? '식사' : '약'}:',
                                                    style: TextStyle(
                                                      color:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .orangePrimary,
                                                      fontWeight:
                                                      FontWeight.w600,
                                                      fontSize: 21,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: _model!.second?.name ?? '',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts
                                                          .roboto(
                                                        fontWeight:
                                                        FontWeight.w600,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      fontSize: 21,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FontWeight.w600,
                                                      fontStyle:
                                                      FlutterFlowTheme.of(
                                                          context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                    ),
                                                  )
                                                ],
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
                                              ),
                                            ),
                                            Text(
                                              _model.second!.time,
                                              style: FlutterFlowTheme.of(
                                                  context)
                                                  .bodyMedium
                                                  .override(
                                                font: GoogleFonts.roboto(
                                                  fontWeight:
                                                  FontWeight.w500,
                                                  fontStyle:
                                                  FlutterFlowTheme.of(
                                                      context)
                                                      .bodyMedium
                                                      .fontStyle,
                                                ),
                                                color: FlutterFlowTheme.of(
                                                    context)
                                                    .blackTitle,
                                                fontSize: 18,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                FlutterFlowTheme.of(
                                                    context)
                                                    .bodyMedium
                                                    .fontStyle,
                                              ),
                                            ),
                                          ],
                                        ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0, 18, 0, 0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0, 0, 14, 0),
                                              child: ClipRRect(
                                                borderRadius:
                                                BorderRadius.circular(8),
                                                child: Image.asset(
                                                  'assets/images/senior_clock.png',
                                                  width: 27,
                                                  height: 27,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            ),
                                            RichText(
                                              textScaler: MediaQuery.of(context)
                                                  .textScaler,
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: '외 알림',
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts
                                                          .roboto(
                                                        fontWeight:
                                                        FontWeight.w600,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      fontSize: 27,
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
                                                  TextSpan(
                                                    text: _model!.itemList.length
                                                        .toString(),
                                                    style: FlutterFlowTheme.of(
                                                        context)
                                                        .bodyMedium
                                                        .override(
                                                      font: GoogleFonts
                                                          .roboto(
                                                        fontWeight:
                                                        FontWeight.w600,
                                                        fontStyle:
                                                        FlutterFlowTheme.of(
                                                            context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                      ),
                                                      fontSize: 27,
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
                                                  TextSpan(
                                                    text: '개 남음',
                                                    style: TextStyle(
                                                      fontWeight:
                                                      FontWeight.w600,
                                                      fontSize: 27,
                                                    ),
                                                  )
                                                ],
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
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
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
        ),
      ),
    );
  }
}
