import 'package:ongi/backend/schema/structs/index.dart';

class CalendarDataStruct{
  CalendarDataStruct({
    required this.date,
    required this.medicine,
    required this.meal,
  });
  final DateTime date;
  bool medicine;
  bool meal;
}