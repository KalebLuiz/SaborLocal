import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'cadastrar_novos_endecos_widget.dart' show CadastrarNovosEndecosWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CadastrarNovosEndecosModel
    extends FlutterFlowModel<CadastrarNovosEndecosWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  // State field(s) for cep widget.
  FocusNode? cepFocusNode;
  TextEditingController? cepTextController;
  String? Function(BuildContext, String?)? cepTextControllerValidator;
  String? _cepTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'CEP inválido';
    }

    if (val.length < 8) {
      return 'CEP inválido';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (ViaCEP)] action in text widget.
  ApiCallResponse? apiResultCEP;
  // State field(s) for Rua widget.
  FocusNode? ruaFocusNode;
  TextEditingController? ruaTextController;
  String? Function(BuildContext, String?)? ruaTextControllerValidator;
  String? _ruaTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Digite o nome da rua';
    }

    if (val.length < 1) {
      return 'Digite o nome da rua';
    }

    return null;
  }

  // State field(s) for Numero widget.
  FocusNode? numeroFocusNode;
  TextEditingController? numeroTextController;
  late MaskTextInputFormatter numeroMask;
  String? Function(BuildContext, String?)? numeroTextControllerValidator;
  String? _numeroTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Digite o número da residência';
    }

    if (val.length < 1) {
      return 'Digite o número da residência';
    }

    return null;
  }

  // State field(s) for Complemento widget.
  FocusNode? complementoFocusNode;
  TextEditingController? complementoTextController;
  String? Function(BuildContext, String?)? complementoTextControllerValidator;
  // State field(s) for Bairro widget.
  FocusNode? bairroFocusNode;
  TextEditingController? bairroTextController;
  String? Function(BuildContext, String?)? bairroTextControllerValidator;
  // State field(s) for referencia widget.
  FocusNode? referenciaFocusNode;
  TextEditingController? referenciaTextController;
  String? Function(BuildContext, String?)? referenciaTextControllerValidator;
  // State field(s) for Endpadrao widget.
  bool? endpadraoValue;
  // Stores action output result for [Backend Call - API (ApiCadasEnder)] action in Button widget.
  ApiCallResponse? apiENDERECO;
  // Stores action output result for [Backend Call - API (MarcarEnderecoPadrao)] action in Button widget.
  ApiCallResponse? apiResult15z;

  @override
  void initState(BuildContext context) {
    cepTextControllerValidator = _cepTextControllerValidator;
    ruaTextControllerValidator = _ruaTextControllerValidator;
    numeroTextControllerValidator = _numeroTextControllerValidator;
  }

  @override
  void dispose() {
    cepFocusNode?.dispose();
    cepTextController?.dispose();

    ruaFocusNode?.dispose();
    ruaTextController?.dispose();

    numeroFocusNode?.dispose();
    numeroTextController?.dispose();

    complementoFocusNode?.dispose();
    complementoTextController?.dispose();

    bairroFocusNode?.dispose();
    bairroTextController?.dispose();

    referenciaFocusNode?.dispose();
    referenciaTextController?.dispose();
  }
}
