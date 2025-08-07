import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/generated_by_flutter_flow/components/helper_main_title/helper_main_title_widget.dart';
import '/generated_by_flutter_flow/components/meal_timebox/meal_timebox_widget.dart';
import '/generated_by_flutter_flow/components/medicine_info/medicine_info_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'helper_schedule_model.dart';
export 'helper_schedule_model.dart';

class HelperScheduleWidget extends StatefulWidget {
  const HelperScheduleWidget({
    super.key,
    required this.data,
    required this.userData,
  });

  final HelperScheduleStruct? data;
  final UserDataStruct? userData;

  static String routeName = 'helper_schedule';
  static String routePath = '/helperSchedule';

  @override
  State<HelperScheduleWidget> createState() => _HelperScheduleWidgetState();
}

class _HelperScheduleWidgetState extends State<HelperScheduleWidget> {
  late HelperScheduleModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HelperScheduleModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: Color(0xFFF7F7F7),
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(25, 27, 25, 0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    wrapWithModel(
                      model: _model.helperMainTitleModel,
                      updateCallback: () => safeSetState(() {}),
                      child: HelperMainTitleWidget(
                        name: widget!.userData!.guardianName,
                        page: EHelperMainPageTap.Schedule,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(0, 23, 0, 0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xFFF7F7F7),
                        ),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(4, 0, 0, 0),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    '식사',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                      font: GoogleFonts.roboto(
                                        fontWeight: FontWeight.bold,
                                        fontStyle:
                                        FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color: Color(0xFFFF752B),
                                      fontSize: 21,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle:
                                      FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        18, 0, 0, 0),
                                    child: Container(
                                      width: 21,
                                      height: 21,
                                      decoration: BoxDecoration(
                                        color: Color(0xFFFF752B),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          await actions
                                              .showMealTimePickerDialog(
                                            context,
                                                (List<MealTimeBoxStruct>? mealTimeBox,
                                                    List<MedicineInfoStruct>? medicineInfo) {
                                              setState(() {
                                                widget.data!.mealTimeBox = mealTimeBox;
                                                widget.data!.medicineInfo = medicineInfo;
                                              });
                                            },
                                          );
                                        },
                                        child: Icon(
                                          Icons.add_sharp,
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          size: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16, 15, 24, 0),
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFF7F7F7),
                                  ),
                                  child: Builder(
                                    builder: (context) {
                                      final mealTimeBoxItems =
                                          widget!.data?.mealTimeBox?.toList() ??
                                              [];

                                      return ListView.separated(
                                        padding: EdgeInsets.zero,
                                        physics: NeverScrollableScrollPhysics(),
                                        shrinkWrap: true,
                                        scrollDirection: Axis.vertical,
                                        itemCount: mealTimeBoxItems.length,
                                        separatorBuilder: (_, __) =>
                                            SizedBox(height: 12),
                                        itemBuilder:
                                            (context, mealTimeBoxItemsIndex) {
                                          final mealTimeBoxItemsItem =
                                          mealTimeBoxItems[
                                          mealTimeBoxItemsIndex];
                                          return MealTimeboxWidget(
                                            key: Key(
                                                'Keyx7z_${mealTimeBoxItemsIndex}_of_${mealTimeBoxItems.length}'),
                                            data: mealTimeBoxItemsItem,
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(0, 35, 0, 0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xFFF7F7F7),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  '약',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                    font: GoogleFonts.roboto(
                                      fontWeight: FontWeight.bold,
                                      fontStyle:
                                      FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFFFF752B),
                                    fontSize: 21,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      18, 0, 0, 0),
                                  child: Container(
                                    width: 21,
                                    height: 21,
                                    decoration: BoxDecoration(
                                      color: Color(0xFFFF752B),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        await actions
                                            .showMedicineTypeSelectorDialog(
                                          context,
                                              (List<MealTimeBoxStruct>? mealTimeBox,
                                              List<MedicineInfoStruct>? medicineInfo) {
                                            setState(() {
                                              widget.data!.mealTimeBox = mealTimeBox;
                                              widget.data!.medicineInfo = medicineInfo;
                                            });
                                          }
                                        );
                                      },
                                      child: Icon(
                                        Icons.add_sharp,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        size: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding:
                              EdgeInsetsDirectional.fromSTEB(16, 15, 24, 0),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Color(0xFFF7F7F7),
                                ),
                                child: Builder(
                                  builder: (context) {
                                    final medicineInfoItmes =
                                        widget!.data?.medicineInfo?.toList() ??
                                            [];

                                    return ListView.separated(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      scrollDirection: Axis.vertical,
                                      itemCount: medicineInfoItmes.length,
                                      separatorBuilder: (_, __) =>
                                          SizedBox(height: 12),
                                      itemBuilder:
                                          (context, medicineInfoItmesIndex) {
                                        final medicineInfoItmesItem =
                                        medicineInfoItmes[
                                        medicineInfoItmesIndex];
                                        return MedicineInfoWidget(
                                          key: Key(
                                              'Keyzf9_${medicineInfoItmesIndex}_of_${medicineInfoItmes.length}'),
                                          data: medicineInfoItmesItem,
                                        );
                                      },
                                    );
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
