// Automatic FlutterFlow imports
import 'package:ongi/controller/controller_manager.dart';
import 'package:ongi/controller/helper_record_controller.dart';
import 'package:ongi/controller/user_controller.dart';
import 'package:ongi/generated_by_flutter_flow/pages/helper_main/helper_record_detail/helper_record_detail_widget.dart';
import 'package:table_calendar/table_calendar.dart';

import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

class HelperCustomCalendar extends StatefulWidget {
  const HelperCustomCalendar({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  @override
  State<HelperCustomCalendar> createState() => _HelperCustomCalendarState();
}

class _HelperCustomCalendarState extends State<HelperCustomCalendar> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  List<CalendarDataStruct> _calendarData = [];

  @override
  void initState() {
    super.initState();
    _loadDataForMonth(_focusedDay);
  }

  void _loadDataForMonth(DateTime date) async {
    final firstDayOfMonth = DateTime(date.year, date.month, 1);
    final formatted = DateFormat('yyyy-MM-dd').format(firstDayOfMonth); // "2025-07-01"
    await getController<HelperRecordController>().apiMonthUserSchedule(context, formatted);
    final data = await getController<HelperRecordController>().getMonthUserSchedule();
    setState(() {
      _calendarData = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TableCalendar(
      firstDay: DateTime(2020),
      lastDay: DateTime(2030),
      locale: 'ko',
      calendarStyle: CalendarStyle(
        todayDecoration: BoxDecoration(
          color: Colors.orangeAccent, // 원하는 색상
          shape: BoxShape.circle,
        ),
        todayTextStyle: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      focusedDay: _focusedDay,
      calendarFormat: CalendarFormat.month,
      startingDayOfWeek: StartingDayOfWeek.sunday,
      selectedDayPredicate: (_) => false,
      headerStyle: HeaderStyle(
        formatButtonVisible: false,
      ),
      onPageChanged: (focusedDay) {
        _focusedDay = focusedDay;
        _loadDataForMonth(focusedDay); // 달 이동 시 데이터 다시 로드
      },
      onDaySelected: (selectedDay, focusedDay) async {
        setState(() {
          _selectedDay = selectedDay;
          _focusedDay = focusedDay;
        });
        final formattedDate = DateFormat('yyyy. MM. dd').format(selectedDay);
        final firstDayOfMonth = DateTime(selectedDay.year,selectedDay.month, selectedDay.day);
        final formatted = DateFormat('yyyy-MM-dd').format(firstDayOfMonth);
        await getController<HelperRecordController>().apiDateUserSchedule(context, formatted);
        var meal = getController<HelperRecordController>().mealState;
        var medicineState = getController<HelperRecordController>().medicineState;
        print(meal.length);
        print(medicineState.length);
        var userData = getController<UserController>().getUserData();
        var data = HelperHomeStruct(userData: userData, seniorMealState: meal, seniorMedicineState: medicineState);
        var detailData = HelperRecordDetailStruct(data: data, date: formattedDate);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => HelperRecordDetailWidget(data: detailData,),
          ),
        );
      },
      calendarBuilders: CalendarBuilders(
        defaultBuilder: (context, day, focusedDay) {
          final data = _calendarData.firstWhere(
                (d) => isSameDay(d.date, day),
            orElse: () => CalendarDataStruct(date: day, medicine: false, meal: false), // <- 아이콘 없는 기본 데이터 생성
          );

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('${day.day}'),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (data.medicine) Text('💊', style: TextStyle(fontSize: 12)),
                  if (data.meal) Text('🍚', style: TextStyle(fontSize: 12)),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}