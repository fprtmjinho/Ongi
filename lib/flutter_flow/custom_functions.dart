export 'package:ongi/custom_code/actions/index.dart';

// TODO : 오늘 날짜 yyyy.mm.dd 형식으로 반환
String getTodayString(){
  DateTime now = DateTime.now();

  String twoDigits(int n) => n.toString().padLeft(2, '0');

  return '${now.year}.${twoDigits(now.month)}.${twoDigits(now.day)}';
}

String getSeniorString() {
  final now = DateTime.now();
  return '${now.year}년 ${now.month}월 ${now.day}일이에요';
}