import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/navbar/navbar/navbar_widget.dart';
import '/index.dart';
import 'cardapio_widget.dart' show CardapioWidget;
import 'package:flutter/material.dart';

class CardapioModel extends FlutterFlowModel<CardapioWidget> {
  ///  Local state fields for this page.

  bool isLoading = true;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (CARDAPIO)] action in cardapio widget.
  ApiCallResponse? apiPratos;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Stores action output result for [Backend Call - API (Carrinho)] action in Container widget.
  ApiCallResponse? apiCarrinho;
  // Stores action output result for [Backend Call - API (Carrinho)] action in Container widget.
  ApiCallResponse? apiCarrinhoPratos;
  // Stores action output result for [Backend Call - API (Carrinho)] action in Container widget.
  ApiCallResponse? apiResultkfm;
  // Model for Navbar component.
  late NavbarModel navbarModel;

  @override
  void initState(BuildContext context) {
    navbarModel = createModel(context, () => NavbarModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    navbarModel.dispose();
  }
}
