import '../api/api_util.dart';

@ResponseBodyGenerate(fields: [
  Field('Result?', 'data')
])
class GetMonthUserSchedule {}

@ResponseBodyGenerate(fields:[
  Field('List<String>?', 'notTakenMedicationDates'),
  Field('List<String>?', 'notTakenMealDates')
],isObject: true)
class Result {}