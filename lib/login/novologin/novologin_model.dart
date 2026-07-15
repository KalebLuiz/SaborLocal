import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'novologin_widget.dart' show NovologinWidget;
import 'package:flutter/material.dart';

class NovologinModel extends FlutterFlowModel<NovologinWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  String? _textController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'O email está incorreto';
    }

    if (val.length < 1) {
      return 'O email está incorreto';
    }

    return null;
  }

  // State field(s) for RUA widget.
  FocusNode? ruaFocusNode;
  TextEditingController? ruaTextController;
  late bool ruaVisibility;
  String? Function(BuildContext, String?)? ruaTextControllerValidator;
  String? _ruaTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Senha incorreta';
    }

    if (val.length < 8) {
      return 'Senha incorreta';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (login)] action in Button widget.
  ApiCallResponse? apiLogin;
  // Stores action output result for [Backend Call - API (ReturnId)] action in Button widget.
  ApiCallResponse? retornoCliente;

  @override
  void initState(BuildContext context) {
    textController1Validator = _textController1Validator;
    ruaVisibility = false;
    ruaTextControllerValidator = _ruaTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController1?.dispose();

    ruaFocusNode?.dispose();
    ruaTextController?.dispose();
  }
}
