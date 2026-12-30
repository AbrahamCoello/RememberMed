import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../services/services.dart';
import '../theme/app_colors.dart';
import '../widgets/animaciones.dart';
import '../widgets/letra_grande.dart';
import '../widgets/margen_sistema.dart';

/// Informe del cumplimiento para el médico: resumen en pantalla y PDF para
/// compartir (WhatsApp, correo, Drive…) o imprimir.
///
/// El PDF no se dibuja dentro de la app: se abre con el visor de impresión de
/// Android. Pintar las páginas como imágenes en Flutter hacía fallar el motor
/// gráfico en algunos dispositivos.
class InformeScreen extends ConsumerStatefulWidget {
  const InformeScreen({super.key});

  @override
  ConsumerState<InformeScreen> createState() => _InformeScreenState();
}

class _InformeScreenState extends ConsumerState<InformeScreen> {
  PeriodoInforme _periodo = PeriodoInforme.ultimos30;
  bool _carta = true;
  bool _generando = false;

  /// Persona del informe; null = todas. Arranca con la que se está viendo.
  String? _perfilUuid;
  bool _inicializado = false;

  Future<DatosInforme>? _datos;
  String _claveDatos = '';

  PdfPageFormat get _formato =>
      _carta ? PdfPageFormat.letter : PdfPageFormat.a4;

  Future<DatosInforme> _cargar(Perfil? perfil) {
    final clave = '${perfil?.uuid ?? 'todos'}-${_periodo.name}';
    if (_datos == null || clave != _claveDatos) {
      _claveDatos = clave;
      _datos = ref.read(isarProvider.future).then((isar) =>
          InformeService(isar).datos(perfil: perfil, periodo: _periodo));
    }
    return _datos!;
  }

  Future<void> _compartir(DatosInforme datos, String nombre) async {
    setState(() => _generando = true);
    try {
      final bytes = await InformeService.generarPdf(datos, _formato);
      await Printing.sharePdf(bytes: bytes, filename: nombre);
    } catch (e) {
      _error(e);
    } finally {
      if (mounted) setState(() => _generando = false);
    }
  }

  Future<void> _imprimir(DatosInforme datos, String nombre) async {
    try {
      await Printing.layoutPdf(
        name: nombre,
        format: _formato,
        onLayout: (formato) => InformeService.generarPdf(datos, formato),
      );
    } catch (e) {
      _error(e);
    }
  }

  void _error(Object e) {
    if (!mounted) return;
    mostrarMensaje(
      ScaffoldMessenger.of(context),
      texto: 'No se pudo generar el PDF: $e',
      icono: Icons.error_outline,
      color: AppColors.omitida,
    );
  }

  @override
  Widget build(BuildContext context) {
    final perfiles =
        ref.watch(perfilesProvider).valueOrNull ?? const <Perfil>[];
    if (!_inicializado && perfiles.isNotEmpty) {
      _inicializado = true;
      _perfilUuid = ref.read(perfilActivoProvider) ??
          (perfiles.length == 1 ? perfiles.first.uuid : null);
    }
    Perfil? perfil;
    for (final p in perfiles) {
      if (p.uuid == _perfilUuid) perfil = p;
    }
    final nombreArchivo = _nombreArchivo(perfil);

    return Scaffold(
      appBar: AppBar(title: const TextoAjustado('Informe para el médico')),
      body: FutureBuilder<DatosInforme>(
        future: _cargar(perfil),
        builder: (context, snapshot) {
          final datos = snapshot.data;
          return ListView(
            padding: margenConBarraSistema(
                context, const EdgeInsets.fromLTRB(16, 0, 16, 32)),
            children: [
              if (perfiles.length > 1) ...[
                _Chips(children: [
                  for (final p in perfiles)
                    ChoiceChip(
                      showCheckmark: false,
                      avatar: EmojiIcono(p.emoji),
                      label: Text(p.nombre),
                      selected: _perfilUuid == p.uuid,
                      onSelected: (_) => setState(() => _perfilUuid = p.uuid),
                    ),
                  ChoiceChip(
                    showCheckmark: false,
                    avatar: const EmojiIcono('👪'),
                    label: const Text('Todos'),
                    selected: _perfilUuid == null,
                    onSelected: (_) => setState(() => _perfilUuid = null),
                  ),
                ]),
                const SizedBox(height: 8),
              ],
              _Chips(children: [
                for (final p in PeriodoInforme.values)
                  ChoiceChip(
                    label: Text(p.etiqueta),
                    selected: _periodo == p,
                    onSelected: (_) => setState(() => _periodo = p),
                  ),
              ]),
              const SizedBox(height: 16),
              if (datos == null)
                const Padding(
                  padding: EdgeInsets.all(48),
                  child: Center(child: CircularProgressIndicator()),
                )
              else
                _Resumen(key: ValueKey(_claveDatos), datos: datos),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text('Tamaño de papel',
                        style: Theme.of(context).textTheme.bodyMedium),
                  ),
                  const SizedBox(width: 8),
                  SegmentedButton<bool>(
                    showSelectedIcon: false,
                    segments: const [
                      ButtonSegment(value: true, label: Text('Carta')),
                      ButtonSegment(value: false, label: Text('A4')),
                    ],
                    selected: {_carta},
                    onSelectionChanged: (v) => setState(() => _carta = v.first),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              BotonAncho(
                alto: 54,
                child: Rebote(
                  child: FilledButton.icon(
                    onPressed: datos == null || _generando
                        ? null
                        : () => _compartir(datos, nombreArchivo),
                    icon: _generando
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.share_rounded),
                    label: const Text('Compartir PDF'),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              BotonAncho(
                alto: 50,
                child: OutlinedButton.icon(
                  onPressed: datos == null
                      ? null
                      : () => _imprimir(datos, nombreArchivo),
                  icon: const Icon(Icons.print_rounded),
                  label: const Text('Ver o imprimir'),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'El PDF incluye los medicamentos con su frecuencia e indicaciones, '
                'el cumplimiento de cada uno y el registro de cada toma con su hora.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          );
        },
      ),
    );
  }

  String _nombreArchivo(Perfil? perfil) {
    final quien = perfil == null
        ? 'familia'
        : perfil.nombre
            .toLowerCase()
            .replaceAll(RegExp(r'[^a-z0-9áéíóúñü]+'), '_')
            .replaceAll(RegExp(r'^_+|_+$'), '');
    final fecha = DateFormat('yyyy-MM-dd').format(DateTime.now());
    return 'informe_recuerdamed_${quien.isEmpty ? 'paciente' : quien}_$fecha.pdf';
  }
}

class _Chips extends StatelessWidget {
  const _Chips({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final c in children)
            Padding(padding: const EdgeInsets.only(right: 8), child: c),
        ],
      ),
    );
  }
}

/// Lo mismo que el PDF, en pantalla: cumplimiento global y por medicamento
class _Resumen extends StatelessWidget {
  const _Resumen({super.key, required this.datos});

  final DatosInforme datos;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final adherencia = datos.adherencia;
    final color = adherencia == null
        ? theme.colorScheme.primary
        : AppColors.deAdherencia(adherencia);
    final formato = DateFormat('d MMM', 'es_ES');
    final ultimoDia = datos.hasta.subtract(const Duration(days: 1));
    final filas = datos.filas.where((f) => f.previstas > 0).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color, Color.lerp(color, Colors.black, 0.25)!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              AnilloProgresoAnimado(
                valor: (adherencia ?? 0) / 100,
                tamano: 96,
                grosor: 9,
                color: Colors.white,
                fondo: Colors.white.withValues(alpha: 0.25),
                centro: adherencia == null
                    ? const Text('—',
                        style: TextStyle(color: Colors.white, fontSize: 24))
                    : ContadorAnimado(
                        valor: adherencia.round(),
                        sufijo: '%',
                        estilo: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      datos.perfil == null
                          ? 'Todas las personas'
                          : datos.perfil!.nombre,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '${formato.format(datos.desde)} – ${formato.format(ultimoDia)}',
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      adherencia == null
                          ? 'Aún no hay tomas en este periodo'
                          : '${datos.tomadas} de ${datos.previstas} tomas cumplidas',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.08, end: 0),
        const SizedBox(height: 12),
        _Cifras([
          _Cifra(
              valor: datos.aTiempo,
              etiqueta: 'A tiempo',
              color: AppColors.tomada),
          _Cifra(
              valor: datos.tarde,
              etiqueta: 'Tarde',
              color: AppColors.pospuesta),
          _Cifra(
              valor: datos.omitidas,
              etiqueta: 'Omitidas',
              color: AppColors.omitida),
          _Cifra(
            valor: datos.sinRegistrar,
            etiqueta: 'Sin registrar',
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ]),
        if (filas.isNotEmpty) ...[
          const SizedBox(height: 16),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Por medicamento',
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  for (final f in filas) ...[
                    Row(
                      children: [
                        Text(f.medicamento.icono ?? f.medicamento.tipo.icono),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${f.medicamento.nombre} · ${f.medicamento.dosis}',
                            maxLines: letraGrande(context) ? 3 : 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        Text(
                          '${f.adherencia!.round()}%',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: AppColors.deAdherencia(f.adherencia!),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    BarraProgresoAnimada(
                      valor: f.adherencia! / 100,
                      color: AppColors.deAdherencia(f.adherencia!),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${f.tomadas} de ${f.previstas} · ${f.tarde} tarde · '
                      '${f.omitidas} omitidas',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
              ),
            ),
          ).animate().fadeIn(delay: 150.ms, duration: 350.ms),
        ],
      ],
    );
  }
}

/// Las cuatro cifras en una fila, o de dos en dos con letra grande
class _Cifras extends StatelessWidget {
  const _Cifras(this.cifras);

  final List<_Cifra> cifras;

  @override
  Widget build(BuildContext context) {
    if (!letraGrande(context)) return Row(children: cifras);
    return Column(
      children: [
        Row(children: cifras.sublist(0, 2)),
        const SizedBox(height: 6),
        Row(children: cifras.sublist(2)),
      ],
    );
  }
}

class _Cifra extends StatelessWidget {
  const _Cifra(
      {required this.valor, required this.etiqueta, required this.color});

  final int valor;
  final String etiqueta;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final esOscuro = Theme.of(context).brightness == Brightness.dark;
    final colorTexto =
        esOscuro ? Color.lerp(color, Colors.white, 0.45)! : color;
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 3),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: esOscuro ? 0.22 : 0.10),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            ContadorAnimado(
              valor: valor,
              estilo: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: colorTexto,
              ),
            ),
            TextoAjustado(
              etiqueta,
              style: TextStyle(
                  fontSize: 11, color: colorTexto, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
