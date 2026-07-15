import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'carrinho_widget.dart' show CarrinhoWidget;
import 'package:flutter/material.dart';

class CarrinhoModel extends FlutterFlowModel<CarrinhoWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (RetornoCarrinhos)] action in carrinho widget.
  ApiCallResponse? apiRetornoCArrinho;
  // Stores action output result for [Backend Call - API (RetornoENDERECO)] action in carrinho widget.
  ApiCallResponse? apiRetornoEND;
  // Stores action output result for [Backend Call - API (DeletarProduto)] action in Icon widget.
  ApiCallResponse? apiDeletarproduto;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
