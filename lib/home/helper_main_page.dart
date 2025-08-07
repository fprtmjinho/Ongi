import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ongi/backend/schema/structs/user_data_struct.dart';
import 'package:ongi/controller/controller_manager.dart';
import 'package:ongi/controller/helper_home_controller.dart';
import 'package:ongi/controller/helper_schedule_controller.dart';
import 'package:ongi/generated_by_flutter_flow/pages/helper_main/helper_home/helper_home_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/helper_main/helper_record/helper_record_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/helper_main/helper_schedule/helper_schedule_widget.dart';
import 'package:ongi/generated_by_flutter_flow/pages/helper_main/helper_setting/helper_setting_widget.dart';

import '../backend/schema/enums/enums.dart';
import '../backend/schema/structs/index.dart';
import 'package:ongi/controller/user_controller.dart';



class HelperMainPageView extends StatefulWidget {
  final EHelperMainPageTap helperMainPageTap;
  HelperMainPageView({required this.helperMainPageTap});

  @override
  _HelperMainPageState createState() => _HelperMainPageState();
}

class _HelperMainPageState extends State<HelperMainPageView> {
  int _currentIndex = 0;
  late Widget _child;
  late UserDataStruct userData;

  @override
  void initState() {
    userData = getController<UserController>().getUserData();
    var seniorMealState = getController<HelperHomeController>().mealState;
    var seniorMedicineState = getController<HelperHomeController>().medicineState;
    final homeData = HelperHomeStruct(userData: userData, seniorMealState: seniorMealState, seniorMedicineState: seniorMedicineState);
    _child = HelperHomeWidget(data: homeData);
    onTabTapped(widget.helperMainPageTap.index);
    super.initState();
  }

  void onTabTapped(int index) async {
    switch (index) {
      case 0:
        userData = getController<UserController>().getUserData();
        await getController<HelperHomeController>().apiTodayUserSchedule(context);
        var seniorMealState = getController<HelperHomeController>().mealState;
        var seniorMedicineState = getController<HelperHomeController>().medicineState;
        final homeData = HelperHomeStruct(userData: userData, seniorMealState: seniorMealState, seniorMedicineState: seniorMedicineState);
        _child = HelperHomeWidget(data: homeData);
      case 1:
        userData = getController<UserController>().getUserData();
        DateTime now = DateTime.now();
        DateTime firstDay = DateTime(now.year, now.month, 1);
        var date = "${firstDay.year.toString().padLeft(4, '0')}-${firstDay.month.toString().padLeft(2, '0')}-01";
        _child = HelperRecordWidget(userData: userData,);
        break;
      case 2:
        userData = getController<UserController>().getUserData();
        await getController<HelperScheduleController>().apiAllUserSchedule(context);
        var mealTimeBox = getController<HelperScheduleController>().mealTimeBox;
        var medicineInfo = getController<HelperScheduleController>().medicineInfo;
        final scheduleData = HelperScheduleStruct(mealTimeBox: mealTimeBox, medicineInfo: medicineInfo);
        _child = HelperScheduleWidget(userData: userData,data: scheduleData,);
        break;
      case 3:
        userData = getController<UserController>().getUserData();
        _child = HelperSettingWidget(data: userData);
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
            icon: SvgPicture.asset("assets/images/nav_home_off.svg"),
            activeIcon: SvgPicture.asset("assets/images/nav_home_on.svg"),
            label: '홈',
          ),
          BottomNavigationBarItem(
            backgroundColor: Colors.white,
            icon: SvgPicture.asset("assets/images/nav_alarm_off.svg"),
            activeIcon: SvgPicture.asset("assets/images/nav_alarm_on.svg"),
            label: '기록',
          ),
          BottomNavigationBarItem(
            backgroundColor: Colors.white,
            icon: SvgPicture.asset("assets/images/nav_schedule_off.svg"),
            activeIcon: SvgPicture.asset("assets/images/nav_schedule_on.svg"),
            label: '스케줄',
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