import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'novocadastro_widget.dart' show NovocadastroWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class NovocadastroModel extends FlutterFlowModel<NovocadastroWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for NomeCliente widget.
  FocusNode? nomeClienteFocusNode;
  TextEditingController? nomeClienteTextController;
  String? Function(BuildContext, String?)? nomeClienteTextControllerValidator;
  String? _nomeClienteTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Este campo é obrigatório';
    }

    if (val.length < 1) {
      return 'Este campo é obrigatório';
    }

    return null;
  }

  // State field(s) for EmailCliente widget.
  FocusNode? emailClienteFocusNode;
  TextEditingController? emailClienteTextController;
  String? Function(BuildContext, String?)? emailClienteTextControllerValidator;
  String? _emailClienteTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Este campo é obrigatório';
    }

    if (val.length < 1) {
      return 'Este campo é obrigatório';
    }

    return null;
  }

  // State field(s) for CPF widget.
  FocusNode? cpfFocusNode;
  TextEditingController? cpfTextController;
  late MaskTextInputFormatter cpfMask;
  String? Function(BuildContext, String?)? cpfTextControllerValidator;
  // State field(s) for numero widget.
  FocusNode? numeroFocusNode;
  TextEditingController? numeroTextController;
  late MaskTextInputFormatter numeroMask;
  String? Function(BuildContext, String?)? numeroTextControllerValidator;
  // State field(s) for SENHA widget.
  FocusNode? senhaFocusNode;
  TextEditingController? senhaTextController;
  late bool senhaVisibility;
  String? Function(BuildContext, String?)? senhaTextControllerValidator;
  String? _senhaTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Mínimo de 8 caracteres';
    }

    if (val.length < 8) {
      return 'Mínimo de 8 caracteres';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (ApiCadastroUser)] action in Button widget.
  ApiCallResponse? cadastroUser;
  // Stores action output result for [Backend Call - API (ApiCadasCLIENTE)] action in Button widget.
  ApiCallResponse? cadastraCliente;
  // Stores action output result for [Backend Call - API (CadasatroClienteASAAS)] action in Button widget.
  ApiCallResponse? apiASAAS;

  @override
  void initState(BuildContext context) {
    nomeClienteTextControllerValidator = _nomeClienteTextControllerValidator;
    emailClienteTextControllerValidator = _emailClienteTextControllerValidator;
    senhaVisibility = false;
    senhaTextControllerValidator = _senhaTextControllerValidator;
  }

  @override
  void dispose() {
    nomeClienteFocusNode?.dispose();
    nomeClienteTextController?.dispose();

    emailClienteFocusNode?.dispose();
    emailClienteTextController?.dispose();

    cpfFocusNode?.dispose();
    cpfTextController?.dispose();

    numeroFocusNode?.dispose();
    numeroTextController?.dispose();

    senhaFocusNode?.dispose();
    senhaTextController?.dispose();
  }
}
