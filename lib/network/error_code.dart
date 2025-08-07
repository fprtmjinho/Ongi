enum ErrorCode{
  None,
  SUCCESS
}
enum HandleMethod{
  None,
  Dialog,
  MoveLoginPage,
}
ErrorCode getErrorCode(int code){
  switch (code){
    case 1000: return ErrorCode.SUCCESS;
  }
  return ErrorCode.SUCCESS;
}

extension ErrorCodeExtension on ErrorCode{
  int get code {
    switch (this) {
      case ErrorCode.SUCCESS:
        return 1000;
      default:
        return -1;
    }
  }

  String? get message {
    switch (this) {
      case ErrorCode.SUCCESS:
        return "요청에 성공하였습니다";
      default:
        return null;
    }
  }

  bool get isSuccess {
    switch (this) {
      case ErrorCode.SUCCESS:
        return true;
      default:
        return false;
    }
  }

  HandleMethod get handleMethod {
    switch (this) {
      case ErrorCode.SUCCESS:
        return HandleMethod.None;
      default:
        return HandleMethod.Dialog;
    }
  }
}