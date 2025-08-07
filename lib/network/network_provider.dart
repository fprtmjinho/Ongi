import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:ongi_platform_util/platform.dart';
import 'package:ongi_network/enums.dart';
import 'package:ongi_network/network_provider.dart' as network;

import '../api/api_definitions.gen.dart';
import '../controller/controller_manager.dart';
import '../controller/logic/token_controller.dart';
import 'error_code.dart';

class NetworkProvider extends network.NetworkProvider {
  @override
  Future<String?> getAccessToken(BuildContext? context, Type requestType) =>
      getController<TokenController>().getAccessToken(context, requestType);

  @override
  String getEndPoint(Type requestType) {
    final endPoint = apiEndPointMap[requestType];
    if (endPoint == null) {
      log('endPoint is null, Please run build_runner build');
    }
    return endPoint ?? '';
  }

  @override
  HttpMethod getHttpMethod(Type requestType) {
    final httpMethod = apiMethodMap[requestType];
    if (httpMethod == null) {
      log('httpMethod is null, Please run build_runner build');
    }
    return httpMethod ?? HttpMethod.POST;
  }

  @override
  String getServerAddress() {
    var serverAddr = dotenv.env['SERVER_ADDRESS'];
    if (serverAddr == null) {
      log('serverAddr is null, Please add env value');
      return '';
    }

    if (Platform.isAndroid()) {
      serverAddr = serverAddr.replaceAll('localhost', '10.0.2.2');
    }

    return serverAddr;
  }

  @override
  bool isSuccess(int code) {
    return getErrorCode(code).isSuccess;
  }
}