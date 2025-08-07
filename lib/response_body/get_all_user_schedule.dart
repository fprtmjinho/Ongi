import '../api/api_util.dart';

@ResponseBodyGenerate(fields: [
  Field('Result?', 'data')
])
class GetAllUserSchedule {}

@ResponseBodyGenerate(fields:[
  Field('List<UserMedicationObject>?', 'userMedicationList'),
  Field('List<UserMealObject>?', 'userMealList')
],isObject: true)
class Result {}

@ResponseBodyGenerate(fields:[
  Field('int?', 'id'),
  Field('String?', 'medicationName'),
  Field('String?', 'type'),
  Field('List<String>?', 'timeList'),
  Field('String?', 'intakeTiming'),
  Field('List<String>?', 'mealTypeList'),
  Field('int?', 'remindAfterMinutes')
],isObject: true)
class UserMedicationObject {}

@ResponseBodyGenerate(fields:[
  Field('int?', 'mealId'),
  Field('String?', 'mealType'),
  Field('String?', 'mealTime')
],isObject: true)
class UserMealObject {}