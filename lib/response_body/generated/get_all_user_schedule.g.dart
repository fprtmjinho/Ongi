// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_user_schedule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllUserSchedule _$GetAllUserScheduleFromJson(Map<String, dynamic> json) =>
    GetAllUserSchedule(
      code: (json['code'] as num).toInt(),
      data: json['data'] == null
          ? null
          : Result.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetAllUserScheduleToJson(GetAllUserSchedule instance) =>
    <String, dynamic>{'code': instance.code, 'data': instance.data};

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
  userMedicationList: (json['userMedicationList'] as List<dynamic>?)
      ?.map((e) => UserMedicationObject.fromJson(e as Map<String, dynamic>))
      .toList(),
  userMealList: (json['userMealList'] as List<dynamic>?)
      ?.map((e) => UserMealObject.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
  'userMedicationList': instance.userMedicationList,
  'userMealList': instance.userMealList,
};

UserMedicationObject _$UserMedicationObjectFromJson(
  Map<String, dynamic> json,
) => UserMedicationObject(
  id: (json['id'] as num?)?.toInt(),
  medicationName: json['medicationName'] as String?,
  type: json['type'] as String?,
  timeList: (json['timeList'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  intakeTiming: json['intakeTiming'] as String?,
  mealTypeList: (json['mealTypeList'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  remindAfterMinutes: (json['remindAfterMinutes'] as num?)?.toInt(),
);

Map<String, dynamic> _$UserMedicationObjectToJson(
  UserMedicationObject instance,
) => <String, dynamic>{
  'id': instance.id,
  'medicationName': instance.medicationName,
  'type': instance.type,
  'timeList': instance.timeList,
  'intakeTiming': instance.intakeTiming,
  'mealTypeList': instance.mealTypeList,
  'remindAfterMinutes': instance.remindAfterMinutes,
};

UserMealObject _$UserMealObjectFromJson(Map<String, dynamic> json) =>
    UserMealObject(
      mealId: (json['mealId'] as num?)?.toInt(),
      mealType: json['mealType'] as String?,
      mealTime: json['mealTime'] as String?,
    );

Map<String, dynamic> _$UserMealObjectToJson(UserMealObject instance) =>
    <String, dynamic>{
      'mealId': instance.mealId,
      'mealType': instance.mealType,
      'mealTime': instance.mealTime,
    };
