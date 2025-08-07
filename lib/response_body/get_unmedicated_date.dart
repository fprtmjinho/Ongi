import '../api/api_util.dart';

@ResponseBodyGenerate(fields: [Field('String?', 'notTakenMedicationDates')])
class GetUnmedicatedDate {}
