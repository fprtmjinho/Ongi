import 'package:flutter/material.dart';
import 'package:ongi/backend/schema/enums/enums.dart';
import 'package:ongi/generated_by_flutter_flow/pages/account/find_id/find_id_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/account/login/login_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/account/password_change1/password_change1_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/account/password_change2/password_change2_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/account/signup/signup_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/account_select_screen/account_select_screen_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/helper_main/helper_home/helper_home_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/helper_main/setting_voice/setting_voice_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/senior_main/senior_agree/senior_agree_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/splash_loading_screen/splash_loading_screen_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/splash_screen/splash_screen_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/voice/voice_widget.dart';
import 'package:ongi/home/helper_main_page.dart';
import 'package:ongi/home/senior_main_page.dart';

import '../../controller/controller_manager.dart';
import '../../controller/logic/alarm_controller.dart';
import '../../controller/user_controller.dart';

Future<void> movePage(BuildContext context, String routeName, int delay, Unit unit, {String? id}) async {
  Future<void> navigate() async {
    switch (routeName) {
      case '/login':
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const LoginWidget()),
        );
        break;
      case '/guardian-home':
        await Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => HelperMainPageView(helperMainPageTap: EHelperMainPageTap.Home)),
              (route) => false,
        );
        break;
      case '/setting-voice':
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => SettingVoiceWidget()),
        );
        break;
      case '/voice':
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => VoiceWidget()),
        );
        break;
      case '/senior-agree':
        await Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const SeniorAgreeWidget()),
              (route) => false,
        );
        break;
      case '/senior-home':
        await Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => SeniorMainPageView(seniorMainPageTap: ESeniorMainPageTap.Setting)),
              (route) => false,
        );
        break;
      case '/find-ID':
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const FindIdWidget()),
        );
        break;
      case '/password-change':
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const PasswordChange1Widget()),
        );
        break;
      case '/password-change2':
        if (id == null) {
          debugPrint("Error: 'id' required for /password-change2");
          break;
        }
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => PasswordChange2Widget(id: id)),
        );
        break;
      case '/signup':
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SignupWidget()),
        );
        break;
      case '/splash':
        await Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const SplashScreenWidget()),
              (route) => false,
        );
        break;
      case '/splash-loading':
        await Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const SplashLoadingScreenWidget()),
              (route) => false,
        );
        break;
      case '/account-select':
        await Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const AccountSelectScreenWidget()),
              (route) => false,
        );
        break;
      default:
        debugPrint('Unhandled route: $routeName');
        break;
    }
  }

  switch (unit) {
    case Unit.MilliSecond:
      Future.delayed(Duration(milliseconds: delay), navigate);
      break;
    case Unit.Second:
      Future.delayed(Duration(seconds: delay), navigate);
      break;
    case Unit.None:
      await navigate();
      break;
  }
}

Future<void> moveHomePage(BuildContext context) async {
  String routeName;

  if (selectedAccountType == AccountType.SENIOR) {
    final userData = getController<UserController>().userData;
    if (userData?.isSeniorServiceAgreed == true) {
      routeName = "/senior-home";
      await getController<AlarmController>().getVoice(context);
    } else {
      routeName = "/senior-agree";
    }
  } else if (selectedAccountType == AccountType.GUARDIAN) {
    routeName = "/guardian-home";
  } else {
    debugPrint("Unknown account type");
    return;
  }

  await movePage(context, routeName, 0, Unit.None);
}
