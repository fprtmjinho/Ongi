import 'package:flutter/material.dart';

class FFAppState extends ChangeNotifier {
  // Singleton pattern
  static final FFAppState _instance = FFAppState._internal();
  factory FFAppState() => _instance;

  FFAppState._internal();

  // Example variable
  bool _isAlarm = false;
  bool get isAlarm => _isAlarm;
  set isAlarm(bool value) {
    _isAlarm = value;
    notifyListeners();
  }

  // 상태 변경 래퍼 (FlutterFlow 전용 방식)
  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  // 초기화 (앱 시작 시 호출됨)
  void initializePersistedState() {
    // SharedPreferences에서 불러오는 로직이 여기에 들어감
  }
}
