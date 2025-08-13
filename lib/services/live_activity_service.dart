import 'dart:io' show Platform;
import 'package:flutter_live_activities/flutter_live_activities.dart';
import 'package:ongi/backend/schema/enums/enums.dart';
import 'package:ongi/backend/schema/structs/senior_home_struct.dart';

/// iOS Live Activity에 SeniorHomeStruct(first) 값을 싱크하는 서비스.
/// DI 없이도 어디서든 new 해서 사용 가능.
class LiveActivityService {
  final FlutterLiveActivities _live = FlutterLiveActivities();
  String? _activityId;

  // 같은 스케줄로 불필요한 update 남발 방지(선택)
  int? _lastScheduleId;

  Future<bool> _isEnabled() async {
    if (!Platform.isIOS) return false;
    try {
      return await _live.areActivitiesEnabled();
    } catch (_) {
      return false;
    }
  }

  // "오전 7:00" 포맷 (intl 없이 단순 포맷)
  String _formatKoTime(DateTime dt) {
    final ampm = dt.hour < 12 ? '오전' : '오후';
    int h = dt.hour % 12;
    if (h == 0) h = 12;
    final mm = dt.minute.toString().padLeft(2, '0');
    return '$ampm $h:$mm';
  }

  Future<void> start({
    required String subtitle,
    required String timeText,
    String actionLabel = "응급 전화",
    String? deepLink,
  }) async {
    final id = await _live.createActivity(<String, String>{
      'subtitle': subtitle,
      'timeText': timeText,
      'actionLabel': actionLabel,
      if (deepLink != null) 'deepLink': deepLink,
    });
    _activityId = id;
  }

  Future<void> update({
    String? subtitle,
    String? timeText,
    String? actionLabel,
    String? deepLink,
  }) async {
    if (_activityId == null) return;
    await _live.updateActivity(_activityId!, <String, String>{
      if (subtitle != null) 'subtitle': subtitle,
      if (timeText != null) 'timeText': timeText,
      if (actionLabel != null) 'actionLabel': actionLabel,
      if (deepLink != null) 'deepLink': deepLink,
    });
  }

  Future<void> end() async {
    if (_activityId == null) return;
    await _live.endActivity(_activityId!);
    _activityId = null;
    _lastScheduleId = null;
  }

  /// ✅ 컨트롤러의 `first` 값을 받아 Live Activity를 생성/업데이트/종료
  Future<void> syncFrom(SeniorHomeStruct? first) async {
    if (!await _isEnabled()) return;

    // first 없음 → 종료
    if (first == null) {
      await end();
      return;
    }

    // 같은 스케줄이면 잦은 업데이트 방지(시간만 바뀐 경우엔 timeText만 업데이트)
    if (_lastScheduleId == first.id && _activityId != null) {
      await update(timeText: _formatKoTime(first.dateTime));
      return;
    }

    final subtitle = first.type == AlarmType.Meal
        ? '${first.name} 시간이에요'
        : '${first.name} 복용 시간이에요';
    print(first.name);
    final timeText = _formatKoTime(first.dateTime);
    const actionLabel = '응급 전화';
    const deepLink = 'fla://call?number=010-2141-0530';

    if (_activityId == null) {
      await start(
        subtitle: subtitle,
        timeText: timeText,
        actionLabel: actionLabel,
        deepLink: deepLink,
      );
    } else {
      await update(
        subtitle: subtitle,
        timeText: timeText,
        actionLabel: actionLabel,
        deepLink: deepLink,
      );
    }
    _lastScheduleId = first.id;
  }

  Future<bool> isEnabled() async {
    return await _isEnabled();
  }
}
