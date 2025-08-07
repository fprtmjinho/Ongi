import 'dart:collection';
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:dio/dio.dart' as dio_package;
import 'package:ongi_file_util/file_util.dart';
import 'package:http_parser/http_parser.dart';

import 'enums.dart';
import 'network.dart';

class Request<T extends RequestBody> {
  T body;
  Type requestType;
  Request(this.requestType, this.body);

  HttpMethod httpMethod() => provider?.getHttpMethod(requestType) ?? HttpMethod.POST;
  String endPoint() => provider?.getEndPoint(requestType) ?? '';
  Map<String, dynamic> toJsonMap() => body.toJson();

  String contentType() => 'application/json';
  Object? getData() => toJsonMap();
  Future<String?> getAccessToken(BuildContext? context) async => await provider?.getAccessToken(context, requestType);
}

class MultiPartRequest extends Request {

  dio_package.FormData? formData;
  HashMap<String, dynamic> dataMap = HashMap();

  MultiPartRequest(super.requestType, super.body);

  //String jsonPartName;
  //MultiPartRequest(super.requestType, super.body, this.jsonPartName);

  Future<void> addFileFromPath(String name, String path) async {
    addFileFromBytes(name, await bytesFromPath(path), filename: fileNameFromPath(path));
  }

  void addFileFromBytes(String name, Uint8List bytes, { String? filename }) {
    final newFile = dio_package.MultipartFile.fromBytes(bytes, filename: filename);

    if (dataMap.containsKey(name)) {
      var data = dataMap[name];
      if (data is List) {
        data.add(newFile);
      } else {
        dataMap[name] = [data, newFile];
      }
    }
    else {
      dataMap[name] = newFile;
    }
  }

  @override
  String contentType() => 'multipart/form-data';

  @override
  Object? getData() {
    dataMap[body.runtimeType.toString()] = dio_package.MultipartFile.fromString(
        jsonEncode(toJsonMap()),
        contentType : MediaType('application', 'json'));

    return dio_package.FormData.fromMap(dataMap);
  }
}

class FileUploadRequest extends Request<EmptyRequestBody> {
  String url;
  Uint8List bytes;

  FileUploadRequest(this.url, this.bytes) : super(FileUploadRequest, EmptyRequestBody());

  @override
  String endPoint() => url;

  @override
  HttpMethod httpMethod() => HttpMethod.PUT;

  @override
  String contentType() => 'application/octet-stream';

  @override
  Object? getData() => bytes;

  @override
  Future<String?> getAccessToken(BuildContext? context) async => null;
}