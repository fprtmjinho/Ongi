import 'package:ongi/backend/schema/enums/enums.dart';

class MealTimeBoxStruct{
  MealTimeBoxStruct({
    required this.state,
    required this.name,
    required this.time,
  });
  final MealType? state;
  final String? name;
  final String? time;
}
