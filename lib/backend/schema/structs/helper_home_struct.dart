import 'package:ongi/backend/schema/structs/index.dart';

class HelperHomeStruct{
  HelperHomeStruct({
    required this.userData,
    required this.seniorMealState,
    required this.seniorMedicineState,
  });
  final UserDataStruct userData;
  final List<CheckBoxStruct>? seniorMealState;
  final List<CheckBoxStruct>? seniorMedicineState;
}