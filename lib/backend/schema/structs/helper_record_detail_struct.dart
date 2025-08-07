import 'package:ongi/backend/schema/structs/index.dart';

class HelperRecordDetailStruct{
  HelperRecordDetailStruct({
    required this.data,
    required this.date,
  });
  final HelperHomeStruct data;
  final String date;
}