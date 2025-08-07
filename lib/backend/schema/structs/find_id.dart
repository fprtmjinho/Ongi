import 'package:ongi/backend/schema/enums/enums.dart';

class FindIdStruct{
  FindIdStruct({
    required this.state,
    required this.id,
  });
  final IdCheckState? state;
  final String id;
}