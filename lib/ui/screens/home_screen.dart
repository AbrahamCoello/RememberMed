import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:isar_community/isar.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../theme/app_colors.dart';
import '../widgets/animaciones.dart';
import '../widgets/dose_card.dart';
import '../widgets/letra_grande.dart';
import '../widgets/perfiles.dart';

/// Pantalla principal "Hoy" con lista de dosis y próxima dosis destacada
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dosisHoy = ref.watch(dosisHoyProvider);
    final proximaDosis = ref.watch(proximaDosisProvider);
    final estadisticasHoy = ref.watch(estadisticasHoyProvider);
    final estadoAvisos = ref.watch(estadoAvisosProvider).valueOrNull;
    final faltaConfigurar = estadoAvisos != null && !estadoAvisos.todoListo;
    final listaHoy = dosisHoy.valueOrNull ?? const <Dosis>[];
    // Viendo a todas las personas: cada dosis dice de quién es
    final mostrarPerfil = ref.watch(perfilActivoObjetoProvider) == null &&
        ref.watch(variasPersonasProvider);
    final perfilesPorUuid = {
      for (final p
          in ref.watch(perfilesProvider).valueOrNull ?? const <Perfil>[])
        p.uuid: p,
    };

    return Scaffold(
      body: RefreshIndicator(
        edgeOffset: MediaQuery.paddingOf(context).top + kToolbarHeight,
        onRefresh: () async {
          ref.invalidate(dosisHoyProvider);
          ref.invalidate(proximaDosisProvider);
          ref.invalidate(estadisticasHoyProvider);
        },
        child: CustomScrollView(
          slivers: [
            _CabeceraHoy(
              dosisHoy: listaHoy,
              faltaConfigurar: faltaConfigurar,
            ),

            // Aviso si el teléfono puede bloquear las notificaciones
            if (faltaConfigurar)
              SliverToBoxAdapter(child: _buildAvisoConfiguracion(context)),

            // Próxima dosis destacada
            SliverToBoxAdapter(
              child: proximaDosis.maybeWhen(
                data: (dosis) {
                  if (dosis == null) return const SizedBox.shrink();
                  return FutureBuilder<Medicamento?>(
                    future: _getMedicamento(ref, dosis.medicamentoUuid),
                    builder: (context, snapshot) {
                      if (snapshot.data == null) return const SizedBox.shrink();
                      return _ProximaDosisCard(
                        dosis: dosis,
                        medicamento: snapshot.data!,
                      );
                    },
                  );
                },
                orElse: () => const SizedBox.shrink(),
              ),
            ),

            // Resumen del día
            SliverToBoxAdapter(
              child: estadisticasHoy.maybeWhen(
                data: (stats) => _buildResumen(context, stats),
                orElse: () => const SizedBox.shrink(),
              ),
            ),

            // Título "Dosis de hoy"
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 6),
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        'Dosis de hoy',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (listaHoy.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 9, vertical: 2),
                        decoration: BoxDecoration(
                          color: Theme.of(context)
                              .colorScheme
                              .primary
                              .withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${listaHoy.length}',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      )
                          .animate()
                          .scale(duration: 300.ms, curve: Curves.easeOutBack),
                  ],
                ),
              ),
            ),

            // Lista de dosis del día
            dosisHoy.when(
              data: (dosis) {
                if (dosis.isEmpty) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: EstadoVacio(
                      icono: Icons.event_available_rounded,
                      titulo: 'No hay dosis programadas para hoy',
                      mensaje:
                          'Agrega un medicamento y te avisaremos a su hora.',
                      accion: FilledButton.icon(
                        onPressed: () => context.push('/medication/new'),
                        icon: const Icon(Icons.add),
                        label: const Text('Agregar medicamento'),
                      ),
                    ),
                  );
                }

                return SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final dosisItem = dosis[index];
                      return FutureBuilder<Medicamento?>(
                        future: _getMedicamento(ref, dosisItem.medicamentoUuid),
                        builder: (context, snapshot) {
                          if (snapshot.data == null) {
                            return const SizedBox.shrink();
                          }
                          return DoseCard(
                            key: ValueKey(dosisItem.uuid),
                            dosis: dosisItem,
                            medicamento: snapshot.data!,
                            perfil: mostrarPerfil
                                ? perfilesPorUuid[snapshot.data!.perfilUuid]
                                : null,
                            indice: index,
                          );
                        },
                      );
                    },
                    childCount: dosis.length,
                  ),
                );
              },
              loading: () => const SliverFillRemaining(
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, stack) => SliverFillRemaining(
                child: Center(child: Text('Error: $error')),
              ),
            ),

            // Espacio al final
            const SliverToBoxAdapter(child: SizedBox(height: 96)),
          ],
        ),
      ),
      floatingActionButton: Rebote(
        child: FloatingActionButton.extended(
          onPressed: () => context.push('/medication/new'),
          icon: const Icon(Icons.add_rounded),
          label: const Text('Medicamento'),
        ),
      )
          .animate()
          .scale(delay: 300.ms, duration: 400.ms, curve: Curves.easeOutBack),
    );
  }

  /// Tres contadores de color: tomadas, pendientes y omitidas
  Widget _buildResumen(BuildContext context, EstadisticasAdherencia stats) {
    if (stats.totalDosis == 0) return const SizedBox.shrink();

    final tiles = [
      _TileResumen(
        icono: Icons.check_circle_rounded,
        color: AppColors.tomada,
        valor: stats.dosisTomadasTotal,
        etiqueta: 'Tomadas',
      ),
      _TileResumen(
        icono: Icons.schedule_rounded,
        color: AppColors.pendiente,
        valor: stats.dosisPendientes,
        etiqueta: 'Pendientes',
      ),
      _TileResumen(
        icono: Icons.cancel_rounded,
        color: AppColors.omitida,
        valor: stats.dosisOmitidas,
        etiqueta: 'Omitidas',
      ),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: [
          for (var i = 0; i < tiles.length; i++) ...[
            if (i > 0) const SizedBox(width: 10),
            Expanded(
              child: tiles[i]
                  .animate(delay: (100 + 80 * i).ms)
                  .fadeIn(duration: 350.ms)
                  .scaleXY(begin: 0.85, end: 1, curve: Curves.easeOutBack),
            ),
          ],
        ],
      ),
    );
  }

  /// Tarjeta que avisa de que el teléfono puede bloquear los avisos
  Widget _buildAvisoConfiguracion(BuildContext context) {
    final theme = Theme.of(context);
    return TarjetaAnimada(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      color: theme.colorScheme.errorContainer,
      onTap: () => context.push('/configurar-avisos'),
      child: ListTile(
        leading: Icon(Icons.warning_amber_rounded,
                color: theme.colorScheme.onErrorContainer)
            .animate(onPlay: (c) => c.repeat(reverse: true))
            .scaleXY(begin: 1, end: 1.15, duration: 700.ms),
        title: Text(
          'Tu teléfono puede bloquear los avisos',
          style: TextStyle(
            color: theme.colorScheme.onErrorContainer,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          'Toca aquí para permitir que lleguen a su hora aunque la app esté cerrada.',
          style: TextStyle(color: theme.colorScheme.onErrorContainer),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 300.ms)
        .shakeX(delay: 400.ms, hz: 3, amount: 3);
  }

  Future<Medicamento?> _getMedicamento(WidgetRef ref, String uuid) async {
    final isar = await ref.read(isarProvider.future);
    return isar.medicamentos.filter().uuidEqualTo(uuid).findFirst();
  }
}

/// Cabecera de color según la hora del día, con saludo, fecha y progreso
class _CabeceraHoy extends ConsumerWidget {
  const _CabeceraHoy({required this.dosisHoy, required this.faltaConfigurar});

  final List<Dosis> dosisHoy;
  final bool faltaConfigurar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activo = ref.watch(perfilActivoObjetoProvider);
    final principal = ref.watch(perfilPrincipalProvider);
    final variasPersonas = ref.watch(variasPersonasProvider);
    final ahora = DateTime.now();
    final periodo = PeriodoDelDia.de(ahora);
    final colorTexto = periodo.colorTexto;
    final total = dosisHoy.length;
    final tomadas =
        dosisHoy.where((d) => d.estado == EstadoDosis.tomada).length;
    final completo = total > 0 && tomadas == total;
    final theme = Theme.of(context);

    final fechaMinusculas = DateFormat('EEEE, d MMMM', 'es_ES').format(ahora);
    final fecha = fechaMinusculas.isEmpty
        ? fechaMinusculas
        : fechaMinusculas[0].toUpperCase() + fechaMinusculas.substring(1);
    final nombre =
        principal == null || principal.nombre == 'Yo' ? null : principal.nombre;
    final otraPersona = activo != null && !activo.esPrincipal ? activo : null;
    final todos = activo == null && variasPersonas;
    final String resumen;
    if (total == 0) {
      resumen = otraPersona != null
          ? '${otraPersona.emoji} ${otraPersona.nombre} no tiene tomas hoy'
          : 'Sin tomas para hoy';
    } else if (otraPersona != null) {
      resumen = completo
          ? '¡${otraPersona.nombre} completó sus tomas! 🎉'
          : '${otraPersona.emoji} ${otraPersona.nombre}: $tomadas de $total tomas';
    } else if (todos) {
      resumen = completo
          ? '¡Todos al día! 🎉'
          : 'Entre todos: $tomadas de $total tomas';
    } else {
      resumen = completo
          ? '¡Completaste todas tus tomas! 🎉'
          : 'Llevas $tomadas de $total tomas';
    }

    Widget textoResumen = Text(
      resumen,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: colorTexto,
        fontWeight: FontWeight.w600,
      ),
    );
    if (completo) {
      textoResumen = textoResumen
          .animate(onPlay: (c) => c.repeat())
          .shimmer(duration: 1800.ms, delay: 1200.ms, color: Colors.white);
    }

    return SliverAppBar(
      pinned: true,
      expandedHeight: 178,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      foregroundColor: colorTexto,
      systemOverlayStyle: periodo.textoClaro
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      title: Text('Hoy', style: TextStyle(color: colorTexto)),
      actions: [
        const BotonPerfil(),
        IconButton(
          icon: Badge(
            isLabelVisible: faltaConfigurar,
            child: Icon(Icons.notifications_rounded, color: colorTexto),
          ),
          tooltip: 'Configurar avisos',
          onPressed: () => context.push('/configurar-avisos'),
        ),
        const SizedBox(width: 4),
      ],
      flexibleSpace: DecoratedBox(
        decoration: BoxDecoration(
          gradient: periodo.gradiente,
          borderRadius:
              const BorderRadius.vertical(bottom: Radius.circular(28)),
        ),
        child: FlexibleSpaceBar(
          collapseMode: CollapseMode.parallax,
          background: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, kToolbarHeight, 20, 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    // Con letra grande se reduce en vez de desbordarse
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.bottomLeft,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            nombre == null
                                ? '${periodo.saludo} ${periodo.emoji}'
                                : '${periodo.saludo}, $nombre ${periodo.emoji}',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: colorTexto,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            fecha,
                            style: theme.textTheme.bodyLarge
                                ?.copyWith(color: colorTexto),
                          ),
                          const SizedBox(height: 6),
                          textoResumen,
                        ]
                            .animate(interval: 70.ms)
                            .fadeIn(duration: 400.ms)
                            .slideX(begin: -0.08, end: 0),
                      ),
                    ),
                  ),
                  if (total > 0)
                    AnilloProgresoAnimado(
                      valor: tomadas / total,
                      tamano: 72,
                      grosor: 7,
                      color: colorTexto,
                      fondo: colorTexto.withValues(alpha: 0.22),
                      centro: Text(
                        '$tomadas/$total',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: colorTexto,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ).animate().scale(
                        delay: 200.ms,
                        duration: 500.ms,
                        curve: Curves.easeOutBack),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Tarjeta "Próxima dosis". Se refresca sola para que la cuenta atrás no se
/// quede congelada y ofrece marcarla como tomada cuando ya toca.
class _ProximaDosisCard extends ConsumerStatefulWidget {
  const _ProximaDosisCard({required this.dosis, required this.medicamento});

  final Dosis dosis;
  final Medicamento medicamento;

  @override
  ConsumerState<_ProximaDosisCard> createState() => _ProximaDosisCardState();
}

class _ProximaDosisCardState extends ConsumerState<_ProximaDosisCard> {
  Timer? _reloj;
  bool _guardando = false;

  @override
  void initState() {
    super.initState();
    _reloj = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _reloj?.cancel();
    super.dispose();
  }

  Future<void> _marcarTomada() async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _guardando = true);
    try {
      await ref
          .read(dosisNotifierProvider.notifier)
          .marcarComoTomada(widget.dosis.uuid);
      HapticFeedback.mediumImpact();
      mostrarMensaje(
        messenger,
        texto: '¡Bien hecho! ${widget.medicamento.nombre} registrada',
        icono: Icons.check_circle_rounded,
        color: AppColors.tomada,
      );
    } catch (e) {
      mostrarMensaje(
        messenger,
        texto: 'No se pudo registrar la dosis: $e',
        icono: Icons.error_outline,
        color: AppColors.omitida,
      );
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dosis = widget.dosis;
    final medicamento = widget.medicamento;
    final minutos =
        dosis.fechaHoraProgramada.difference(DateTime.now()).inMinutes;
    final yaToca = minutos <= 15;
    final sinAnimaciones = MediaQuery.maybeDisableAnimationsOf(context) == true;

    String tiempoTexto;
    if (minutos < 0) {
      tiempoTexto = '¡Es la hora!';
    } else if (minutos == 0) {
      tiempoTexto = 'En menos de 1 minuto';
    } else if (minutos < 60) {
      tiempoTexto = 'En $minutos ${minutos == 1 ? 'minuto' : 'minutos'}';
    } else {
      final horas = minutos ~/ 60;
      final resto = minutos % 60;
      tiempoTexto = resto == 0 ? 'En $horas h' : 'En $horas h $resto min';
    }

    Widget reloj = Icon(
      yaToca ? Icons.alarm_rounded : Icons.access_time_rounded,
      color: Colors.white,
      size: 20,
    );
    if (yaToca && !sinAnimaciones) {
      reloj = reloj
          .animate(onPlay: (c) => c.repeat())
          .shakeX(hz: 6, amount: 2, duration: 600.ms)
          // Pausa entre sacudidas (efecto que no cambia nada)
          .then()
          .scaleXY(begin: 1, end: 1, duration: 900.ms);
    }

    Widget tarjeta = Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      decoration: BoxDecoration(
        gradient: AppColors.gradienteProxima,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.marcaFuerte.withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Círculos decorativos
          Positioned(
            right: -30,
            top: -30,
            child: _Burbuja(tamano: 120, opacidad: 0.10),
          ),
          Positioned(
            right: 50,
            bottom: -40,
            child: _Burbuja(tamano: 90, opacidad: 0.07),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    reloj,
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'PRÓXIMA DOSIS',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Center(
                        child: EmojiIcono(
                          medicamento.icono ?? medicamento.tipo.icono,
                          tamano: 32,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            medicamento.nombre,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            medicamento.dosis,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _TiempoYBoton(
                  tiempo: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            tiempoTexto,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Text(
                          DateFormat('HH:mm').format(dosis.fechaHoraProgramada),
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  boton: minutos > 60
                      ? null
                      : Rebote(
                          child: FilledButton.icon(
                            onPressed: _guardando ? null : _marcarTomada,
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: AppColors.marcaFuerte,
                              iconColor: AppColors.marcaFuerte,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 14),
                            ),
                            icon: const Icon(Icons.check_rounded),
                            label: const Text('Tomada'),
                          ),
                        )
                          .animate()
                          .fadeIn(duration: 300.ms)
                          .scaleXY(begin: 0.8, end: 1),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    tarjeta = tarjeta
        .animate()
        .fadeIn(duration: 450.ms)
        .slideY(begin: 0.15, end: 0, curve: Curves.easeOutCubic);
    if (!sinAnimaciones) {
      tarjeta = tarjeta.animate(delay: 700.ms).shimmer(
          duration: 1400.ms, color: Colors.white.withValues(alpha: 0.25));
    }
    return tarjeta;
  }
}

/// La hora con el botón "Tomada" al lado, o debajo con letra grande
class _TiempoYBoton extends StatelessWidget {
  const _TiempoYBoton({required this.tiempo, this.boton});

  final Widget tiempo;
  final Widget? boton;

  @override
  Widget build(BuildContext context) {
    if (letraGrande(context)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          tiempo,
          if (boton != null) ...[const SizedBox(height: 10), boton!],
        ],
      );
    }
    return Row(
      children: [
        Expanded(child: tiempo),
        if (boton != null) ...[const SizedBox(width: 10), boton!],
      ],
    );
  }
}

class _Burbuja extends StatelessWidget {
  const _Burbuja({required this.tamano, required this.opacidad});

  final double tamano;
  final double opacidad;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: tamano,
      height: tamano,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: opacidad),
      ),
    );
  }
}

class _TileResumen extends StatelessWidget {
  const _TileResumen({
    required this.icono,
    required this.color,
    required this.valor,
    required this.etiqueta,
  });

  final IconData icono;
  final Color color;
  final int valor;
  final String etiqueta;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final esOscuro = theme.brightness == Brightness.dark;
    final colorTexto =
        esOscuro ? Color.lerp(color, Colors.white, 0.45)! : color;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: esOscuro ? 0.22 : 0.10),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.18)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withValues(alpha: esOscuro ? 0.3 : 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icono, color: colorTexto, size: 22),
          ),
          const SizedBox(height: 6),
          ContadorAnimado(
            valor: valor,
            estilo: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: colorTexto,
            ),
          ),
          TextoAjustado(
            etiqueta,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorTexto,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
