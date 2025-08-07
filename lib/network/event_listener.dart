
import 'package:flutter/cupertino.dart';
import 'package:ongi_network/network.dart';
import 'package:ongi_network/status_code.dart';
import 'package:ongi_network/network_event_listener.dart' as network;
import '../utils/widget_util.dart';
import 'error_code.dart';

class NetworkEventListener extends network.NetworkEventListener {

  @override
  void onEventResponse(BuildContext? context, Response<ResponseBody> response) {
    if (context == null || !context.mounted) {
      return;
    }

    if (response.statusCode == null) {
      return;
    }

    switch (response.statusCode) {
      case StatusCode.success:
      case StatusCode.badRequest:
      case StatusCode.unauthorized:
        if (!response.isSuccess()) {
          processResultCode(context, response.code());
        }
        break;
      case StatusCode.connectionTimeout:
        showDialog(context, title: 'error', content: 'connectionTimeout:${response.statusCode}');
        break;
      case StatusCode.sendTimeout:
        showDialog(context, title: 'error', content: 'sendTimeout:${response.statusCode}');
        break;
      case StatusCode.receiveTimeout:
        showDialog(context, title: 'error', content: 'receiveTimeout:${response.statusCode}');
        break;
      case StatusCode.badCertificate:
        showDialog(context, title:'error', content: 'badCertificate:${response.statusCode}');
        break;
      case StatusCode.badResponse:
        showDialog(context, title: 'error', content: 'badResponse:${response.statusCode}');
        break;
      case StatusCode.cancel:
        showDialog(context, title: 'error', content: 'cancel:${response.statusCode}');
        break;
      case StatusCode.connectionError:
        showDialog(context, title: 'error', content: 'connectionError:${response.statusCode}');
        break;
      case StatusCode.unknown:
        showDialog(context, title: 'error', content: 'unknown:${response.statusCode}');
        break;
      case StatusCode.forbidden:
        showDialog(context, title: 'error', content: 'forbidden:${response.statusCode}');
        break;
      case StatusCode.notFound:
        showDialog(context, title: 'error', content: 'notFound:${response.statusCode}');
        break;
      case StatusCode.internalServerError:
        showDialog(context, title: 'error', content: 'internalServerError:${response.statusCode}');
        break;
      default:
        showDialog(context, title: 'error', content: '${response.statusCode}');
    }
  }

  void processResultCode(BuildContext context, int code) {
    ErrorCode errorCode = getErrorCode(code);
    if (errorCode.handleMethod == HandleMethod.Dialog) {
      showDialog(
          context, title: 'error', content: '${errorCode.message}[$errorCode]');
    }
    else if (errorCode.handleMethod == HandleMethod.MoveLoginPage) {
      // getController<LoginController>().moveToLoginPageAndDeleteToken();
    }
  }
}