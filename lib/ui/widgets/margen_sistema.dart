import 'package:flutter/widgets.dart';

/// Suma a [base] lo que ocupa la barra de navegación del sistema.
///
/// Desde Android 15 la app se dibuja también debajo de esa barra. Una lista con
/// `padding` propio (o un SingleChildScrollView) no la descuenta sola, y el
/// final del contenido queda tapado por los botones del teléfono.
EdgeInsets margenConBarraSistema(BuildContext context, EdgeInsets base) {
  final barras = MediaQuery.paddingOf(context);
  return base +
      EdgeInsets.only(
        left: barras.left,
        right: barras.right,
        bottom: barras.bottom,
      );
}
