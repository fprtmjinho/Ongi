import 'package:flutter/material.dart';
import 'package:ongi/backend/schema/enums/enums.dart';
import 'package:ongi/controller/logic/token_controller.dart';
import 'package:ongi/controller/user_controller.dart';
import 'package:ongi_network/network.dart';
import 'package:ongi_network/request.dart';

import '../backend/schema/enums/enums.dart';
import '../backend/schema/structs/index.dart';
import 'controller_manager.dart';
import 'package:ongi/api/api_definitions.dart';
import 'package:ongi/response_object/export/export.gen.dart';

import '../request_body/generated/login.dart' as request_login;
import '../request_body/generated/sign_up.dart' as request_signup;
import '../request_body/generated/send_sms.dart' as request_send_sms;
import '../request_body/generated/check_sms_code.dart' as request_check_sms;
import '../request_body/generated/id_duplicate.dart' as request_id_duplicate;
import '../request_body/generated/find_id.dart' as request_find_id;
import '../request_body/generated/password_change.dart' as request_password_change;
import '../request_body/generated/agreements.dart' as request_agreements;

import '../response_body/generated/login.dart' as response_login;
import '../response_body/generated/sign_up.dart' as response_signup;
import '../response_body/generated/send_sms.dart' as response_send_sms;
import '../response_body/generated/check_sms_code.dart' as response_check_sms;
import '../response_body/generated/id_duplicate.dart' as response_id_duplicate;
import '../response_body/generated/find_id.dart' as response_find_id;
import '../response_body/generated/password_change.dart' as response_password_change;
import '../response_body/generated/agreements.dart' as response_agreements;
import 'logic/fcm_controller.dart';

class AccountController extends IController {
  Future<LoginStruct> login(BuildContext context, String? id, String? password,) async {
    LoginState loginState = LoginState.None;
    IdCheckState idCheckState = IdCheckState.None;
    PasswordCheckState passwordCheckState = PasswordCheckState.None;
    if(id == null || id.isEmpty){
      loginState = LoginState.id;
      idCheckState = IdCheckState.Empty;
      return LoginStruct(loginState: loginState, id: idCheckState, password: passwordCheckState);
    }else if(password == null || password.isEmpty){
      loginState = LoginState.password;
      passwordCheckState = PasswordCheckState.Empty;
      return LoginStruct(loginState: loginState, id: idCheckState, password: passwordCheckState);
    }
    String? mode = "";
    switch (selectedAccountType) {
      case AccountType.GUARDIAN:
        mode = "GUARDIAN";
        break;
      case AccountType.SENIOR:
        mode = "SENIOR";
        break;
      case null:
        // TODO: Handle this case.
        throw UnimplementedError();
    }
    var request = Request(
        Login, request_login.Login(id: id!, password: password!, mode: mode));
    var response = await sendHttp(
        context, request, response_login.Login.fromJson);
    if(response.statusCode == 200){
      var tokenData = TokenData(accessToken: response.body!.data!.accessToken!, refreshToken: response.body!.data!.refreshToken!);
      getController<TokenController>().setToken(tokenData);
      getController<FCMController>().saveToken(context);
      getController<FCMController>().test(context);
      getController<UserController>().alertMax = response.body!.data!.alertMax;
      await getController<UserController>().getUserInfo(context);
      loginState = LoginState.success;
    }else if(response.statusCode == 404){
      loginState = LoginState.id;
      idCheckState = IdCheckState.NotExist;
    }else if(response.statusCode == 401){
      loginState = LoginState.password;
      passwordCheckState = PasswordCheckState.NotSame;
    }
    return LoginStruct(loginState: loginState, id: idCheckState, password: passwordCheckState);
  }
  Future<bool> signup(
      BuildContext context,
      String id,
      String password,
      String helperPhone,
      String helperName,
      String seniorPhone,
      String seniorName,
      String seniorAge,
      String relation,
      String alertMax,
      String ignoreCnt,
      bool pushAgree,
      bool voiceAgree,
      bool backgroundAgree,
      ) async {
    final numberOnly = RegExp(r'\d+').stringMatch(ignoreCnt);

    int? cnt = numberOnly != null ? int.tryParse(numberOnly) : 0;
    var age = int.parse(seniorAge);
    String alert = "";
    switch (alertMax){
      case "30분":
        alert = "MINUTES_30";
        break;
      case "60분":
        alert = "MINUTES_60";
        break;
    }
    var request = Request(
        SignUp, request_signup.SignUp(loginId: id, password: password, guardianName: helperName, guardianPhone: helperPhone, seniorName: seniorName, seniorAge: age, seniorPhone: seniorPhone, relation: relation, alertMax: alert, ignoreCnt: cnt!, pushAgreement: pushAgree, voiceAgreement: voiceAgree, backgroundAgreement: backgroundAgree));
    var response = await sendHttp(
        context, request, response_signup.SignUp.fromJson);
    if(response.statusCode == 201){
      print("회원가입 성공");
      return true;
    }else{
      print("회원가입 실패");
      return false;
    }
  }
  Future<PhoneState> sandSMS(BuildContext context, String number,) async {
    if(number.isEmpty){
      return PhoneState.NotSameType;
    }else{
      var request = Request(
          SendSms, request_send_sms.SendSms(phoneNumber: number));
      var response = await sendHttp(
          context, request, response_send_sms.SendSms.fromJson);

      if (response.statusCode == 201) {
        print("success");
        print(response.body?.data);
        return PhoneState.Send;
      }
    }
    return PhoneState.Fail;
  }
  Future<PhoneState> checkSMSCode(BuildContext context, String number, String? code,) async {
    print("checkSMSCode");
    if(code == null || code.isEmpty){
      return PhoneState.Fail;
    }else{
      var request = Request(
          CheckSmsCode, request_check_sms.CheckSmsCode(phoneNumber: number, code: code));
      var response = await sendHttp(
          context, request, response_check_sms.CheckSmsCode.fromJson);
      if(response.body!.data!.isVerified!){
        return PhoneState.Confirm;
      }else{
        return PhoneState.Fail;
      }
    }
  }

  Future<IdCheckState> checkIdDuplication(BuildContext context, String? id,) async {
    // 정규식: 영문, 숫자만 허용 (띄어쓰기 및 특수문자 금지)
    final validIdRegExp = RegExp(r'^[a-zA-Z0-9]+$');
    if(id == null || id.isEmpty){
      return IdCheckState.Empty;
    }else if(!validIdRegExp.hasMatch(id)){
      return IdCheckState.Special;
    }else if(id.length < 2 || id.length > 16){
      return IdCheckState.Length;
    }else{
      var request = Request(
          IdDuplicate, request_id_duplicate.IdDuplicate(id: id));
      var response = await sendHttp(
          context, request, response_id_duplicate.IdDuplicate.fromJson);
      if(response.isSuccess()){
        if(response.body!.data!.isDuplicate!){
          return IdCheckState.DuplicationCheck;
        }else{
          return IdCheckState.Confirm;
        }
      }
      return IdCheckState.DuplicationCheck;
    }
  }
  Future<Signup3Struct> signupThirdCheck(BuildContext context, String? id, String? password, String? passwordCheck, String? name,) async {
    var signup3State = Signup3State.None;
    var idState = IdCheckState.None;
    var passwordState = PasswordCheckState.None;
    var passwordCheckState = PasswordCheckState.None;
    var nameCheck = true;
    var success = false;
    if(!isValidPassword(password!)){
      signup3State = Signup3State.Password;
      passwordState = PasswordCheckState.NotSameType;
      print("형식에 맞지않음");
    }else if(passwordCheck == null || passwordCheck.isEmpty){
      signup3State = Signup3State.PasswordCheck;
      passwordCheckState = PasswordCheckState.Empty;
      print("빔");
    }else if(passwordCheck != password){
      signup3State = Signup3State.PasswordCheck;
      passwordCheckState = PasswordCheckState.NotSame;
      print("같지않음");
    }else if(name == null || name.isEmpty){
      signup3State = Signup3State.Name;
      nameCheck = false;
      print("이름 빔");
    }else{
      signup3State = Signup3State.Confirm;
      success = true;
      print("성공");
    }
    return Signup3Struct(state: signup3State, id: idState, password: passwordState, passwordCheck: passwordCheckState, name: nameCheck, success: success);
  }

  bool isValidPassword(String password) {
    int matchCount = 0;
    if (password.length >= 8) {
      matchCount++;
    }else{
      print("비밀번호는 8자 이상이어야 합니다.");
    }

    // 조건별 정규식
    final hasUpperOrLower = RegExp(r'[a-zA-Z]');            // 영문 대소문자
    final hasDigit = RegExp(r'[0-9]');                      // 숫자
    final hasSpecial = RegExp(r'[!@#$%^&*]');            // 특수문자


    if (hasUpperOrLower.hasMatch(password)) matchCount++;
    if (hasDigit.hasMatch(password)) matchCount++;
    if (hasSpecial.hasMatch(password)) matchCount++;

    if (matchCount < 2) {
      print("비밀번호는 영문, 숫자, 특수문자 중 2가지 이상 조합이어야 합니다.");
      return false;
    }

    return true;
  }

  Future<Signup4Struct> signupForthCheck(BuildContext context, String? name, int? age, String? relation, String? phone,) async {
    var nameCheck = true;
    var ageCheck = true;
    var relationCheck = true;
    var phoneCheck = true;
    var success = false;
    if (name == null || name.isEmpty){
      nameCheck = false;
    }else if(age == null){
      ageCheck = false;
    }else if(relation == null || relation.isEmpty){
      relationCheck = false;
    }else if(phone == null || phone.isEmpty){
      phoneCheck = false;
    }else{
      success = true;
    }
    return Signup4Struct(name: nameCheck, age: ageCheck, relation: relationCheck , phone: phoneCheck, success: success);
  }

  Future<FindIdStruct> findId(BuildContext context, String phone,) async {
    var idState = IdCheckState.None;
    var id = "";
    var request = Request(
        FindId, request_find_id.FindId(phoneNumber: phone));
    var response = await sendHttp(
        context, request, response_find_id.FindId.fromJson);
    if(response.statusCode == 200){
      print("아이디 조회 완료");
      idState = IdCheckState.Confirm;
      id = response.body!.loginId!;
    }else if(response.statusCode == 404){
      print("아이디 조회 실패");
      idState = IdCheckState.NotExist;
    }
    return FindIdStruct(state: idState, id: id);
  }
  Future<PasswordChangeState> passwordChange(
      BuildContext context,
      String? password,
      String? passwordCheck,
      String? id,
      ) async {
    if (password == null || password.isEmpty) {
      return PasswordChangeState.passwordEmpty;
    } else if (!isValidPassword(password)) {
      return PasswordChangeState.notSameType;
    } else if (passwordCheck == null || passwordCheck.isEmpty) {
      return PasswordChangeState.passwordCheckEmpty;
    } else if (passwordCheck != password) {
      return PasswordChangeState.notSame;
    }
    var request = Request(
        PasswordChange,
        request_password_change.PasswordChange(id: id!, password: password!));
    var response = await sendHttp(
        context, request, response_password_change.PasswordChange.fromJson);
    if (response.statusCode == 204) {
      return PasswordChangeState.success;
    } else if (response.statusCode == 409) {
      return PasswordChangeState.same;
    } else {
      return PasswordChangeState.None;
    }
  }
  Future<bool> checkAgree(BuildContext context, bool first, bool second, bool third) async {
    if (first == false || second == false || third == false){
      return false;
    }
    var request = Request(
        Agreements,
        request_agreements.Agreements(agreeToPersonal: first, agreeToVoice: second, agreeToBackground: third, agreeToAll: true));
    var response = await sendHttp(
        context, request, response_agreements.Agreements.fromJson);
    if(response.statusCode == 200){
      return true;
    }else if (response.statusCode == 404){
      // TODO reissue or login page
      return false;
    }else if (response.statusCode == 400){
      return false;
    }else{
      return false;
    }
  }
}