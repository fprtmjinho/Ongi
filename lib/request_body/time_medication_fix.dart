import '../api/api_util.dart';

@RequestBodyGenerate(
  fields: [
    Field('String', 'medicationName'),
    Field('String', 'time'),
    Field('int', 'medicationScheduleId'),
  ],
)
class TimeMedicationFix {}
