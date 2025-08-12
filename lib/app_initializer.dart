import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:ongi/state/account_type.dart';
import 'package:ongi_network/network.dart' as network;

import 'controller/controller_manager.dart';
import 'controller/logic/token_controller.dart';
import 'controller/my_info_controller.dart';
import 'custom_code/actions/index.dart';
import 'network/event_listener.dart';
import 'network/network_provider.dart';

Future<void> initialize({required BuildContext context}) async {
  await dotenv.load();

  network.init(NetworkEventListener(), NetworkProvider());

  registerController();
  await initController();

  bool isLogin = getController<TokenController>().isValidRefreshToken();
  if (isLogin) {
    await getController<MyInfoController>().getInfo(context);

    // bool consume = await getController<FCMController>().consumeInitMessage();
    // if (!consume) {
    //
    // }
  } else {}
}
