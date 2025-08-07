import 'package:ongi/backend/schema/enums/enums.dart';
import 'package:ongi/backend/schema/structs/medicine_meal_info_struct.dart';
import 'package:ongi/backend/schema/structs/medicine_onTime_info_struct.dart';

class MedicineInfoStruct{
  MedicineInfoStruct({
    required this.id,
    required this.name,
    required this.state,
    required this.mealInfo,
    required this.onTimeInfo
  });
  final int? id;
  final String name;
  final MedicineInfoState state;
  final MedicineMealInfoStruct mealInfo;
  final List<MedicineOnTimeInfoStruct> onTimeInfo;
}
