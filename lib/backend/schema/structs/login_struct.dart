import '../enums/enums.dart';

class LoginStruct{
  LoginStruct({
    required this.loginState,
    required this.id,
    required this.password
  });
  final LoginState? loginState;
  final IdCheckState? id;
  final PasswordCheckState? password;
}
