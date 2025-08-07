import 'network.dart';

//TODO : code string으로 변경해야함
class Response<T extends ResponseBody> {
  int? statusCode;
  String? statusMessage;
  T? body;

  Response(this.body, this.statusCode, this.statusMessage);
  bool isSuccess() {
    if (T == EmptyResponseBody) {
      return true;
    }

    int intCode = code();
    if (intCode == -1) return false;

    return provider?.isSuccess(intCode) ?? false;
  }

  int code() => body?.code ?? -1;
}
