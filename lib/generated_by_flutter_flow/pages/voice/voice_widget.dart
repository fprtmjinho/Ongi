import 'dart:io';

import 'package:go_router/go_router.dart';
import 'package:ongi/controller/controller_manager.dart';
import 'package:ongi/controller/logic/alarm_controller.dart';
import 'package:path_provider/path_provider.dart';

import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/generated_by_flutter_flow/components/button/button_widget.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_sound/flutter_sound.dart' as sound;

import 'voice_model.dart';
export 'voice_model.dart';

class VoiceWidget extends StatefulWidget {
  const VoiceWidget({super.key});

  static String routeName = 'voice';
  static String routePath = '/voice';

  @override
  State<VoiceWidget> createState() => _VoiceWidgetState();
}

class _VoiceWidgetState extends State<VoiceWidget> {
  late VoiceModel _model;
  Duration duration = Duration.zero; //총 시간
  Duration position = Duration.zero; //진행중인 시간
  final scaffoldKey = GlobalKey<ScaffoldState>();

  final recorder = sound.FlutterSoundRecorder();
  bool isRecording = false; //녹음 상태
  String audioPath = ''; //녹음중단 시 경로 받아올 변수
  String playAudioPath = ''; //저장할때 받아올 변수 , 재생 시 필요

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => VoiceModel());
    initRecorder();
  }

  Future initRecorder() async {
    print('권한 요청 시작');
    var status = await Permission.microphone.status;
    print('현재 권한 상태: $status');

    if (!status.isGranted) {
      status = await Permission.microphone.request();
      print('권한 요청 결과: $status');
    }
    // final status = await Permission.microphone.request();
    //
    // if (status != PermissionStatus.granted) {
    //   throw 'Microphone permission not granted';
    // }

    try {
      await recorder.openRecorder();
    } catch (e) {
      debugPrint("Error initializing recorder: $e");
    }

    isRecording = true;
    recorder.setSubscriptionDuration(
      const Duration(milliseconds: 500),
    );
  }
  Future<void> record() async {
    if (!recorder.isRecording) {
      try {
        final dir = await getTemporaryDirectory();
        final path = '${dir.path}/record.aac';  // .aac 등 iOS에서 호환 잘 되는 확장자 권장

        await recorder.startRecorder(
            toFile: path,
          codec: sound.Codec.aacADTS,
        );
        setState(() {
          isRecording = true;
        });
      } catch (e) {
        print('녹음 시작 중 오류 발생: $e');
      }
    }
  }

  Future<void> stop() async {
    try {
      final path = await recorder.stopRecorder();
      if (path != null) {
        audioPath = path;
        Uint8List audioBytes = await File(audioPath).readAsBytes();
        await getController<AlarmController>().saveVoice(context, audioBytes);
        print('녹음 파일 저장 완료');
      }
      setState(() {
        isRecording = false;
      });
    } catch (e) {
      print('녹음 중지 중 오류 발생: $e');
    }
  }

  @override
  void dispose() {
    _model.dispose();
    recorder.closeRecorder();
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
              padding: EdgeInsetsDirectional.fromSTEB(25, 0, 25, 0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            Navigator.pop(context);
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: SvgPicture.asset(
                              'assets/images/backButton.svg',
                              width: 32,
                              height: 32,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Text(
                          '이전',
                          textAlign: TextAlign.justify,
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                            font: GoogleFonts.roboto(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).blackTitle,
                            fontSize: 18,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                        ),
                      ],
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1, 0),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(18, 44, 0, 0),
                        child: Text(
                          '보호자 목소리로 알림 설정',
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                            font: GoogleFonts.roboto(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).blackTitle,
                            fontSize: 27,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1, 0),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(18, 0, 0, 0),
                        child: Text(
                          '보호자의 목소리로 어르신들에게\n다정한 알림을 전송해주세요.',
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
                            color: Color(0xFF6F6F6F),
                            fontSize: 18,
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
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(0, 43, 0, 0),
                      child: Text(
                        '목소리 녹음 시작하기',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.roboto(
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).orangePrimary,
                          fontSize: 27,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                          fontStyle: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontStyle,
                        ),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1, 0),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(0, 16, 0, 0),
                        child: Text(
                          '조용한 공간에서 녹음 버튼을 누른 뒤, 아래 문장들을 읽어주세요.\n차분하고 부드러운 목소리로 천천히 읽어주세요.\n녹음이 끝나면 ‘설정 완료\' 버튼을 눌러주세요.',
                          textAlign: TextAlign.start,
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
                            fontSize: 13,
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
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(12, 20, 12, 29),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color:
                          FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Color(0xFF6F6F6F),
                            width: 1,
                          ),
                        ),
                        child: Padding(
                          padding:
                          EdgeInsetsDirectional.fromSTEB(18, 18, 18, 18),
                          child: Text(
                            '어머니, 아버지 식사 하셨어요?\n이번에는 거르지 마시고 꼭 챙겨드세요.\n할머니, 할아버지 약 드셨어요?\n식사 전에 약 꼭 챙겨드세요.\n아침 든든히 드시고 하루 시작하세요.건강이 최고예요!\n엄마, 아빠 식사 1시간 이후에 감기약 꼭 챙겨드세요.\n점심 먹을 시간이에요.\n건강 잘 챙기시고 오늘도 좋은 하루 보내세요!\n혈압약 잘 드시고 계시죠? 지금 얼른 드세요.\n물 한 컵과 함께 꼭 챙기세요.\n할머니, 할아버지 당뇨약 잊지 않으셨죠?\n식후 30분 후에 드세요. 오늘 하루도 수고 많으셨어요.\n오늘도 기운내시고 맛있는거 드세요.\n더 자주 연락드릴게요. 저녁 드시고 약 챙기세요.\n엄마, 아빠 아침 먹었어? 약은?\n아침, 점심, 저녁 다 밥 잘 챙겨 드셔야지.\n약은 항상 제 때 먹어야 해. 사랑해요.',
                            textAlign: TextAlign.start,
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                              font: GoogleFonts.roboto(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context).grayText,
                              fontSize: 12,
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
                    ),
                    if (_model.recordState == RecordState.recording)
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(12, 0, 12, 0),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: FlutterFlowTheme.of(context).grayThird,
                              width: 1,
                            ),
                          ),
                          child: Padding(
                            padding:
                            EdgeInsetsDirectional.fromSTEB(0, 14, 0, 14),
                            child: Stack(
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(0, 0),
                                  child: Text(
                                    '녹음중입니다.',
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
                                Align(
                                  alignment: AlignmentDirectional(1, 0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0, 0, 19, 0),
                                    child: InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        if (_model.recordState ==
                                            RecordState.recording) {
                                          stop();
                                        }
                                      },
                                      child: Icon(
                                        Icons.stop,
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        size: 24,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    if (_model.recordState == RecordState.None)
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(0, 28, 0, 0),
                        child: wrapWithModel(
                          model: _model.buttonModel1,
                          updateCallback: () => safeSetState(() {}),
                          child: ButtonWidget(
                            name: '녹음시작',
                            backgroundColor:
                            FlutterFlowTheme.of(context).orangePrimary,
                            textColor: FlutterFlowTheme.of(context).white,
                            action: () async {
                              if (_model.recordState == RecordState.None) {
                                _model.recordState = RecordState.recording;
                                record();
                                safeSetState(() {});
                              }
                            },
                          ),
                        ),
                      ),
                    if (_model.recordState != RecordState.None)
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(0, 28, 0, 0),
                        child: InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            if (_model.recordState == RecordState.None) {
                              _model.recordState = RecordState.recording;
                              safeSetState(() {});
                            } else {
                              if (_model.recordState == RecordState.recording) {
                                _model.recordState = RecordState.stop;
                                safeSetState(() {});
                              }
                            }
                          },
                          child: wrapWithModel(
                            model: _model.buttonModel2,
                            updateCallback: () => safeSetState(() {}),
                            child: ButtonWidget(
                              name: '설정 완료',
                              backgroundColor:
                              FlutterFlowTheme.of(context).orangePrimary,
                              textColor: FlutterFlowTheme.of(context).white,
                              action: () async {
                                Navigator.pop(context);
                              },
                            ),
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
