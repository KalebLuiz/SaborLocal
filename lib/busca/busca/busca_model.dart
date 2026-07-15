import '/flutter_flow/flutter_flow_util.dart';
import '/navbar/navbar_busca/navbar_busca_widget.dart';
import 'busca_widget.dart' show BuscaWidget;
import 'package:flutter/material.dart';

class BuscaModel extends FlutterFlowModel<BuscaWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for NavbarBusca component.
  late NavbarBuscaModel navbarBuscaModel;

  @override
  void initState(BuildContext context) {
    navbarBuscaModel = createModel(context, () => NavbarBuscaModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    navbarBuscaModel.dispose();
  }
}
