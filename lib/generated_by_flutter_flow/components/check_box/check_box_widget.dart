import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/generated_by_flutter_flow/components/check_box_item/check_box_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'check_box_model.dart';
export 'check_box_model.dart';

class CheckBoxWidget extends StatefulWidget {
  const CheckBoxWidget({
    super.key,
    required this.checkBoxItems,
  });

  final List<CheckBoxStruct>? checkBoxItems;

  @override
  State<CheckBoxWidget> createState() => _CheckBoxWidgetState();
}

class _CheckBoxWidgetState extends State<CheckBoxWidget> {
  late CheckBoxModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CheckBoxModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: FlutterFlowTheme.of(context).grayPrimary,
          width: 1,
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(31, 22, 34, 22),
        child: Builder(
          builder: (context) {
            final checkBoxItem = widget!.checkBoxItems!.toList();

            return ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              scrollDirection: Axis.vertical,
              itemCount: checkBoxItem.length,
              itemBuilder: (context, checkBoxItemIndex) {
                final checkBoxItemItem = checkBoxItem[checkBoxItemIndex];
                return CheckBoxItemWidget(
                  key: Key(
                      'Key70w_${checkBoxItemIndex}_of_${checkBoxItem.length}'),
                  checkBoxItem: checkBoxItemItem,
                );
              },
            );
          },
        ),
      ),
    );
  }
}
