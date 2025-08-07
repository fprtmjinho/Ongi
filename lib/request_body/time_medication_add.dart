import '../api/api_util.dart';

@RequestBodyGenerate(
  fields: [
    Field('String', 'medicationName'),
    Field('List<String>', 'timeList'),
    Field('int', 'remindAfterMinutes'),
  ],
)
class TimeMedicationAdd {}
