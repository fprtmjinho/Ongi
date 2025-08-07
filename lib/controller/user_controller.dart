import 'package:flutter/material.dart';
import 'package:ongi/api/api_definitions.dart';
import 'package:ongi/backend/schema/enums/enums.dart';
import 'package:ongi/backend/schema/structs/user_data_struct.dart';
import 'package:ongi/controller/controller_manager.dart';
import 'package:ongi_network/network.dart';

import '../response_body/generated/get_current_user.dart' as response_get_current_user;

class UserController extends IController {
  response_get_current_user.Result? userData;
  String? alertMax;

  Future getUserInfo(BuildContext context) async {
    var request = Request(
        GetCurrentUser, EmptyRequestBody());
    var response = await sendHttp(
        context, request,
        response_get_current_user.GetCurrentUser.fromJson);
    if(response.statusCode == 200){
      userData = response.body!.data!;
    }
  }
  UserDataStruct getUserData() {
    final data = UserDataStruct(
        id: userData!.id,
        loginId: userData!.loginId,
        guardianName: userData!.guardianName,
        seniorName: userData!.seniorName,
        isSenior: userData!.isSenior,
        senior: userData!.isSeniorServiceAgreed,
        guardian: userData!.isGuardianServiceAgreed
    );
    return data;
  }
}