import 'package:ongi/controller/helper_home_controller.dart';
import 'package:ongi/controller/helper_record_controller.dart';
import 'package:ongi/controller/helper_schedule_controller.dart';
import 'package:ongi/controller/logic/alarm_controller.dart';
import 'package:ongi/controller/logic/fcm_controller.dart';
import 'package:ongi/controller/logic/step_counter_controller.dart';
import 'package:ongi/controller/logic/token_controller.dart';
import 'package:ongi/controller/senior_home_controller.dart';

import 'account_controller.dart';
import 'my_info_controller.dart';
import 'user_controller.dart';

void registerController() {
  ControllerManager.registerController(FCMController());
  ControllerManager.registerController(TokenController());
  ControllerManager.registerController(AlarmController());
  ControllerManager.registerController(AccountController());
  ControllerManager.registerController(UserController());
  ControllerManager.registerController(HelperHomeController());
  ControllerManager.registerController(HelperRecordController());
  ControllerManager.registerController(HelperScheduleController());
  ControllerManager.registerController(MyInfoController());
  ControllerManager.registerController(SeniorHomeController());
  ControllerManager.registerController(StepCounterController());
}

Future<void> initController() async {
  await ControllerManager.initController();
}

T getController<T extends IController>() {
  return ControllerManager.getController<T>();
}

class IController {
  Future<void> init() async {}
}

class ControllerManager {
  static Map<Type, IController> controllers = {};

  static T getController<T extends IController>() {
    if (controllers.containsKey(T)) {
      return controllers[T] as T;
    }
    throw Exception('Controller of type $T not found');
  }

  static Future<void> initController() async {
    for (var controller in controllers.values) {
      await controller.init();
    }
  }

  static void registerController<T extends IController>(T controller) {
    controllers[T] = controller;
  }
}
