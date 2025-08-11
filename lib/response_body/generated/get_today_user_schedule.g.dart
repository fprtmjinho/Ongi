// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_today_user_schedule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetTodayUserSchedule _$GetTodayUserScheduleFromJson(
  Map<String, dynamic> json,
) => GetTodayUserSchedule(
  code: (json['code'] as num).toInt(),
  data: json['data'] == null
      ? null
      : Result.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetTodayUserScheduleToJson(
  GetTodayUserSchedule instance,
) => <String, dynamic>{'code': instance.code, 'data': instance.data};

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
  userMedicationScheduleList:
      (json['userMedicationScheduleList'] as List<dynamic>?)
          ?.map(
            (e) => UserMedicationSchedule.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
  userMealScheduleList: (json['userMealScheduleList'] as List<dynamic>?)
      ?.map((e) => UserMealSchedule.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
  'userMedicationScheduleList': instance.userMedicationScheduleList,
  'userMealScheduleList': instance.userMealScheduleList,
};

UserMedicationSchedule _$UserMedicationScheduleFromJson(
  Map<String, dynamic> json,
) => UserMedicationSchedule(
  scheduleId: (json['scheduleId'] as num?)?.toInt(),
  checkDate: json['checkDate'] == null
      ? null
      : DateTime.parse(json['checkDate'] as String),
  medicationName: json['medicationName'] as String?,
  medicationTime: json['medicationTime'] as String?,
  isTaken: json['isTaken'] as bool?,
  notTakenReason: json['notTakenReason'] as String?,
);

Map<String, dynamic> _$UserMedicationScheduleToJson(
  UserMedicationSchedule instance,
) => <String, dynamic>{
  'scheduleId': instance.scheduleId,
  'checkDate': instance.checkDate?.toIso8601String(),
  'medicationName': instance.medicationName,
  'medicationTime': instance.medicationTime,
  'isTaken': instance.isTaken,
  'notTakenReason': instance.notTakenReason,
};

UserMealSchedule _$UserMealScheduleFromJson(Map<String, dynamic> json) =>
    UserMealSchedule(
      scheduleId: (json['scheduleId'] as num?)?.toInt(),
      mealScheduleDate: json['mealScheduleDate'] == null
          ? null
          : DateTime.parse(json['mealScheduleDate'] as String),
      mealScheduleName: json['mealScheduleName'] as String?,
      mealScheduleTime: json['mealScheduleTime'] as String?,
      status: json['status'] as bool?,
      mealId: (json['mealId'] as num?)?.toInt(),
      notTakenReason: json['notTakenReason'] as String?,
    );

Map<String, dynamic> _$UserMealScheduleToJson(UserMealSchedule instance) =>
    <String, dynamic>{
      'scheduleId': instance.scheduleId,
      'mealScheduleDate': instance.mealScheduleDate?.toIso8601String(),
      'mealScheduleName': instance.mealScheduleName,
      'mealScheduleTime': instance.mealScheduleTime,
      'status': instance.status,
      'mealId': instance.mealId,
      'notTakenReason': instance.notTakenReason,
    };
