import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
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
  @override
  void initState() {
    super.initState();
    restartApp = () => setState(() {}); // 상태 변경 시 앱 재시작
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
