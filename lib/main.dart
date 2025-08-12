import 'dart:async';
import 'dart:developer' as dev;
import 'dart:io';
import 'package:url_launcher/url_launcher.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_live_activities/flutter_live_activities.dart';
import 'package:go_router/go_router.dart';
import 'package:ongi/app_initializer.dart';
import 'package:ongi/app_state.dart';
import 'package:ongi/flutter_flow/flutter_flow.dart';
import 'package:ongi/generated_by_flutter_flow/pages/splash_screen/splash_screen_widget.dart';
import 'package:ongi/routes/app_router.dart';
import 'package:ongi/routes/helpers_router.dart';
import 'package:ongi/routes/senior_router.dart';
import 'package:ongi/state/account_type.dart';
import 'package:provider/provider.dart';
import 'models/signup_form_model.dart';
import 'package:ongi/state/account_type.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'services/live_activity_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    // options: DefaultFirebaseOptions.currentPlatform
  );
  runApp(
    ChangeNotifierProvider(create: (_) => FFAppState(), child: const MyApp()),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final FlutterLiveActivities _liveActivities = FlutterLiveActivities();
  StreamSubscription<dynamic>? _subscription;

  @override
  void initState() {
    super.initState();
    if (!Platform.isIOS) return;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final live = LiveActivityService();
      if (await live.isEnabled()) {
        await live.start(
          subtitle: '혈압약 드실 시간이에요',
          timeText: '오전 7:00',
          deepLink: 'fla://call?number=010-2141-0530',
        );
      }
    });

    // iOS에서만 딥링크 수신 리스너 활성화
    _subscription ??= _liveActivities.uriStream().listen((dynamic uri) async {
      final u = uri is Uri ? uri : Uri.parse(uri.toString());
      dev.log('deeplink uri: $u');

      if (u.scheme == 'fla' && u.host == 'call') {
        final number = u.queryParameters['number'] ?? '010-2141-0530'; // 기본값
        final telUri = Uri(scheme: 'tel', path: number);

        if (await canLaunchUrl(telUri)) {
          await launchUrl(telUri); // iOS에서 전화 앱 열리고 통화 확인 팝업
        } else {
          dev.log('Cannot launch tel: $telUri');
        }
      }
    });
    restartApp = () => setState(() {}); // 상태 변경 시 앱 재시작
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    initialize(context: context);
    return MaterialApp(
      title: 'Ongi App',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ko'), // 👉 앱 언어를 한국어로 설정
      supportedLocales: const [
        Locale('ko'), // 한국어
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: SplashScreenWidget(),
    );
  }
}
