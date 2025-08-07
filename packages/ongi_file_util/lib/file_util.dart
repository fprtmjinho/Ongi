library ongi_file_util;

import 'package:flutter/services.dart';

String fileNameFromPath(String filePath) {
  return filePath.split('/').last;
}

String fileExtensionFromPath(String filePath) {
  return fileNameFromPath(filePath).split('.').last;
}

Future<Uint8List> bytesFromPath(String filePath) async {
  final byteData = await rootBundle.load(filePath);
  return byteData.buffer.asUint8List();
}