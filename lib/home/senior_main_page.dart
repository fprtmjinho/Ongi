import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ongi/controller/logic/alarm_controller.dart';
import 'package:ongi/controller/logic/step_counter_controller.dart';
import 'package:ongi/controller/senior_home_controller.dart';
import 'package:ongi/generated_by_flutter_flow/pages/senior_main/senior_health/senior_health_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/senior_main/senior_home/senior_home_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/senior_main/senior_setting/senior_setting_widget.dart';
import 'package:pedometer/pedometer.dart';

import '../backend/schema/enums/enums.dart';
import '../backend/schema/structs/index.dart';

import '../controller/controller_manager.dart';
import '../controller/user_controller.dart';


String buildS3Url({
  required String category,
  required int id,
  required String filenameWithoutExt,
}) {
  final fullFilename = '$filenameWithoutExt.mp3';
  final encodedFilename = Uri.encodeComponent(fullFilename);
  return 'https://ongi-s3-bucket.s3.ap-northeast-2.amazonaws.com/voice/$category/$id/$encodedFilename';
}

class SeniorMainPageView extends StatefulWidget {
  final ESeniorMainPageTap seniorMainPageTap;
  SeniorMainPageView({required this.seniorMainPageTap});

  @override
  _SeniorMainPageState createState() => _SeniorMainPageState();
}

class _SeniorMainPageState extends State<SeniorMainPageView> {
  int _currentIndex = 1;
  late UserDataStruct userData;
  late Widget _child;

  @override
  void initState() {
    userData = getController<UserController>().getUserData();
    _child = SeniorSettingWidget(data: userData,);
    onTabTapped(widget.seniorMainPageTap.index);
    super.initState();
  }

  void onTabTapped(int index) async {
    switch (index) {
      case 0:
        setState(() {
          _child = SeniorHealthWidget(aiString: '걸음 수 분석 중...');
          _currentIndex = index;
        });
        var step = await getCurrentStepCountOnce() ?? 0;
        var aiData = await getController<StepCounterController>().getStepAI(context, step);
        setState(() {
          _child = SeniorHealthWidget(aiString: aiData?.comment ?? '');
        });
        // userData = getController<UserController>().getUserData();
        // await getController<SeniorHomeController>().apiTodayUserSchedule(context);
        // var meal = getController<SeniorHomeController>().mealState;
        // var medicine = getController<SeniorHomeController>().medicineState;
        // _child = SeniorScheduleWidget(meal: meal, medicine: medicine);
        break;
      case 1:
        await getController<SeniorHomeController>().sortSeniorHomeItem(context);
        await getController<SeniorHomeController>().getNotification(context);
        var data = getController<SeniorHomeController>().seniorData;
        // var first = data.isEmpty ? null : data[0];
        var first = getController<SeniorHomeController>().first;
        List<String> voiceList = [];
        voiceList = first!.type == AlarmType.Meal ? getController<AlarmController>().mealVoices : getController<AlarmController>().medicationVoices;
        final random = Random();
        String voice = "";
        if (voiceList.isEmpty || first == null){
          voice = "";
        }else {
          voice = voiceList[random.nextInt(voiceList.length)];
        }
        // var second = data.length < 2 ? null : data[1];
        var second = getController<SeniorHomeController>().second;
        var addition = getController<SeniorHomeController>().seniorData.length-2 >= 0 ? getController<SeniorHomeController>().seniorData.length-2 : 0;
        _child = SeniorHomeWidget(first: first, second: second, addition: addition, sound: voice, itemList: data,);
        break;
      case 2:
        userData = getController<UserController>().getUserData();
        _child = SeniorSettingWidget(data: userData,);
        break;
    }
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _child,
      bottomNavigationBar: BottomNavigationBar(
        onTap: onTabTapped,
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.black,
        items: [
          BottomNavigationBarItem(
            backgroundColor: Colors.white,
            // icon: SvgPicture.asset("assets/images/nav_schedule_off.svg"),
            // activeIcon: SvgPicture.asset("assets/images/nav_schedule_on.svg"),
            icon : SvgPicture.asset("assets/images/senior_heart_off.svg"),
            activeIcon : SvgPicture.asset("assets/images/senior_heart_on.svg"),
            label: '건강관리',
          ),
          BottomNavigationBarItem(
            backgroundColor: Colors.white,
            icon: Image.asset("assets/images/senior_home_off.png"),
            activeIcon: Image.asset("assets/images/senior_home_on.png"),
            label: '홈',
          ),

          BottomNavigationBarItem(
            backgroundColor: Colors.white,
            icon: Image.asset("assets/images/senior_setting_off.png"),
            activeIcon: Image.asset("assets/images/senior_setting_on.png"),
            label: '설정',
          ),
        ],
      ),
    );
  }
  Future<int?> getCurrentStepCountOnce() async {
    try {
      final completer = Completer<int>();

      final subscription = Pedometer.stepCountStream.listen(
            (event) {
          completer.complete(event.steps);
        },
        onError: (error) {
          completer.completeError(error);
        },
      );

      final steps = await completer.future;
      await subscription.cancel();
      return steps;
    } catch (e) {
      return null;
    }
  }
}