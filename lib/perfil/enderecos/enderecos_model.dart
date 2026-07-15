import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'enderecos_widget.dart' show EnderecosWidget;
import 'package:flutter/material.dart';

class EnderecosModel extends FlutterFlowModel<EnderecosWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (RetornoEnderecoPadrao)] action in enderecos widget.
  ApiCallResponse? apiENDERECOPADRAO;
  // Stores action output result for [Backend Call - API (RetornarEnderecosNaoPadrao)] action in enderecos widget.
  ApiCallResponse? apiRetornoClienteNaoPadrao;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
