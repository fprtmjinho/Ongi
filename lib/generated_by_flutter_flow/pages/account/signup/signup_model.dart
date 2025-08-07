import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/generated_by_flutter_flow/components/orange_button/orange_button_widget.dart';
import '/generated_by_flutter_flow/components/white_button/white_button_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
as smooth_page_indicator;
import 'signup_widget.dart' show SignupWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SignupModel extends FlutterFlowModel<SignupWidget> {
  ///  Local state fields for this page.

  IdCheckState? idState = IdCheckState.None;

  Signup3State? signup3State = Signup3State.None;

  PasswordCheckState? passwordCheckState = PasswordCheckState.None;

  bool? name;

  PasswordCheckState? passwordState = PasswordCheckState.None;

  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
      pageViewController!.hasClients &&
      pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for Checkbox widget.
  bool? checkboxValue1;
  // State field(s) for Checkbox widget.
  bool? checkboxValue2;
  // State field(s) for Checkbox widget.
  bool? checkboxValue3;
  // State field(s) for Checkbox widget.
  bool? checkboxValue4;
  // Model for white_button component.
  late WhiteButtonModel whiteButtonModel1;
  // Model for orange_button component.
  late OrangeButtonModel orangeButtonModel1;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // Stores action output result for [Custom Action - sandSMS] action in Button widget.
  PhoneState? sendResult;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // Stores action output result for [Custom Action - checkSMSCode] action in Button widget.
  PhoneState? codeResult;
  // Model for white_button component.
  late WhiteButtonModel whiteButtonModel2;
  // Model for orange_button component.
  late OrangeButtonModel orangeButtonModel2;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  // Stores action output result for [Custom Action - checkIdDuplication] action in Button widget.
  IdCheckState? idResult;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode4;
  TextEditingController? textController4;
  late bool passwordVisibility1;
  String? Function(BuildContext, String?)? textController4Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode5;
  TextEditingController? textController5;
  late bool passwordVisibility2;
  String? Function(BuildContext, String?)? textController5Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode6;
  TextEditingController? textController6;
  String? Function(BuildContext, String?)? textController6Validator;
  // Model for white_button component.
  late WhiteButtonModel whiteButtonModel3;
  // Model for orange_button component.
  late OrangeButtonModel orangeButtonModel3;
  // Stores action output result for [Custom Action - signupThirdCheck] action in orange_button widget.
  Signup3Struct? signupThridCheckResult;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode7;
  TextEditingController? textController7;
  String? Function(BuildContext, String?)? textController7Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode8;
  TextEditingController? textController8;
  String? Function(BuildContext, String?)? textController8Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode9;
  TextEditingController? textController9;
  String? Function(BuildContext, String?)? textController9Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode10;
  TextEditingController? textController10;
  String? Function(BuildContext, String?)? textController10Validator;
  // Model for white_button component.
  late WhiteButtonModel whiteButtonModel4;
  // Model for orange_button component.
  late OrangeButtonModel orangeButtonModel4;
  // Stores action output result for [Custom Action - signupForthCheck] action in orange_button widget.
  Signup4Struct? signupForthCheckResult;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode11;
  TextEditingController? textController11;
  String? Function(BuildContext, String?)? textController11Validator;
  // State field(s) for RadioButton widget.
  FormFieldController<String>? radioButtonValueController;
  // Model for white_button component.
  late WhiteButtonModel whiteButtonModel5;
  // Model for orange_button component.
  late OrangeButtonModel orangeButtonModel5;
  // Stores action output result for [Custom Action - signup] action in orange_button widget.
  bool? signupResult;

  @override
  void initState(BuildContext context) {
    whiteButtonModel1 = createModel(context, () => WhiteButtonModel());
    orangeButtonModel1 = createModel(context, () => OrangeButtonModel());
    whiteButtonModel2 = createModel(context, () => WhiteButtonModel());
    orangeButtonModel2 = createModel(context, () => OrangeButtonModel());
    passwordVisibility1 = false;
    passwordVisibility2 = false;
    whiteButtonModel3 = createModel(context, () => WhiteButtonModel());
    orangeButtonModel3 = createModel(context, () => OrangeButtonModel());
    whiteButtonModel4 = createModel(context, () => WhiteButtonModel());
    orangeButtonModel4 = createModel(context, () => OrangeButtonModel());
    whiteButtonModel5 = createModel(context, () => WhiteButtonModel());
    orangeButtonModel5 = createModel(context, () => OrangeButtonModel());
  }

  @override
  void dispose() {
    whiteButtonModel1.dispose();
    orangeButtonModel1.dispose();
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    whiteButtonModel2.dispose();
    orangeButtonModel2.dispose();
    textFieldFocusNode3?.dispose();
    textController3?.dispose();

    textFieldFocusNode4?.dispose();
    textController4?.dispose();

    textFieldFocusNode5?.dispose();
    textController5?.dispose();

    textFieldFocusNode6?.dispose();
    textController6?.dispose();

    whiteButtonModel3.dispose();
    orangeButtonModel3.dispose();
    textFieldFocusNode7?.dispose();
    textController7?.dispose();

    textFieldFocusNode8?.dispose();
    textController8?.dispose();

    textFieldFocusNode9?.dispose();
    textController9?.dispose();

    textFieldFocusNode10?.dispose();
    textController10?.dispose();

    whiteButtonModel4.dispose();
    orangeButtonModel4.dispose();
    textFieldFocusNode11?.dispose();
    textController11?.dispose();

    whiteButtonModel5.dispose();
    orangeButtonModel5.dispose();
  }

  /// Additional helper methods.
  String? get radioButtonValue => radioButtonValueController?.value;
}
