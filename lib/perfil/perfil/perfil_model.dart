import '/flutter_flow/flutter_flow_util.dart';
import '/navbar/navbar_perfil/navbar_perfil_widget.dart';
import '/index.dart';
import 'perfil_widget.dart' show PerfilWidget;
import 'package:flutter/material.dart';

class PerfilModel extends FlutterFlowModel<PerfilWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for NavbarPerfil component.
  late NavbarPerfilModel navbarPerfilModel;

  @override
  void initState(BuildContext context) {
    navbarPerfilModel = createModel(context, () => NavbarPerfilModel());
  }

  @override
  void dispose() {
    navbarPerfilModel.dispose();
  }
}
