import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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

/// Pinta la barra de botones del sistema con el color de la app.
///
/// Sin esto Android la deja oscura también en modo claro, con los botones
/// oscuros encima, y casi no se ven.
class ColorBarraSistema extends StatelessWidget {
  const ColorBarraSistema({super.key, required this.child});

  final Widget child;

  /// Colores de la barra de botones para [tema]
  static SystemUiOverlayStyle estilo(ThemeData tema) => SystemUiOverlayStyle(
        systemNavigationBarColor: tema.colorScheme.surface,
        systemNavigationBarIconBrightness: tema.brightness == Brightness.light
            ? Brightness.dark
            : Brightness.light,
        // Android 15 ignora el color: así pone su propio fondo tras los botones
        systemNavigationBarContrastEnforced: true,
      );

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: estilo(Theme.of(context)),
        child: child,
      );
}
