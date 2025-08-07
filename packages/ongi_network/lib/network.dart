import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart' as dio_package;
import 'package:flutter/cupertino.dart';
import 'package:ongi_loading_overlay/ongi_loading_overlay.dart';
import 'package:ongi_network/exception.dart';
import 'package:ongi_network/request.dart';
import 'package:ongi_network/response.dart';

import 'network_event_listener.dart';
import 'network_provider.dart';
import 'enums.dart';
import 'status_code.dart';

export 'request.dart';
export 'response.dart';
export 'exception.dart';

NetworkEventListener? _eventListener;
NetworkProvider? provider;

void init(NetworkEventListener networkEventListener,
    NetworkProvider networkProvider) {
  _eventListener = networkEventListener;
  provider = networkProvider;
}

abstract class RequestBody {
  Map<String, dynamic> toJson();
}

class EmptyRequestBody extends RequestBody {
  @override
  Map<String, dynamic> toJson() => <String, dynamic>{};
}

abstract class ResponseBody {
  //////////////////////////////////////////////////////////////////////////////
  final int code;
  //////////////////////////////////////////////////////////////////////////////
  ResponseBody({required this.code});
}

class EmptyResponseBody extends ResponseBody {
  EmptyResponseBody({required super.code});
  factory EmptyResponseBody.fromJson(Map<String, dynamic> json) =>
      EmptyResponseBody(
        code: (json['code'] as num).toInt(),
      );
}

Future<Response<TResponse>>
    sendHttp<TRequest extends RequestBody, TResponse extends ResponseBody>(
        BuildContext? context,
        Request<TRequest> request,
        TResponse Function(Map<String, dynamic>) fromJson,
        {bool showLoadingOverlay = false}) async {
  dio_package.Response response;

  if (context != null && showLoadingOverlay) {
    LoadingOverlay().show(context);
  }

  try {
    response = await _sendRequest(context, request);
  } on dio_package.DioException catch (e) {
    response = createResponseOnError(e, context);
  } on TokenException catch (e) {
    log('[Network] Token Error');
    return Response(null, -1, 'Token Exception');
  }

  if (context != null && showLoadingOverlay) {
    LoadingOverlay().hide();
  }

  Response<TResponse> returnResponse;
  if (_isValidResponse(response)) {
    final responseBody = response.data;
    returnResponse = Response(
        responseBody is Map<String, dynamic> ? fromJson(responseBody) : null,
        response.statusCode,
        response.statusMessage);
    log('[Network] Response : $responseBody');
  } else {
    log('[Network] Error');
    log('[Network] StatusCode : ${response.statusCode}');
    log('[Network] StatusMessage : ${response.statusMessage}');
    returnResponse =
        Response(null, response.statusCode, response.statusMessage);
  }

  _eventListener?.onEventResponse(context, returnResponse);
  return returnResponse;
}

Future<dio_package.Response> _sendRequest<TRequest extends RequestBody>(
  BuildContext? context,
  Request<TRequest> request,
) async {
  final dio = dio_package.Dio();
  final uri = createUri(request);

  log('[Network] Request : ${request.endPoint()}');
  log('[Network] Data : ${jsonEncode(request.toJsonMap())}');

  Map<String, String> headers = {};
  final accessToken = await request.getAccessToken(context);
  if (accessToken != null) {
    headers['Authorization'] = 'Bearer $accessToken';
  }

  headers['Content-Type'] = request.contentType();

  dio.options.headers = headers;
  switch (request.httpMethod()) {
    case HttpMethod.GET:
      return dio.getUri(uri);
    case HttpMethod.POST:
      return dio.postUri(uri, data: request.getData());
    case HttpMethod.DELETE:
      return dio.deleteUri(uri);
    case HttpMethod.PATCH:
      return dio.patchUri(uri, data: request.getData());
    case HttpMethod.PUT:
      return dio.putUri(uri, data: request.getData());
  }
}

bool _isValidResponse(dio_package.Response response) {
  return response.statusCode == StatusCode.success ||
      response.statusCode == StatusCode.badRequest ||
      response.statusCode == StatusCode.unauthorized;
}

// TODO : method 통일되면 수정
Uri createUri<TRequest extends RequestBody>(Request<TRequest> request) {
  var url = request.endPoint();
  if (url.startsWith('/')) {
    url = '${provider?.getServerAddress()}$url';
  }

  switch (request.httpMethod()) {
    case HttpMethod.GET:
    case HttpMethod.DELETE:
      final jsonMap = request.toJsonMap();
      Map<String, String> queryParameter = Map<String, String>();
      jsonMap.forEach((k, v) {
        print(v);
        if (v != null) {
          queryParameter[k] = v.toString();
        }
      });
      return Uri.parse(url).replace(queryParameters: queryParameter);
    case HttpMethod.POST:
    case HttpMethod.DELETE:
    case HttpMethod.PATCH:
    case HttpMethod.PUT:
      return Uri.parse(url);
  }
}

dio_package.Response createResponseOnError(
    dio_package.DioException e, BuildContext? context) {
  if (e.response != null) {
    return e.response!;
  } else {
    return dio_package.Response(
      requestOptions: e.requestOptions,
      statusCode: e.type.index,
      statusMessage: '[${e.type}] ${e.message}',
    );
  }
}
