import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'metodo_pagamento_widget.dart' show MetodoPagamentoWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class MetodoPagamentoModel extends FlutterFlowModel<MetodoPagamentoWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  late MaskTextInputFormatter textFieldMask1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for mesExp widget.
  FocusNode? mesExpFocusNode;
  TextEditingController? mesExpTextController;
  String? Function(BuildContext, String?)? mesExpTextControllerValidator;
  // State field(s) for anoExp widget.
  FocusNode? anoExpFocusNode;
  TextEditingController? anoExpTextController;
  String? Function(BuildContext, String?)? anoExpTextControllerValidator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;
  // State field(s) for NomeTitular widget.
  FocusNode? nomeTitularFocusNode;
  TextEditingController? nomeTitularTextController;
  String? Function(BuildContext, String?)? nomeTitularTextControllerValidator;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // Stores action output result for [Backend Call - API (toknzCartao)] action in Button widget.
  ApiCallResponse? tknzCartao;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    mesExpFocusNode?.dispose();
    mesExpTextController?.dispose();

    anoExpFocusNode?.dispose();
    anoExpTextController?.dispose();

    textFieldFocusNode2?.dispose();
    textController4?.dispose();

    nomeTitularFocusNode?.dispose();
    nomeTitularTextController?.dispose();
  }
}
