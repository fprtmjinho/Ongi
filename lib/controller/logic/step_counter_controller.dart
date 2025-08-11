import 'package:flutter/material.dart';
import 'package:ongi/api/api_definitions.dart';
import 'package:ongi_network/network.dart';

import '../../state/account_type.dart';
import '../controller_manager.dart';
import 'package:flutter/services.dart';

import '../../request_body/generated/get_step_ai.dart' as request_get_ai;
import '../../response_body/generated/get_step_ai.dart' as response_get_ai;

class StepCounterController extends IController{
  Future<response_get_ai.Result?> getStepAI(BuildContext context, int step) async {
    var request = Request(
        GetStepAI, request_get_ai.GetStepAi(todayWalkCount: step));
    var response = await sendHttp(
        context, request,
        response_get_ai.GetStepAi.fromJson);
    if (response.statusCode == 200){
      return response.body!.data;
    }else {
      return null;
    }
  }
}

class StepCounter {
  static const MethodChannel _channel = MethodChannel('step_counter');

  /// 실시간 걸음 수 업데이트 시작
  static Future<void> startStepUpdates(Function(int) onStepChanged) async {
    _channel.setMethodCallHandler((call) async {
      if (call.method == "onStepChanged") {
        int steps = call.arguments;
        onStepChanged(steps);
      }
    });

    await _channel.invokeMethod('startStepUpdates');
  }

  /// 특정 기간 동안의 걸음 수 가져오기
  static Future<int> getStepsFromTo(DateTime from, DateTime to) async {
    final int steps = await _channel.invokeMethod('getStepsFromTo', {
      'from': from.millisecondsSinceEpoch,
      'to': to.millisecondsSinceEpoch,
    });
    return steps;
  }
  void maybeStartStepTracking() {
    if (selectedAccountType == AccountType.SENIOR) {
      StepCounter.startStepUpdates((steps) {
        print("걸음 수: $steps");
        // UI 업데이트 or 서버 전송 등
      });
    } else {
      print("걸음 수 측정 비활성화 (GUARDIAN)");
    }
  }
}
