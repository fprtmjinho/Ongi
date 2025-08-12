import 'package:flutter_live_activities/flutter_live_activities.dart';

class LiveActivityService {
  final FlutterLiveActivities _live = FlutterLiveActivities();
  String? _activityId;

  Future<bool> isEnabled() async {
    return await _live.areActivitiesEnabled();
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
  }
}
