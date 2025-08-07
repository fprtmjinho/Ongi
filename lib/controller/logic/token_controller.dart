import 'dart:async';
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:ongi_file_util/token_util.dart' as token_util;
import '../controller_manager.dart';
import 'package:ongi/response_object/export/export.gen.dart';
class TokenController extends IController {
  TokenData? tokenData;
  // Completer<bool>? _reissueCompleter;
  @override
  Future<void> init() async {

  }
  Future<String?> getAccessToken(BuildContext? context, Type requestType) async {
    if (/*requestType == ReissueToken || */tokenData == null ||
        tokenData!.accessToken.isEmpty) {
      return null;
    }
    return tokenData?.accessToken;
  }
  //
  void setToken(TokenData tokenData) {
    TokenData newTokenData = TokenData(
        accessToken: tokenData.accessToken,
        refreshToken: tokenData.refreshToken,);

    this.tokenData = newTokenData;

    token_util.writeTokens(jsonEncode(newTokenData.toJson()));
  }

  bool isValidRefreshToken() {
    return tokenData != null
        && tokenData!.refreshToken.isNotEmpty;
  }
  //
  void deleteToken() {
    token_util.deleteTokens();
    tokenData = null;
  }
  //
  // Future<void> reissueToken(BuildContext? context) async {
  //   if (_reissueCompleter != null) {
  //     bool result = await _reissueCompleter!.future;
  //     if (!result) {
  //       throw TokenException();
  //     }
  //     return;
  //   }
  //
  //   _reissueCompleter = Completer<bool>();
  //   await _reissueToken(context);
  //   _reissueCompleter?.complete(true);
  //   _reissueCompleter = null;
  // }
  //
  // Future<void> _reissueToken(BuildContext? context) async {
  //   var request = Request(
  //       ReissueToken,
  //       request_token.Token(refreshToken: tokenData!.refreshToken));
  //   var response = await sendHttp(
  //       context, request, response_login.Login.fromJson, showLoadingOverlay: false);
  //   if (response.isSuccess()) {
  //     setToken(response.body!.result!.tokenData);
  //   }
  //   else {
  //     if (response.code() == ErrorCode.INVALID_TOKEN.code
  //         || response.code() == ErrorCode.TOKEN_NOT_MATCHED.code) {
  //
  //       _reissueCompleter?.complete(false);
  //       _reissueCompleter = null;
  //       throw TokenException();
  //     }
  //     else {
  //       await _reissueToken(context);
  //     }
  //   }
  // }
}