import 'package:ongi/backend/schema/enums/enums.dart';

class MealTimeBoxStruct{
  MealTimeBoxStruct({
    required this.id,
    required this.state,
    required this.name,
    required this.time,
  });
  final int? id;
  final MealType? state;
  final String? name;
  final String? time;
}
