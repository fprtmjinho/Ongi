import 'package:flutter/cupertino.dart';
import 'package:ongi_network/enums.dart';

abstract class NetworkProvider {
  String getServerAddress();
  HttpMethod getHttpMethod(Type requestType);
  String getEndPoint(Type requestType);
  Future<String?> getAccessToken(BuildContext? context, Type requestType);
  bool isSuccess(int code);
}