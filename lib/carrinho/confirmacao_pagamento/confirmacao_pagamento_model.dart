import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'confirmacao_pagamento_widget.dart' show ConfirmacaoPagamentoWidget;
import 'package:flutter/material.dart';

class ConfirmacaoPagamentoModel
    extends FlutterFlowModel<ConfirmacaoPagamentoWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (RetornoCarrinhos)] action in Confirmacao_pagamento widget.
  ApiCallResponse? carrinho;
  // Stores action output result for [Backend Call - API (criarCobranca)] action in Button widget.
  ApiCallResponse? apiResult7d5;
  // Stores action output result for [Backend Call - API (pagcobrancacartaocred)] action in Button widget.
  ApiCallResponse? apiResult0h1;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
