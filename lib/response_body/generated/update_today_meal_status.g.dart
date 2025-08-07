// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_today_meal_status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateTodayMealStatus _$UpdateTodayMealStatusFromJson(
  Map<String, dynamic> json,
) => UpdateTodayMealStatus(
  code: (json['code'] as num).toInt(),
  data: (json['data'] as List<dynamic>?)
      ?.map(
        (e) => UpdateMealScheduleResponse.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$UpdateTodayMealStatusToJson(
  UpdateTodayMealStatus instance,
) => <String, dynamic>{'code': instance.code, 'data': instance.data};

UpdateMealScheduleResponse _$UpdateMealScheduleResponseFromJson(
  Map<String, dynamic> json,
) => UpdateMealScheduleResponse(
  mealScheduleId: (json['mealScheduleId'] as num?)?.toInt(),
  message: json['message'] as String?,
);

Map<String, dynamic> _$UpdateMealScheduleResponseToJson(
  UpdateMealScheduleResponse instance,
) => <String, dynamic>{
  'mealScheduleId': instance.mealScheduleId,
  'message': instance.message,
};
