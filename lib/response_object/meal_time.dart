import '../api/api_util.dart';

@ResponseObjectGenerate(fields:[
  Field('String?', 'hour'),
  Field('String?', 'minute'),
  Field('String?', 'second'),
  Field('String?', 'nano')
])
class MealTime {}