import '../api/api_util.dart';

@RequestBodyGenerate(
  fields: [
    Field('String', 'date'),
  ],
)
class GetMonthUserSchedule {}