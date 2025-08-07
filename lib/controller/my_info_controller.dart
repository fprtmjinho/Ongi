import 'package:flutter/cupertino.dart';
import 'package:ongi_file_util/file_util.dart';
import 'package:ongi_network/network.dart';

import '../backend/schema/structs/index.dart';
import '../flutter_flow/uploaded_file.dart';
import '../utils/widget_util.dart';
import 'controller_manager.dart';

class MyInfoController extends IController {
  // MyInfoData? myInfoData;

  Future<bool> getInfo(BuildContext context) async {
    // var request = Request(MyInfo, EmptyRequestBody());
    // var response = await sendHttp(context, request, response_my_info.MyInfo.fromJson);
    //
    // if (response.isSuccess()) {
    //   myInfoData = response.body!.result!.myInfo;
    //   return true;
    // }
    return false;
  }
  MyInfoDataStruct getMyProfile() {
    final myProfile = MyInfoDataStruct(
        memberId: 1,// TODO : network 통신 후 내 프로필 정보 가져오기
        );
    return myProfile;
  }
  //
  // ProfileStruct getMyProfileStruct() {
  //   var profileStruct = ProfileStruct();
  //   profileStruct.memberId = myInfoData?.memberId ?? 0;
  //   profileStruct.profileImageUrl = myInfoData?.profileImageUrl ?? '';
  //   profileStruct.nickname = myInfoData?.nickname ?? '';
  //   profileStruct.email =  myInfoData?.email ?? '';
  //
  //   return profileStruct;
  // }
  //
  // Future<bool> editInfo(BuildContext context, String? nickname, FFUploadedFile? uploadImage,) async {
  //   if (nickname == null || nickname.isEmpty) {
  //     nickname = myInfoData?.nickname;
  //   }
  //
  //   if (nickname != null) {
  //     if (nickname.length <= 1) {
  //       showDialog(context,
  //           title: '',
  //           content: getController<DesignDataController>().getStringOrDefault('nickname_too_short'));
  //       return false;
  //     }
  //     else if (nickname.length > 10) {
  //       showDialog(context,
  //           title: '',
  //           content: getController<DesignDataController>().getStringOrDefault('nickname_too_long'));
  //       return false;
  //     }
  //   }
  //
  //   String? imageExtension;
  //   if (uploadImage != null && uploadImage.bytes != null && uploadImage.name != null) {
  //     imageExtension = fileExtensionFromPath(uploadImage.name!);
  //   }
  //
  //   var request = Request(
  //       MyInfoEdit, request_my_info_edit.MyInfoEdit(
  //       nickname: nickname, profileImageExtension: imageExtension));
  //
  //   var response = await sendHttp(context, request, response_my_info_edit.MyInfoEdit.fromJson);
  //   if (response.isSuccess()) {
  //     myInfoData = response.body?.result?.myInfo;
  //
  //     String? url =  response.body?.result?.preSignedUrl?.preSignedUrl;
  //     if (url != null && uploadImage != null && uploadImage.bytes != null) {
  //       var request = FileUploadRequest(url, uploadImage.bytes!);
  //       var response = await sendHttp(context, request, EmptyResponseBody.fromJson);
  //
  //       return response.isSuccess();
  //     }
  //
  //     return response.isSuccess();
  //   }
  //
  //   return false;
  // }
}