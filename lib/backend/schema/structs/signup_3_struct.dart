import 'package:ongi/backend/schema/enums/enums.dart';

class Signup3Struct{
  Signup3Struct({
    required this.state,
    required this.id,
    required this.password,
    required this.passwordCheck,
    required this.name,
    required this.success
  });
  final Signup3State? state;
  final IdCheckState? id;
  final PasswordCheckState? password;
  final PasswordCheckState? passwordCheck;
  final bool? name;
  final bool? success;
}