import '../api/api_util.dart';

@ResponseBodyGenerate(fields: [
  Field('Result?', 'data')
])
class GetStepAi {}

@ResponseBodyGenerate(fields:[
  Field('String?', 'walksChange'),
  Field('int?', 'yesterdayWalks'),
  Field('int?', 'todayWalks'),
  Field('int?', 'yesterdayDistanceKm'),
  Field('int?', 'todayDistanceKm'),
  Field('String?', 'trend3days'),
  Field('String?', 'recommendedTime'),
  Field('bool?', 'recommendWalk'),
  Field('String?', 'comment'),
],isObject: true)
class Result {}