import 'package:flutter/cupertino.dart';
import 'network.dart';

abstract class NetworkEventListener {
  void onEventResponse(BuildContext? context, Response response);
}

