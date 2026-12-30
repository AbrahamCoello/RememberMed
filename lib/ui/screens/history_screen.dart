import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:isar_community/isar.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../theme/app_colors.dart';
import '../widgets/animaciones.dart';
import '../widgets/letra_grande.dart';
import '../widgets/perfiles.dart';
import 'package:go_router/go_router.dart';

/// Pantalla de historial y adherencia
class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  DateTime _selectedMonth = DateTime.now();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextoAjustado(_titulo()),
        actions: [
          IconButton(
            tooltip: 'Informe para el médico',
            icon: const Icon(Icons.picture_as_pdf_rounded),
            onPressed: () => context.push('/informe'),
          ),
          const BotonPerfil(),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Resumen', icon: Icon(Icons.donut_large_rounded)),
            Tab(text: 'Calendario', icon: Icon(Icons.calendar_month_rounded)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildResumenTab(),
          _buildCalendarioTab(),
        ],
      ),
    );
  }

  String _titulo() {
    final perfil = ref.watch(perfilActivoObjetoProvider);
    if (perfil == null || perfil.esPrincipal) return 'Historial';
    return 'Historial de ${perfil.nombre}';
  }

  Widget _buildResumenTab() {
    final statsHoy = ref.watch(estadisticasHoyProvider);
    final statsSemana = ref.watch(estadisticasSemanaActualProvider);
    final statsMes = ref.watch(estadisticasMesActualProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tarjeta de adherencia principal
          _buildAdherenciaCard(),
          const SizedBox(height: 24),

          // Estadísticas por periodo
          Text(
            'Estadísticas',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),

          // Hoy
          statsHoy.when(
            data: (stats) => _buildPeriodoCard('Hoy', stats),
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
          const SizedBox(height: 12),

          // Esta semana
          statsSemana.when(
            data: (stats) => _buildPeriodoCard('Esta semana', stats),
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
          const SizedBox(height: 12),

          // Este mes
          statsMes.when(
            data: (stats) => _buildPeriodoCard('Este mes', stats),
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
        ]
            .animate(interval: 100.ms)
            .fadeIn(duration: 300.ms)
            .slideY(begin: 0.1, end: 0),
      ),
    );
  }

  Widget _buildAdherenciaCard() {
    final statsMes = ref.watch(estadisticasMesActualProvider);

    return statsMes.when(
      data: (stats) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              _getAdherenciaColor(stats.porcentajeAdherencia),
              Color.lerp(_getAdherenciaColor(stats.porcentajeAdherencia),
                  Colors.black, 0.25)!,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color:
                  _getAdherenciaColor(stats.porcentajeAdherencia).withAlpha(90),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              'Adherencia del mes',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white.withAlpha(230),
                  ),
            ),
            const SizedBox(height: 16),
            AnilloProgresoAnimado(
              valor: stats.porcentajeAdherencia / 100,
              tamano: 150,
              grosor: 12,
              color: Colors.white,
              fondo: Colors.white.withAlpha(51),
              centro: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ContadorAnimado(
                    valor: stats.porcentajeAdherencia.round(),
                    sufijo: '%',
                    estilo: Theme.of(context).textTheme.displaySmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    _getAdherenciaTexto(stats.porcentajeAdherencia),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withAlpha(230),
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: _buildRachaItem(
                    'Racha actual',
                    stats.rachaActual,
                    Icons.local_fire_department_rounded,
                    animarIcono: stats.rachaActual > 0,
                  ),
                ),
                Expanded(
                  child: _buildRachaItem(
                    'Mejor racha',
                    stats.mejorRacha,
                    Icons.emoji_events_rounded,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, __) => const SizedBox.shrink(),
    );
  }

  Widget _buildRachaItem(String label, int dias, IconData icon,
      {bool animarIcono = false}) {
    Widget icono = Icon(icon, color: Colors.white, size: 28);
    if (animarIcono && MediaQuery.maybeDisableAnimationsOf(context) != true) {
      // La llama late mientras la racha sigue viva
      icono = icono.animate(onPlay: (c) => c.repeat(reverse: true)).scaleXY(
          begin: 0.9, end: 1.15, duration: 700.ms, curve: Curves.easeInOut);
    }
    return Column(
      children: [
        icono,
        const SizedBox(height: 4),
        ContadorAnimado(
          valor: dias,
          sufijo: dias == 1 ? ' día' : ' días',
          estilo: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: TextoAjustado(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.white.withAlpha(204),
                ),
          ),
        ),
      ],
    );
  }

  Widget _buildPeriodoCard(String titulo, EstadisticasAdherencia stats) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titulo,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    'Tomadas',
                    stats.dosisTomadasTotal,
                    AppColors.tomada,
                    Icons.check_circle_rounded,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    'Pendientes',
                    stats.dosisPendientes,
                    AppColors.pendiente,
                    Icons.schedule_rounded,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    'Omitidas',
                    stats.dosisOmitidas,
                    AppColors.omitida,
                    Icons.cancel_rounded,
                  ),
                ),
              ],
            ),
            if (stats.totalDosis > 0) ...[
              const SizedBox(height: 12),
              BarraProgresoAnimada(
                valor: stats.porcentajeAdherencia / 100,
                color: _getAdherenciaColor(stats.porcentajeAdherencia),
              ),
              const SizedBox(height: 4),
              Text(
                '${stats.porcentajeAdherencia.toStringAsFixed(0)}% de adherencia',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, int value, Color color, IconData icon) {
    final esOscuro = Theme.of(context).brightness == Brightness.dark;
    final colorTexto =
        esOscuro ? Color.lerp(color, Colors.white, 0.45)! : color;
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withValues(alpha: esOscuro ? 0.3 : 0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: colorTexto, size: 22),
        ),
        const SizedBox(height: 4),
        ContadorAnimado(
          valor: value,
          estilo: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorTexto,
              ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: TextoAjustado(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      ],
    );
  }

  Widget _buildCalendarioTab() {
    return Column(
      children: [
        // Selector de mes
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    _selectedMonth = DateTime(
                      _selectedMonth.year,
                      _selectedMonth.month - 1,
                    );
                  });
                },
                icon: const Icon(Icons.chevron_left),
              ),
              Expanded(
                child: AnimatedSwitcher(
                  duration: duracionAnimacion(
                      context, const Duration(milliseconds: 250)),
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(scale: animation, child: child),
                  ),
                  child: TextoAjustado(
                    DateFormat('MMMM yyyy', 'es_ES').format(_selectedMonth),
                    key: ValueKey(_selectedMonth),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    _selectedMonth = DateTime(
                      _selectedMonth.year,
                      _selectedMonth.month + 1,
                    );
                  });
                },
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),

        // Calendario
        Expanded(
          child: _buildCalendar(),
        ),

        // Leyenda
        Padding(
          padding: const EdgeInsets.all(16),
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 16,
            runSpacing: 6,
            children: [
              _buildLeyendaItem('100%', AppColors.tomada),
              _buildLeyendaItem('50-99%', AppColors.pospuesta),
              _buildLeyendaItem('0-49%', AppColors.omitida),
              _buildLeyendaItem(
                'Sin dosis',
                Theme.of(context).colorScheme.surfaceContainerHighest,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCalendar() {
    final inicioMes = DateTime(_selectedMonth.year, _selectedMonth.month, 1);
    final finMes = DateTime(_selectedMonth.year, _selectedMonth.month + 1, 0);
    // El rango llega hasta el inicio del mes siguiente para incluir el último día
    final inicioMesSiguiente =
        DateTime(_selectedMonth.year, _selectedMonth.month + 1, 1);

    final mapaAdherencia = ref.watch(
      mapaAdherenciaProvider(DateRangeStats(inicioMes, inicioMesSiguiente)),
    );

    return mapaAdherencia.when(
      data: (mapa) => _buildCalendarGrid(inicioMes, finMes, mapa),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, __) => const Center(child: Text('Error al cargar datos')),
    );
  }

  Widget _buildCalendarGrid(
    DateTime inicioMes,
    DateTime finMes,
    Map<DateTime, double> mapa,
  ) {
    final theme = Theme.of(context);
    final diasSemana = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];

    // Calcular el primer día del calendario (puede ser del mes anterior)
    final primerDiaSemana = inicioMes.weekday; // 1 = lunes
    final diasPrevios = primerDiaSemana - 1;
    final primerDiaCalendario = inicioMes.subtract(Duration(days: diasPrevios));

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // Cabecera de días de la semana
          Row(
            children: diasSemana
                .map((dia) => Expanded(
                      child: Center(
                        child: TextoAjustado(
                          dia,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: 8),

          // Grid de días
          Expanded(
            child: GridView.builder(
              // Clave por mes: al cambiar de mes los días vuelven a entrar animados
              key: ValueKey(_selectedMonth),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                childAspectRatio: 1,
                crossAxisSpacing: 4,
                mainAxisSpacing: 4,
              ),
              itemCount: 42, // 6 semanas
              itemBuilder: (context, index) {
                final dia = primerDiaCalendario.add(Duration(days: index));
                final esDelMes = dia.month == _selectedMonth.month;
                final esHoy = _esHoy(dia);

                final fechaKey = DateTime(dia.year, dia.month, dia.day);
                final adherencia = mapa[fechaKey];

                return GestureDetector(
                  onTap: esDelMes ? () => _mostrarDetallesDia(dia) : null,
                  child: Container(
                    decoration: BoxDecoration(
                      color: esDelMes
                          ? _getColorPorAdherencia(adherencia)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                      border: esHoy
                          ? Border.all(
                              color: theme.colorScheme.primary,
                              width: 2,
                            )
                          : null,
                    ),
                    child: Center(
                      child: Text(
                        '${dia.day}',
                        style: TextStyle(
                          fontWeight:
                              esHoy ? FontWeight.bold : FontWeight.normal,
                          color: esDelMes
                              ? (adherencia != null
                                  ? Colors.white
                                  : theme.textTheme.bodyMedium?.color)
                              : theme.textTheme.bodyMedium?.color
                                  ?.withAlpha(77),
                        ),
                      ),
                    ),
                  ),
                )
                    .animate(delay: (index * 12).ms)
                    .fadeIn(duration: 250.ms)
                    .scaleXY(begin: 0.6, end: 1, curve: Curves.easeOutBack);
              },
            ),
          ),
        ],
      ),
    );
  }

  bool _esHoy(DateTime dia) {
    final hoy = DateTime.now();
    return dia.year == hoy.year && dia.month == hoy.month && dia.day == hoy.day;
  }

  Color _getColorPorAdherencia(double? adherencia) {
    // Sin dosis vencidas ese día (o día futuro): color neutro del tema
    if (adherencia == null) {
      return Theme.of(context).colorScheme.surfaceContainerHighest;
    }
    if (adherencia >= 1.0) return AppColors.tomada;
    if (adherencia >= 0.5) return AppColors.pospuesta;
    return AppColors.omitida;
  }

  Widget _buildLeyendaItem(String texto, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          texto,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  void _mostrarDetallesDia(DateTime dia) {
    final startOfDay = DateTime(dia.year, dia.month, dia.day);
    final endOfDay = DateTime(dia.year, dia.month, dia.day + 1)
        .subtract(const Duration(milliseconds: 1));
    final rango = DateRange(startOfDay, endOfDay);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.5,
        minChildSize: 0.3,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormat('EEEE, d MMMM', 'es_ES').format(dia),
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Divider(height: 24),
                Expanded(
                  // Consumer para que la hoja se actualice cuando llegan los
                  // datos (antes se leían una vez y se quedaba cargando)
                  child: Consumer(builder: (context, ref, _) {
                    final dosisRange = ref.watch(dosisEnRangoProvider(rango));
                    return dosisRange.when(
                      data: (dosis) {
                        if (dosis.isEmpty) {
                          return const Center(
                            child: Text('No hay dosis para este día'),
                          );
                        }
                        return ListView.builder(
                          controller: scrollController,
                          itemCount: dosis.length,
                          itemBuilder: (context, index) {
                            final d = dosis[index];
                            return ListTile(
                              leading: Icon(
                                _getIconoEstado(d.estado),
                                color: _getColorEstado(d.estado),
                              ),
                              title: FutureBuilder<Medicamento?>(
                                future: _getMedicamento(d.medicamentoUuid),
                                builder: (context, snapshot) {
                                  return Text(
                                      snapshot.data?.nombre ?? 'Cargando...');
                                },
                              ),
                              subtitle: Text(
                                DateFormat('HH:mm')
                                    .format(d.fechaHoraProgramada),
                              ),
                              trailing: Text(
                                d.estado.nombre,
                                style: TextStyle(
                                  color: _getColorEstado(d.estado),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            );
                          },
                        );
                      },
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      error: (_, __) => const Center(child: Text('Error')),
                    );
                  }),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<Medicamento?> _getMedicamento(String uuid) async {
    final isar = await ref.read(isarProvider.future);
    final medicamentos =
        await isar.medicamentos.filter().uuidEqualTo(uuid).findAll();
    return medicamentos.isNotEmpty ? medicamentos.first : null;
  }

  IconData _getIconoEstado(EstadoDosis estado) =>
      AppColors.iconoDeEstado(estado);

  Color _getColorEstado(EstadoDosis estado) => AppColors.deEstado(estado);

  Color _getAdherenciaColor(double porcentaje) =>
      AppColors.deAdherencia(porcentaje);

  String _getAdherenciaTexto(double porcentaje) {
    if (porcentaje >= 90) return '¡Excelente!';
    if (porcentaje >= 70) return 'Buen progreso';
    if (porcentaje >= 50) return 'Puedes mejorar';
    return 'Necesitas atención';
  }
}
