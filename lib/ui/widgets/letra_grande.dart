import 'package:flutter/material.dart';

/// El teléfono tiene la letra tan grande que dos botones o campos ya no caben
/// uno al lado del otro.
bool letraGrande(BuildContext context) =>
    MediaQuery.textScalerOf(context).scale(14) / 14 >= 1.3;

/// Emoji que hace de icono dentro de un recuadro de tamaño fijo. Como los
/// iconos, no crece con la letra del teléfono (si creciera, se recortaría).
class EmojiIcono extends StatelessWidget {
  const EmojiIcono(this.emoji, {super.key, this.tamano});

  final String emoji;
  final double? tamano;

  @override
  Widget build(BuildContext context) => Text(
        emoji,
        textScaler: TextScaler.noScaling,
        style: tamano == null ? null : TextStyle(fontSize: tamano),
      );
}

/// Botón a todo el ancho con una altura mínima. Con letra grande crece en vez
/// de cortar el texto, cosa que hacía un SizedBox de altura fija.
class BotonAncho extends StatelessWidget {
  const BotonAncho({super.key, required this.alto, required this.child});

  final double alto;
  final Widget child;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
        constraints: BoxConstraints(minHeight: alto, minWidth: double.infinity),
        child: child,
      );
}

/// Reparte [children] en una fila, o uno debajo de otro con letra grande
class FilaOColumna extends StatelessWidget {
  const FilaOColumna({super.key, required this.children, this.espacio = 10});

  final List<Widget> children;
  final double espacio;

  @override
  Widget build(BuildContext context) {
    final grande = letraGrande(context);
    final hijos = <Widget>[
      for (final (i, hijo) in children.indexed) ...[
        if (i > 0)
          grande ? SizedBox(height: espacio) : SizedBox(width: espacio),
        grande ? hijo : Expanded(child: hijo),
      ],
    ];
    return grande
        ? Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: hijos,
          )
        : Row(children: hijos);
  }
}

/// ListTile con un botón a la derecha. Con letra grande el botón baja debajo
/// del texto; si no, lo aplastaría contra el borde.
class FilaConBoton extends StatelessWidget {
  const FilaConBoton({
    super.key,
    required this.icono,
    required this.titulo,
    this.subtitulo,
    this.boton,
    this.tresLineas = false,
    this.relleno,
  });

  final Widget icono;
  final Widget titulo;
  final Widget? subtitulo;
  final Widget? boton;
  final bool tresLineas;
  final EdgeInsetsGeometry? relleno;

  @override
  Widget build(BuildContext context) {
    if (boton == null || !letraGrande(context)) {
      return ListTile(
        contentPadding: relleno,
        leading: icono,
        title: titulo,
        subtitle: subtitulo,
        isThreeLine: tresLineas && subtitulo != null,
        trailing: boton,
      );
    }
    return ListTile(
      contentPadding: relleno,
      leading: icono,
      title: titulo,
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (subtitulo != null) subtitulo!,
          const SizedBox(height: 8),
          boton!,
        ],
      ),
    );
  }
}

/// Texto corto de una línea que se reduce si no cabe, en vez de partirse
class TextoAjustado extends StatelessWidget {
  const TextoAjustado(this.texto, {super.key, this.style, this.alinear});

  final String texto;
  final TextStyle? style;
  final Alignment? alinear;

  @override
  Widget build(BuildContext context) => FittedBox(
        fit: BoxFit.scaleDown,
        alignment: alinear ?? Alignment.center,
        child: Text(texto, maxLines: 1, style: style),
      );
}
