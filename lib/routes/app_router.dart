import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ongi/backend/schema/enums/enums.dart';
import 'package:ongi/generated_by_flutter_flow/pages/account/find_id/find_id_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/account/login/login_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/account/password_change1/password_change1_widget.dart';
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

import '../generated_by_flutter_flow/pages/account/password_change2/password_change2_widget.dart';
import '../screens/Login/login_screen.dart';
import '../screens/Login/find_account_screen.dart';
import '../screens/Login/find_account_result_screen.dart';
import '../screens/SignUp/terms_screen.dart';
import '../screens/SignUp/signup_input_screen.dart';
import '../screens/SignUp/senior_info_screen.dart';
import '../screens/SignUp/meal_alert_screen.dart';
import '../screens/SignUp/medicine_schedule_screen.dart';
import '../screens/SignUp/alert_setting_screen.dart';
import '../screens/SignUp/voice_setting_screen.dart';
import '../screens/Splash/splash_screen.dart';
import '../screens/Splash/splash_loading_screen.dart';
import '../screens/Splash/account_select_screen.dart';

// 보호자용 화면
import '../screens/helpers/home_screen.dart';
import '../screens/helpers/alarm_screen.dart';

// 어르신용 화면
import '../screens/senior/senior_home_alarm.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    // 보호자용 홈 화면
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginWidget(),//const LoginScreen(),
    ),
    GoRoute(
      path: '/guardian-home',
      name: 'guardian_home',
      builder: (context, state) => HelperMainPageView(helperMainPageTap: EHelperMainPageTap.Home)//HelperHomeWidget(data: null)//const HomeScreen(),
    ),
    GoRoute(
        path: '/setting-voice',
        name: 'setting-voice',
        builder: (context, state) => SettingVoiceWidget()
    ),
    GoRoute(
        path: '/voice',
        name: 'voice',
        builder: (context, state) => VoiceWidget()
    ),
    GoRoute(
        path: '/senior-agree',
        name: 'senior_agree',
        builder: (context, state) => const SeniorAgreeWidget()
    ),
    GoRoute(
      path: '/senior-home',
      name: 'senior_home',
      builder: (context, state) => SeniorMainPageView(seniorMainPageTap: ESeniorMainPageTap.Setting)//const ElderHomeAlarm(),
    ),
    GoRoute(
      path: '/find-ID',
      name: 'find-ID',
      builder: (context, state) => const FindIdWidget(),
    ),
    GoRoute(
      path: '/password-change',
      name: 'password-change',
      builder: (context, state) => const PasswordChange1Widget(),
    ),
    GoRoute(
      path: '/password-change2/:id',
      name: 'password-change2',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return PasswordChange2Widget(id: id);
      },
    ),
    GoRoute(
      path: '/signup',
      name: 'signup',
      builder: (context, state) => const SignupWidget(),
    ),
    // GoRoute(
    //   path: '/signup/terms',
    //   name: 'terms',
    //   builder: (context, state) => const TermsScreen(),
    // ),
    // GoRoute(
    //   path: '/signup/signup-input',
    //   name: 'signup-input',
    //   builder: (context, state) => const SignupInputScreen(),
    // ),
    // GoRoute(
    //   path: '/signup/senior-info',
    //   name: 'senior-info',
    //   builder: (context, state) => const SeniorInfoScreen(),
    // ),
    // GoRoute(
    //   path: '/signup/meal-alert',
    //   name: 'meal-alert',
    //   builder: (context, state) => const MealAlertScheduleScreen(),
    // ),
    // GoRoute(
    //   path: '/signup/medicine-schedule',
    //   name: 'medicine-schedule',
    //   builder: (context, state) => const MedicineScheduleScreen(),
    // ),
    // GoRoute(
    //   path: '/signup/alert-setting',
    //   name: 'alert-setting',
    //   builder: (context, state) => const AlertSettingScreen(),
    // ),
    // GoRoute(
    //   path: '/signup/voice-setting',
    //   name: 'voice-setting',
    //   builder: (context, state) => const VoiceSettingScreen(),
    // ),

    // Splash
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashScreenWidget()//const SplashScreen(),
    ),
    GoRoute(
      path: '/splash-loading',
      builder: (context, state) => const SplashLoadingScreenWidget()//const SplashLoadingScreen(),
    ),
    GoRoute(
      path: '/account-select',
      builder: (context, state) => const AccountSelectScreenWidget()//const AccountSelectScreen(),
    ),
  ],
);
