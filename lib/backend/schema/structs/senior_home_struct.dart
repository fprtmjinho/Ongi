import 'package:ongi/backend/schema/enums/alarm_type.dart';

class SeniorHomeStruct{
  SeniorHomeStruct({
    required this.id,
    required this.dateTime,
    required this.name,
    required this.type,
    required this.time
  });
  final int id; // scheduleId
  final DateTime dateTime;
  final String name;
  final AlarmType type;
  final String time;
}
