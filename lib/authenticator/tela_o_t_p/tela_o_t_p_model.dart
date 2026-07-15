import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'tela_o_t_p_widget.dart' show TelaOTPWidget;
import 'package:flutter/material.dart';

class TelaOTPModel extends FlutterFlowModel<TelaOTPWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for codigo widget.
  TextEditingController? codigo;
  FocusNode? codigoFocusNode;
  String? Function(BuildContext, String?)? codigoValidator;
  // Stores action output result for [Backend Call - API (OTP)] action in Button widget.
  ApiCallResponse? apiResult;
  // Stores action output result for [Backend Call - API (ReenvioDeEmail)] action in Text widget.
  ApiCallResponse? apiResultitc;

  @override
  void initState(BuildContext context) {
    codigo = TextEditingController();
  }

  @override
  void dispose() {
    codigoFocusNode?.dispose();
    codigo?.dispose();
  }
}
