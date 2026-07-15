import '/flutter_flow/flutter_flow_util.dart';
import '/navbar/navbar_pedido/navbar_pedido_widget.dart';
import '/index.dart';
import 'meus_pedidos_widget.dart' show MeusPedidosWidget;
import 'package:flutter/material.dart';

class MeusPedidosModel extends FlutterFlowModel<MeusPedidosWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for NavbarPedido component.
  late NavbarPedidoModel navbarPedidoModel;

  @override
  void initState(BuildContext context) {
    navbarPedidoModel = createModel(context, () => NavbarPedidoModel());
  }

  @override
  void dispose() {
    navbarPedidoModel.dispose();
  }
}
