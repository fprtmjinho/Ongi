import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ongi/controller/logic/alarm_controller.dart';
import 'package:ongi/controller/senior_home_controller.dart';
import 'package:ongi/generated_by_flutter_flow/pages/helper_main/helper_home/helper_home_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/helper_main/helper_record/helper_record_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/helper_main/helper_schedule/helper_schedule_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/senior_main/senior_health/senior_health_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/senior_main/senior_home/senior_home_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/senior_main/senior_schedule/senior_schedule_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/senior_main/senior_setting/senior_setting_widget.dart';

import '../backend/schema/enums/enums.dart';
import '../backend/schema/structs/index.dart';
import 'package:ongi/controller/my_info_controller.dart';

import '../controller/controller_manager.dart';
import '../controller/helper_home_controller.dart';
import '../controller/user_controller.dart';
import '../custom_code/actions/index.dart';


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
  int _currentIndex = 0;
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
        var data = SeniorHealthStruct(medicine: "medicine", behavior: "behavior", medicineImage: "medicineImage", behaviorImage: "behaviorImage");
        _child = SeniorHealthWidget(data: data);
        // userData = getController<UserController>().getUserData();
        // await getController<SeniorHomeController>().apiTodayUserSchedule(context);
        // var meal = getController<SeniorHomeController>().mealState;
        // var medicine = getController<SeniorHomeController>().medicineState;
        // _child = SeniorScheduleWidget(meal: meal, medicine: medicine);
        break;
      case 1:
        await getController<SeniorHomeController>().sortSeniorHomeItem(context);
        var data = getController<SeniorHomeController>().seniorData;
        var first = data.isEmpty ? null : data[0];
        List<String> voiceList = [];
        voiceList = getController<AlarmController>().mealVoices;
        final random = Random();
        String voice = "";
        if (voiceList.isEmpty || first == null){
          voice = "";
        }else {
          voice = voiceList[random.nextInt(voiceList.length)];
        }
        var second = data.length < 2 ? null : data[1];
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
            icon : SvgPicture.asset("assets/images/heart_off.svg"),
            activeIcon : SvgPicture.asset("assets/images/heart_on.svg"),
            label: '건강관리',
          ),
          BottomNavigationBarItem(
            backgroundColor: Colors.white,
            icon: SvgPicture.asset("assets/images/nav_setting_off.svg"),
            activeIcon: SvgPicture.asset("assets/images/nav_setting_on.svg"),
            label: '홈',
          ),

          BottomNavigationBarItem(
            backgroundColor: Colors.white,
            icon: SvgPicture.asset("assets/images/nav_setting_off.svg"),
            activeIcon: SvgPicture.asset("assets/images/nav_setting_on.svg"),
            label: '설정',
          ),
        ],
      ),
    );
  }
}