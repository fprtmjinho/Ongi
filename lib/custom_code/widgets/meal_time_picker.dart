// Automatic FlutterFlow imports
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:ongi/controller/controller_manager.dart';
import 'package:ongi/controller/helper_schedule_controller.dart';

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

class MealTimePicker extends StatefulWidget {
  final void Function(List<MealTimeBoxStruct>, List<MedicineInfoStruct>) onApiComplete;
  final MealTimeBoxStruct? initialMealData;
  final bool edit;
  const MealTimePicker({
    super.key,
    this.width,
    this.height,
    required this.onApiComplete,
    this.edit = false,
    this.initialMealData
  });

  final double? width;
  final double? height;

  @override
  State<MealTimePicker> createState() => _MealTimePickerState();
}

class _MealTimePickerState extends State<MealTimePicker> {
  Duration selectedDuration = const Duration(minutes: 2);
  final TextEditingController _controller = TextEditingController();
  @override
  void initState() {
    super.initState();

    // 텍스트 필드 초기화
    if (widget.initialMealData?.name != null) {
      _controller.text = widget.initialMealData!.name!;
    }

    // 시간 초기화
    if (widget.initialMealData?.time != null) {
      final timeParts = widget.initialMealData!.time!.split(':');
      if (timeParts.length == 2) {
        final hours = int.tryParse(timeParts[0]) ?? 0;
        final minutes = int.tryParse(timeParts[1]) ?? 0;
        selectedDuration = Duration(hours: hours, minutes: minutes);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: true, // 키보드 올라올 때 화면 리사이즈
        backgroundColor: Colors.transparent, // 배경 투명 유지 (다이얼로그/모달일 경우)
        body: SafeArea(
            child: SingleChildScrollView(
              // 키보드 높이만큼 아래 여백 추가
                padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(20, 21, 20, 21),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextField(
                                controller: _controller,
                                decoration: InputDecoration(
                                  hintText: '아침, 점심, 저녁 중 하나를 입력해주세요.',
                                  filled: true,
                                  fillColor: const Color(0xFFEDEDED),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                style: const TextStyle(color: Colors.black),
                              ),
                              // Time Picker (Custom)
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(0, 8, 0, 0),
                                child: SizedBox(
                                  height: 216,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      // Hours
                                      Expanded(
                                        child: CupertinoPicker(
                                          scrollController: FixedExtentScrollController(initialItem: selectedDuration.inHours),
                                          itemExtent: 40,
                                          onSelectedItemChanged: (index) {
                                            setState(() {
                                              selectedDuration = Duration(
                                                hours: index,
                                                minutes: selectedDuration.inMinutes % 60,
                                                seconds: selectedDuration.inSeconds % 60,
                                              );
                                            });
                                          },
                                          children: List.generate(24, (i) => Center(child: Text('$i시'))),
                                        ),
                                      ),
                                      // Minutes
                                      Expanded(
                                        child: CupertinoPicker(
                                          scrollController: FixedExtentScrollController(initialItem: selectedDuration.inMinutes % 60),
                                          itemExtent: 40,
                                          onSelectedItemChanged: (index) {
                                            setState(() {
                                              selectedDuration = Duration(
                                                hours: selectedDuration.inHours,
                                                minutes: index,
                                                seconds: selectedDuration.inSeconds % 60,
                                              );
                                            });
                                          },
                                          children: List.generate(60, (i) => Center(child: Text('$i분'))),
                                        ),
                                      ),
                                      // Seconds
                                      Expanded(
                                        child: CupertinoPicker(
                                          scrollController: FixedExtentScrollController(initialItem: selectedDuration.inSeconds % 60),
                                          itemExtent: 40,
                                          onSelectedItemChanged: (index) {
                                            setState(() {
                                              selectedDuration = Duration(
                                                hours: selectedDuration.inHours,
                                                minutes: selectedDuration.inMinutes % 60,
                                                seconds: index,
                                              );
                                            });
                                          },
                                          children: List.generate(60, (i) => Center(child: Text('$i초'))),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              const SizedBox(height: 16),
                              // Button Row
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      style: OutlinedButton.styleFrom(
                                        side: const BorderSide(color: Colors.grey),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                      ),
                                      child: const Text('닫기', style: TextStyle(color: Colors.black)),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        if (_controller.text.trim().isEmpty) return;
                                        final hours = selectedDuration.inHours.toString().padLeft(2, '0');
                                        final minutes =
                                        (selectedDuration.inMinutes % 60).toString().padLeft(2, '0');

                                        final formattedTime = "$hours:$minutes";
                                        if (widget.edit) {
                                          await getController<HelperScheduleController>().editMeal(context, widget.initialMealData!.id!, _controller.text, formattedTime, widget.onApiComplete);
                                        } else {
                                          await getController<HelperScheduleController>().saveMeal(context, _controller.text, formattedTime, widget.onApiComplete);
                                        }
                                        Navigator.pop(context);
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.orange,
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                      ),
                                      child: const Text('저장', style: TextStyle(color: Colors.white)),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        )
                    )
                )
            )
        )
    );
  }
}
