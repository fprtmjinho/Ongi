import '../api/api_util.dart';

@RequestBodyGenerate(
  fields: [
    Field('int', 'todayWalkCount'),
  ],
)
class GetStepAi {}