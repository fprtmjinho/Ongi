import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/generated_by_flutter_flow/components/medicine_on_time_info_item/medicine_on_time_info_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'medicine_on_time_info_model.dart';
export 'medicine_on_time_info_model.dart';

class MedicineOnTimeInfoWidget extends StatefulWidget {
  const MedicineOnTimeInfoWidget({
    super.key,
    required this.data,
    required this.onComplete
  });

  final List<MedicineOnTimeInfoStruct>? data;
  final void Function(int id)? onComplete;

  @override
  State<MedicineOnTimeInfoWidget> createState() =>
      _MedicineOnTimeInfoWidgetState();
}

class _MedicineOnTimeInfoWidgetState extends State<MedicineOnTimeInfoWidget> {
  late MedicineOnTimeInfoModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MedicineOnTimeInfoModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(20, 14, 20, 21),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: FlutterFlowTheme.of(context).grayThird,
            width: 1,
          ),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(26, 12, 0, 17),
          child: Builder(
            builder: (context) {
              final infoItems = widget!.data!.toList();

              return ListView.separated(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                scrollDirection: Axis.vertical,
                itemCount: infoItems.length,
                separatorBuilder: (_, __) => SizedBox(height: 14),
                itemBuilder: (context, infoItemsIndex) {
                  final infoItemsItem = infoItems[infoItemsIndex];
                  return MedicineOnTimeInfoItemWidget(
                    key: Key('Keyih9_${infoItemsIndex}_of_${infoItems.length}'),
                    data: infoItemsItem,
                    onComplete: widget.onComplete,
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
