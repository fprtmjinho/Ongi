import 'package:ongi/backend/schema/structs/index.dart';

class HelperScheduleStruct{
  HelperScheduleStruct({
    required this.mealTimeBox,
    required this.medicineInfo,
  });
  final List<MealTimeBoxStruct>? mealTimeBox;
  final List<MedicineInfoStruct>? medicineInfo;
}
