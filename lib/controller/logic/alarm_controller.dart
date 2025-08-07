import 'dart:async';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:ongi/api/api_definitions.dart';
import 'package:ongi/backend/schema/enums/enums.dart';
import 'package:ongi/backend/schema/structs/senior_home_struct.dart';
import 'package:ongi/controller/controller_manager.dart';
import 'package:ongi/controller/logic/token_controller.dart';
import 'package:ongi/controller/senior_home_controller.dart';
import 'package:ongi_network/network.dart';
import 'package:http_parser/http_parser.dart';
import 'package:dio/dio.dart';


import '../../app_state.dart';
import '../../flutter_flow/flutter_flow.dart';

import '../../network/network_provider.dart';
import '../../response_body/generated/get_voice.dart' as response_get_voice;

class AlarmController extends IController{
  // 알림 체크 타이머를 저장해둘 변수
  Timer? _alarmTimer;

  List<String> mealVoices = [];
  List<String> medicationVoices = [];
  List<String> allVoices = [];

  @override
  Future<void> init() {
    mealVoices = [];
    medicationVoices = [];
    allVoices = [];
    return super.init();
  }

  /// 이 함수는 앱 어디서든 호출 가능 (예: 앱 시작할 때 MyApp에서)
  void startAlarmChecker(BuildContext context) {
    // 이미 돌고 있으면 중복 실행 방지
    if (_alarmTimer != null && _alarmTimer!.isActive) return;

    var seniorData = getController<SeniorHomeController>().seniorData;

    _alarmTimer = Timer.periodic(Duration(seconds: 10), (timer) {
      if (seniorData.isEmpty) return;

      final now = DateTime.now();
      final first = seniorData.first;
      final firstTime = first.dateTime;

      if (!now.isBefore(firstTime)) {
        // 알림 띄우기
        FFAppState().update(() {
          FFAppState().isAlarm = true;
        });
      }
    });
  }
  Future getVoice(BuildContext context) async{
    var request = Request(
        GetVoice, EmptyRequestBody());
    var response = await sendHttp(
        context, request,
        response_get_voice.GetVoice.fromJson);
    if (response.statusCode ==200){
      if (response.body!.data!.mealVoiceList!.isNotEmpty){
        response.body!.data!.mealVoiceList!.forEach((data){
          mealVoices.add(data);
          allVoices.add(data);
        });
      }
      if (response.body!.data!.medicationVoiceList!.isNotEmpty){
        response.body!.data!.medicationVoiceList!.forEach((data){
          medicationVoices.add(data);
          allVoices.add(data);
        });
      }

    }else if (response.statusCode == 404){

    }
  }
  Future saveVoice(BuildContext context, Uint8List filePath) async{
    final uri = Uri.parse('http://3.39.152.224:8080/user/voice/record');

    final dio = Dio();
    final accessToken = await getController<TokenController>().getAccessToken(context, VoiceRecord);
    final formData = FormData.fromMap({
      'file': MultipartFile.fromBytes(
        filePath,
        filename: 'record.mp3',
        contentType: MediaType('audio', 'mpeg'), // 예: mp3면 mpeg
      ),
    });

    final response = await dio.post(
      'http://3.39.152.224:8080/user/voice/record',
      data: formData,
      options: Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      ),
    );
    // final request = http.MultipartRequest('POST', uri)
    //   ..headers['Authorization'] = 'Bearer $accessToken'
    //   ..files.add(
    //     http.MultipartFile.fromBytes(
    //       'file',              // 서버에서 받는 필드명에 맞게 변경
    //       filePath,
    //       contentType: MediaType('audio', 'mpeg'), // mp3면 mpeg, aac면 aac 등
    //     ),
    //   );

    // try {
    //   final streamedResponse = await request.send();
    //   final response = await http.Response.fromStream(streamedResponse);
    //
    //   if (response.statusCode == 200) {
    //     print('업로드 성공: ${response.body}');
    //   } else {
    //     print('업로드 실패: ${response.statusCode} - ${response.body}');
    //   }
    // } catch (e) {
    //   print('파일 업로드 중 오류 발생: $e');
    // }

    if (response.statusCode == 201) {
      print('업로드 성공');
    } else {
      print('업로드 실패: ${response.statusCode}');
    }
  }
}