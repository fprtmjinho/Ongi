import '../api/api_util.dart';

@ResponseBodyGenerate(fields: [
  Field('Result?', 'data')
])
class GetTodayUserSchedule {}

@ResponseBodyGenerate(fields: [
  Field('List<UserMedicationSchedule>?', 'userMedicationScheduleList'),
  Field('List<UserMealSchedule>?', 'userMealScheduleList')
], isObject: true)
class Result {}

@ResponseBodyGenerate(fields: [
  Field('int?', 'scheduleId'),
  Field('DateTime?', 'checkDate'),
  Field('String?', 'medicationName'),
  Field('String?','medicationTime'),
  Field('bool?', 'isTaken'),
  Field('String?', 'notTakenReason')
], isObject: true)
class UserMedicationSchedule {}

@ResponseBodyGenerate(fields: [
  Field('int?', 'scheduleId'),
  Field('DateTime?', 'mealScheduleDate'),
  Field('String?', 'mealScheduleName'),
  Field('String?','mealScheduleTime'),
  Field('bool?', 'status'),
  Field('int?', 'mealId'),
  Field('String?', 'notTakenReason')
], isObject: true)
class UserMealSchedule {}