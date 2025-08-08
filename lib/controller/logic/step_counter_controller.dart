import '../../state/account_type.dart';
import '../controller_manager.dart';
import 'package:flutter/services.dart';

class StepCounterController extends IController{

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
