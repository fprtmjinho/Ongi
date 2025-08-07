import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ongi/backend/schema/enums/login_state.dart';
import 'package:ongi/controller/account_controller.dart';
import 'package:ongi/generated_by_flutter_flow/pages/account/password_change2/password_change2_widget.dart';

import '../../backend/schema/enums/enums.dart';
import '../../backend/schema/structs/index.dart';
import '../../controller/controller_manager.dart';

Future<LoginStruct> login(
    BuildContext context,
    String? id,
    String? password,
    ) async {
  return await getController<AccountController>().login(context, id, password);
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
  return await getController<AccountController>().signup(context, id, password, helperPhone, helperName, seniorPhone, seniorName, seniorAge, relation, alertMax, ignoreCnt, pushAgree, voiceAgree, backgroundAgree);
}

Future<PasswordChangeState> passwordChange(
    BuildContext context,
    String? password,
    String? passwordCheck,
    String? id,
    ) async {
  return await getController<AccountController>().passwordChange(context, password, passwordCheck, id);
}

Future<bool> checkAgree(
    BuildContext context,
    bool first,
    bool second,
    bool third,
    AgreeState state,
    ) async {
  return await getController<AccountController>().checkAgree(context, first, second, third);
}

Future<PhoneState> sandSMS(
    BuildContext context,
    String number,
    ) async {
  return await getController<AccountController>().sandSMS(context, number);
}

Future<PhoneState> checkSMSCode(
    BuildContext context,
    String? code,
    String number,
    ) async {
  return await getController<AccountController>().checkSMSCode(context, number, code);
}


Future<IdCheckState> checkIdDuplication(
    BuildContext context,
    String? id,
    ) async {
  return await getController<AccountController>().checkIdDuplication(context, id);
}

Future<Signup3Struct> signupThirdCheck(
    BuildContext context,
    String? id,
    String? password,
    String? passwordCheck,
    String? name,
    ) async {
  return await getController<AccountController>().signupThirdCheck(context, id, password, passwordCheck, name);
}
Future<Signup4Struct> signupForthCheck(
    BuildContext context,
    String? name,
    int? age,
    String? relation,
    String? phone,
    ) async {
  return await getController<AccountController>().signupForthCheck(context, name, age, relation, phone);
}

Future<FindIdStruct> findId(
    BuildContext context,
    String phone,
    ) async {
  return await getController<AccountController>().findId(context, phone);
}
Future movePasswordChangePage(
    BuildContext context,
    String id,
    ) async {
  context.pushReplacement('/password-change2/${id}');
}
