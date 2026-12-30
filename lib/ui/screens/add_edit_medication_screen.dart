import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:isar_community/isar.dart';
import 'package:uuid/uuid.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../theme/app_colors.dart';
import '../widgets/animaciones.dart';
import '../widgets/margen_sistema.dart';

/// Pantalla para agregar o editar un medicamento
class AddEditMedicationScreen extends ConsumerStatefulWidget {
  final String? medicamentoUuid;

  const AddEditMedicationScreen({
    super.key,
    this.medicamentoUuid,
  });

  bool get isEditing => medicamentoUuid != null;

  @override
  ConsumerState<AddEditMedicationScreen> createState() =>
      _AddEditMedicationScreenState();
}

class _AddEditMedicationScreenState
    extends ConsumerState<AddEditMedicationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _uuid = const Uuid();

  // Controllers
  final _nombreController = TextEditingController();
  final _dosisController = TextEditingController();
  final _notasController = TextEditingController();
  final _stockActualController = TextEditingController();
  final _stockMinimoController = TextEditingController();

  // State
  TipoMedicamento _tipoSeleccionado = TipoMedicamento.pastilla;
  Color _colorSeleccionado = const Color(0xFF6B9DFF);
  FrecuenciaTipo _frecuenciaTipo = FrecuenciaTipo.diaria;
  List<String> _horarios = ['08:00'];
  List<DiaSemana> _diasSeleccionados = [];
  int _intervaloHoras = 8;
  String _horaInicio = '08:00';
  int _diasTomaSi = 21;
  int _diasTomaNo = 7;
  DateTime _fechaInicioCiclo = DateTime.now();
  DateTime _fechaInicioPeriodo = DateTime.now();
  DateTime _fechaFinPeriodo = DateTime.now().add(const Duration(days: 7));
  bool _alertasStockHabilitadas = true;
  bool _recordatorioReabastecerHabilitado = true;
  int _diasAnticipacionReabastecer = 3;

  bool _isLoading = false;
  Medicamento? _medicamentoExistente;

  /// Persona a la que pertenece; null = la que se está viendo o la principal
  String? _perfilUuid;

  @override
  void initState() {
    super.initState();
    if (widget.isEditing) {
      _cargarMedicamento();
    } else {
      _stockActualController.text = '30';
      _stockMinimoController.text = '5';
    }
  }

  Future<void> _cargarMedicamento() async {
    setState(() => _isLoading = true);

    final isar = await ref.read(isarProvider.future);
    final medicamentos = await isar.medicamentos
        .filter()
        .uuidEqualTo(widget.medicamentoUuid!)
        .findAll();

    if (medicamentos.isNotEmpty) {
      final med = medicamentos.first;
      _medicamentoExistente = med;

      _nombreController.text = med.nombre;
      _dosisController.text = med.dosis;
      _notasController.text = med.notas ?? '';
      _stockActualController.text = med.stockActual.toString();
      _stockMinimoController.text = med.stockMinimo.toString();

      _tipoSeleccionado = med.tipo;
      _colorSeleccionado = Color(int.parse('0xFF${med.color}'));
      _frecuenciaTipo = med.frecuencia.tipo;
      _horarios = List.from(med.frecuencia.horarios);
      _diasSeleccionados = List.from(med.frecuencia.diasSemana);
      _intervaloHoras = med.frecuencia.intervaloHoras ?? 8;
      _horaInicio = med.frecuencia.horaInicio ?? '08:00';
      _diasTomaSi = med.frecuencia.diasTomaSi ?? 21;
      _diasTomaNo = med.frecuencia.diasTomaNo ?? 7;
      _fechaInicioCiclo = med.frecuencia.fechaInicioCiclo ?? DateTime.now();
      _fechaInicioPeriodo = med.frecuencia.fechaInicioPeriodo ?? DateTime.now();
      _fechaFinPeriodo = med.frecuencia.fechaFinPeriodo ??
          DateTime.now().add(const Duration(days: 7));
      _alertasStockHabilitadas = med.alertasStockHabilitadas;
      _recordatorioReabastecerHabilitado =
          med.recordatorioReabastecerHabilitado;
      _diasAnticipacionReabastecer = med.diasAnticipacionReabastecer;
      _perfilUuid = med.perfilUuid;
    }

    setState(() => _isLoading = false);
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _dosisController.dispose();
    _notasController.dispose();
    _stockActualController.dispose();
    _stockMinimoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(widget.isEditing ? 'Editar medicamento' : 'Nuevo medicamento'),
        actions: [
          if (widget.isEditing)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: _confirmarEliminar,
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding:
                    margenConBarraSistema(context, const EdgeInsets.all(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSeccion(
                      titulo: 'Información básica',
                      icono: Icons.medication_rounded,
                      color: AppColors.marcaFuerte,
                      children: [
                        _buildSelectorPerfil(),
                        _buildCampoNombre(),
                        const SizedBox(height: 16),
                        _buildCampoDosis(),
                        const SizedBox(height: 16),
                        _buildSelectorTipo(),
                        const SizedBox(height: 16),
                        _buildSelectorColor(),
                      ],
                    ),
                    const SizedBox(height: 16),

                    _buildSeccion(
                      titulo: 'Frecuencia',
                      icono: Icons.schedule_rounded,
                      color: AppColors.turquesa,
                      children: [
                        _buildSelectorFrecuencia(),
                        const SizedBox(height: 16),
                        // Al cambiar el tipo, las opciones cambian con un fundido
                        AnimatedSize(
                          duration: duracionAnimacion(
                              context, const Duration(milliseconds: 250)),
                          curve: Curves.easeOutCubic,
                          alignment: Alignment.topCenter,
                          child: AnimatedSwitcher(
                            duration: duracionAnimacion(
                                context, const Duration(milliseconds: 250)),
                            layoutBuilder: (actual, anteriores) => Stack(
                              alignment: Alignment.topLeft,
                              children: [
                                ...anteriores,
                                if (actual != null) actual
                              ],
                            ),
                            child: KeyedSubtree(
                              key: ValueKey(_frecuenciaTipo),
                              child: _buildConfiguracionFrecuencia(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    _buildSeccion(
                      titulo: 'Control de stock',
                      icono: Icons.inventory_2_rounded,
                      color: AppColors.pospuesta,
                      children: [_buildControlStock()],
                    ),
                    const SizedBox(height: 16),

                    _buildSeccion(
                      titulo: 'Notas adicionales',
                      icono: Icons.sticky_note_2_rounded,
                      color: const Color(0xFF7A4FBF),
                      children: [_buildCampoNotas()],
                    ),
                    const SizedBox(height: 24),

                    // Botón guardar
                    Rebote(
                      escala: 0.96,
                      child: SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: FilledButton.icon(
                          onPressed: _guardar,
                          icon: const Icon(Icons.check_rounded),
                          label: Text(widget.isEditing
                              ? 'Guardar cambios'
                              : 'Guardar medicamento'),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                  ]
                      .animate(interval: 60.ms)
                      .fadeIn(duration: 350.ms)
                      .slideY(begin: 0.08, end: 0),
                ),
              ),
            ),
    );
  }

  /// Bloque del formulario sobre una tarjeta, con un icono de color
  Widget _buildSeccion({
    required String titulo,
    required IconData icono,
    required Color color,
    required List<Widget> children,
  }) {
    final theme = Theme.of(context);
    final esOscuro = theme.brightness == Brightness.dark;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: esOscuro ? 0.3 : 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icono,
                    size: 20,
                    color: esOscuro
                        ? Color.lerp(color, Colors.white, 0.45)
                        : color,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  titulo,
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  /// Persona elegida en el formulario, o la que se está viendo, o la principal
  String? _perfilElegido() {
    if (_perfilUuid != null) return _perfilUuid;
    final activo = ref.read(perfilActivoProvider);
    if (activo != null) return activo;
    return ref.read(perfilPrincipalProvider)?.uuid;
  }

  /// "¿Para quién es?" (solo si el usuario lleva medicamentos de otras personas)
  Widget _buildSelectorPerfil() {
    final perfiles =
        ref.watch(perfilesProvider).valueOrNull ?? const <Perfil>[];
    if (perfiles.length < 2) return const SizedBox.shrink();
    final elegido = _perfilElegido();
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('¿Para quién es?',
              style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final p in perfiles)
                ChoiceChip(
                  showCheckmark: false,
                  avatar: Text(p.emoji),
                  label: Text(
                    p.esPrincipal && p.nombre != 'Yo'
                        ? '${p.nombre} (tú)'
                        : p.nombre,
                  ),
                  selected: elegido == p.uuid,
                  onSelected: (_) => setState(() => _perfilUuid = p.uuid),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCampoNombre() {
    return TextFormField(
      controller: _nombreController,
      decoration: const InputDecoration(
        labelText: 'Nombre del medicamento',
        hintText: 'Ej: Ibuprofeno',
        prefixIcon: Icon(Icons.medication),
      ),
      textCapitalization: TextCapitalization.words,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Ingresa el nombre del medicamento';
        }
        return null;
      },
    );
  }

  Widget _buildCampoDosis() {
    return TextFormField(
      controller: _dosisController,
      decoration: const InputDecoration(
        labelText: 'Dosis',
        hintText: 'Ej: 500mg, 10ml, 2 tabletas',
        prefixIcon: Icon(Icons.science),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Ingresa la dosis';
        }
        return null;
      },
    );
  }

  Widget _buildSelectorTipo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tipo de medicamento',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: TipoMedicamento.values.map((tipo) {
            final isSelected = _tipoSeleccionado == tipo;
            return FilterChip(
              selected: isSelected,
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(tipo.icono),
                  const SizedBox(width: 4),
                  Text(tipo.nombre),
                ],
              ),
              onSelected: (selected) {
                setState(() => _tipoSeleccionado = tipo);
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSelectorColor() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Color de identificación',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ..._coloresPredefinidos.map((color) {
              final isSelected = _colorSeleccionado == color;
              return GestureDetector(
                onTap: () => setState(() => _colorSeleccionado = color),
                child: AnimatedScale(
                  scale: isSelected ? 1.15 : 1,
                  duration: duracionAnimacion(
                      context, const Duration(milliseconds: 250)),
                  curve: Curves.easeOutBack,
                  child: AnimatedContainer(
                    duration: duracionAnimacion(
                        context, const Duration(milliseconds: 250)),
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected
                            ? Theme.of(context).colorScheme.onSurface
                            : Colors.transparent,
                        width: 3,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: color.withAlpha(128),
                                blurRadius: 8,
                                spreadRadius: 2,
                              )
                            ]
                          : null,
                    ),
                    child: isSelected
                        ? const Icon(Icons.check, color: Colors.white, size: 20)
                            .animate()
                            .scale(duration: 250.ms, curve: Curves.easeOutBack)
                        : null,
                  ),
                ),
              );
            }),
            GestureDetector(
              onTap: _mostrarSelectorColorPersonalizado,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Colors.red,
                      Colors.orange,
                      Colors.yellow,
                      Colors.green,
                      Colors.blue
                    ],
                  ),
                  shape: BoxShape.circle,
                ),
                child:
                    const Icon(Icons.colorize, color: Colors.white, size: 20),
              ),
            ),
          ],
        ),
      ],
    );
  }

  List<Color> get _coloresPredefinidos => const [
        Color(0xFF6B9DFF), // Azul
        Color(0xFF8BC34A), // Verde
        Color(0xFFFF7043), // Naranja
        Color(0xFFE91E63), // Rosa
        Color(0xFF9C27B0), // Púrpura
        Color(0xFF00BCD4), // Cyan
        Color(0xFFFFEB3B), // Amarillo
        Color(0xFF795548), // Marrón
      ];

  void _mostrarSelectorColorPersonalizado() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Selecciona un color'),
        content: SingleChildScrollView(
          child: ColorPicker(
            pickerColor: _colorSeleccionado,
            onColorChanged: (color) {
              setState(() => _colorSeleccionado = color);
            },
            enableAlpha: false,
            displayThumbColor: true,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectorFrecuencia() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tipo de frecuencia',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<FrecuenciaTipo>(
          value: _frecuenciaTipo,
          isExpanded: true,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.schedule),
          ),
          items: FrecuenciaTipo.values.map((tipo) {
            return DropdownMenuItem(
              value: tipo,
              child: Text(
                _getNombreFrecuencia(tipo),
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              setState(() {
                _frecuenciaTipo = value;
                // Reset configuraciones según el tipo
                if (value == FrecuenciaTipo.diaria && _horarios.isEmpty) {
                  _horarios = ['08:00'];
                }
              });
            }
          },
        ),
      ],
    );
  }

  String _getNombreFrecuencia(FrecuenciaTipo tipo) {
    switch (tipo) {
      case FrecuenciaTipo.diaria:
        return 'Todos los días';
      case FrecuenciaTipo.diasEspecificos:
        return 'Días específicos';
      case FrecuenciaTipo.intervaloHoras:
        return 'Cada X horas';
      case FrecuenciaTipo.ciclo:
        return 'Por ciclos';
      case FrecuenciaTipo.periodo:
        return 'Por periodo';
    }
  }

  Widget _buildConfiguracionFrecuencia() {
    switch (_frecuenciaTipo) {
      case FrecuenciaTipo.diaria:
        return _buildConfiguracionDiaria();
      case FrecuenciaTipo.diasEspecificos:
        return _buildConfiguracionDiasEspecificos();
      case FrecuenciaTipo.intervaloHoras:
        return _buildConfiguracionIntervalo();
      case FrecuenciaTipo.ciclo:
        return _buildConfiguracionCiclo();
      case FrecuenciaTipo.periodo:
        return _buildConfiguracionPeriodo();
    }
  }

  Widget _buildConfiguracionDiaria() {
    return _buildSelectorHorarios();
  }

  Widget _buildConfiguracionDiasEspecificos() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Días de la semana',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: DiaSemana.values.map((dia) {
            final isSelected = _diasSeleccionados.contains(dia);
            return FilterChip(
              selected: isSelected,
              label: Text(dia.nombreCorto),
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    _diasSeleccionados.add(dia);
                  } else {
                    _diasSeleccionados.remove(dia);
                  }
                });
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        _buildSelectorHorarios(),
      ],
    );
  }

  Widget _buildConfiguracionIntervalo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Cada cuántas horas',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<int>(
                    value: _intervaloHoras,
                    items: [4, 6, 8, 12, 24].map((h) {
                      return DropdownMenuItem(
                        value: h,
                        child: Text('$h horas'),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _intervaloHoras = value);
                      }
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hora de inicio',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: () => _seleccionarHoraInicio(),
                    child: InputDecorator(
                      decoration: const InputDecoration(),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(_horaInicio),
                          const Icon(Icons.access_time),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildConfiguracionCiclo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: TextFormField(
                initialValue: _diasTomaSi.toString(),
                decoration: const InputDecoration(
                  labelText: 'Días tomando',
                  suffixText: 'días',
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  final parsed = int.tryParse(value);
                  if (parsed != null && parsed > 0) {
                    _diasTomaSi = parsed;
                  }
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TextFormField(
                initialValue: _diasTomaNo.toString(),
                decoration: const InputDecoration(
                  labelText: 'Días sin tomar',
                  suffixText: 'días',
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  final parsed = int.tryParse(value);
                  if (parsed != null && parsed > 0) {
                    _diasTomaNo = parsed;
                  }
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildSelectorFecha(
          'Fecha de inicio del ciclo',
          _fechaInicioCiclo,
          (date) => setState(() => _fechaInicioCiclo = date),
        ),
        const SizedBox(height: 16),
        _buildSelectorHorarios(),
      ],
    );
  }

  Widget _buildConfiguracionPeriodo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSelectorFecha(
          'Fecha de inicio',
          _fechaInicioPeriodo,
          (date) => setState(() => _fechaInicioPeriodo = date),
        ),
        const SizedBox(height: 16),
        _buildSelectorFecha(
          'Fecha de fin',
          _fechaFinPeriodo,
          (date) => setState(() => _fechaFinPeriodo = date),
        ),
        const SizedBox(height: 16),
        _buildSelectorHorarios(),
      ],
    );
  }

  Widget _buildSelectorHorarios() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Horarios',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            TextButton.icon(
              onPressed: _agregarHorario,
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Agregar'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _horarios.asMap().entries.map((entry) {
            final index = entry.key;
            final horario = entry.value;
            return InputChip(
              label: Text(
                horario,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              onDeleted: _horarios.length > 1
                  ? () => setState(() => _horarios.removeAt(index))
                  : null,
              onPressed: () => _editarHorario(index),
              avatar: Icon(Icons.access_time_rounded,
                  size: 18, color: Theme.of(context).colorScheme.primary),
            )
                .animate(key: ValueKey(horario))
                .scale(duration: 300.ms, curve: Curves.easeOutBack);
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSelectorFecha(
    String titulo,
    DateTime fecha,
    Function(DateTime) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(titulo, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 8),
        InkWell(
          onTap: () async {
            final selected = await showDatePicker(
              context: context,
              initialDate: fecha,
              firstDate: DateTime.now().subtract(const Duration(days: 365)),
              lastDate: DateTime.now().add(const Duration(days: 365)),
            );
            if (selected != null) {
              onChanged(selected);
            }
          },
          child: InputDecorator(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.calendar_today),
            ),
            child: Text(
              '${fecha.day}/${fecha.month}/${fecha.year}',
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _agregarHorario() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time != null) {
      final horario =
          '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
      if (!_horarios.contains(horario)) {
        setState(() {
          _horarios.add(horario);
          _horarios.sort();
        });
      }
    }
  }

  Future<void> _editarHorario(int index) async {
    final parts = _horarios[index].split(':');
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: int.parse(parts[0]),
        minute: int.parse(parts[1]),
      ),
    );
    if (time != null) {
      final horario =
          '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
      setState(() {
        _horarios[index] = horario;
        _horarios.sort();
      });
    }
  }

  Future<void> _seleccionarHoraInicio() async {
    final parts = _horaInicio.split(':');
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: int.parse(parts[0]),
        minute: int.parse(parts[1]),
      ),
    );
    if (time != null) {
      setState(() {
        _horaInicio =
            '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
      });
    }
  }

  Widget _buildControlStock() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: _stockActualController,
                decoration: const InputDecoration(
                  labelText: 'Cantidad actual',
                  prefixIcon: Icon(Icons.inventory_2),
                  suffixText: 'uds.',
                ),
                keyboardType: TextInputType.number,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TextFormField(
                controller: _stockMinimoController,
                decoration: const InputDecoration(
                  labelText: 'Stock mínimo',
                  prefixIcon: Icon(Icons.warning_amber),
                  suffixText: 'uds.',
                ),
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Alertas de stock bajo'),
          subtitle: const Text('Notificar cuando el stock esté bajo'),
          value: _alertasStockHabilitadas,
          onChanged: (value) =>
              setState(() => _alertasStockHabilitadas = value),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Recordatorio de reabastecer'),
          subtitle: Text(
              'Avisar $_diasAnticipacionReabastecer días antes de agotarse'),
          value: _recordatorioReabastecerHabilitado,
          onChanged: (value) =>
              setState(() => _recordatorioReabastecerHabilitado = value),
        ),
        AnimatedSize(
          duration:
              duracionAnimacion(context, const Duration(milliseconds: 250)),
          curve: Curves.easeOutCubic,
          child: !_recordatorioReabastecerHabilitado
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: EdgeInsets.zero,
                  child: Row(
                    children: [
                      const Text('Días de anticipación: '),
                      Expanded(
                        child: Slider(
                          value: _diasAnticipacionReabastecer.toDouble(),
                          min: 1,
                          max: 14,
                          divisions: 13,
                          label: '$_diasAnticipacionReabastecer días',
                          onChanged: (value) => setState(() =>
                              _diasAnticipacionReabastecer = value.round()),
                        ),
                      ),
                      Text('$_diasAnticipacionReabastecer'),
                    ],
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildCampoNotas() {
    return TextFormField(
      controller: _notasController,
      decoration: const InputDecoration(
        labelText: 'Notas',
        hintText: 'Ej: Tomar con comida, No conducir después de tomar',
        prefixIcon: Icon(Icons.notes),
        alignLabelWithHint: true,
      ),
      maxLines: 3,
    );
  }

  Frecuencia _crearFrecuencia() {
    switch (_frecuenciaTipo) {
      case FrecuenciaTipo.diaria:
        return Frecuencia.diaria(horarios: _horarios);
      case FrecuenciaTipo.diasEspecificos:
        return Frecuencia.diasEspecificos(
          diasSemana: _diasSeleccionados,
          horarios: _horarios,
        );
      case FrecuenciaTipo.intervaloHoras:
        return Frecuencia.intervaloHoras(
          intervaloHoras: _intervaloHoras,
          horaInicio: _horaInicio,
        );
      case FrecuenciaTipo.ciclo:
        return Frecuencia.ciclo(
          diasTomaSi: _diasTomaSi,
          diasTomaNo: _diasTomaNo,
          fechaInicioCiclo: _fechaInicioCiclo,
          horarios: _horarios,
        );
      case FrecuenciaTipo.periodo:
        return Frecuencia.periodo(
          fechaInicioPeriodo: _fechaInicioPeriodo,
          fechaFinPeriodo: _fechaFinPeriodo,
          horarios: _horarios,
        );
    }
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    // Validaciones adicionales
    if (_frecuenciaTipo == FrecuenciaTipo.diasEspecificos &&
        _diasSeleccionados.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Selecciona al menos un día de la semana')),
      );
      return;
    }

    if (_frecuenciaTipo == FrecuenciaTipo.periodo &&
        DateUtils.dateOnly(_fechaFinPeriodo)
            .isBefore(DateUtils.dateOnly(_fechaInicioPeriodo))) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content:
                Text('La fecha de fin no puede ser anterior a la de inicio')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // ignore: deprecated_member_use
      final colorHex = _colorSeleccionado.value.toRadixString(16).substring(2);
      final stockActual = int.tryParse(_stockActualController.text) ?? 0;
      final stockMinimo = int.tryParse(_stockMinimoController.text) ?? 5;

      if (widget.isEditing && _medicamentoExistente != null) {
        // Actualizar
        final medicamento = _medicamentoExistente!.copyWith(
          nombre: _nombreController.text.trim(),
          dosis: _dosisController.text.trim(),
          tipo: _tipoSeleccionado,
          frecuencia: _crearFrecuencia(),
          color: colorHex,
          notas: _notasController.text.trim().isEmpty
              ? null
              : _notasController.text.trim(),
          stockActual: stockActual,
          stockInicial: stockActual,
          stockMinimo: stockMinimo,
          alertasStockHabilitadas: _alertasStockHabilitadas,
          recordatorioReabastecerHabilitado: _recordatorioReabastecerHabilitado,
          diasAnticipacionReabastecer: _diasAnticipacionReabastecer,
          perfilUuid: _perfilElegido(),
        );

        await ref
            .read(medicamentoNotifierProvider.notifier)
            .actualizarMedicamento(medicamento);
      } else {
        // Crear nuevo
        final medicamento = Medicamento.nuevo(
          uuid: _uuid.v4(),
          nombre: _nombreController.text.trim(),
          dosis: _dosisController.text.trim(),
          tipo: _tipoSeleccionado,
          frecuencia: _crearFrecuencia(),
          fechaInicio: DateTime.now(),
          color: colorHex,
          notas: _notasController.text.trim().isEmpty
              ? null
              : _notasController.text.trim(),
          stockActual: stockActual,
          stockInicial: stockActual,
          stockMinimo: stockMinimo,
          alertasStockHabilitadas: _alertasStockHabilitadas,
          recordatorioReabastecerHabilitado: _recordatorioReabastecerHabilitado,
          diasAnticipacionReabastecer: _diasAnticipacionReabastecer,
          perfilUuid: _perfilElegido(),
        );

        await ref
            .read(medicamentoNotifierProvider.notifier)
            .crearMedicamento(medicamento);
      }

      if (mounted) {
        mostrarMensaje(
          ScaffoldMessenger.of(context),
          texto: widget.isEditing
              ? 'Medicamento actualizado'
              : 'Medicamento guardado. Te avisaremos a su hora',
          icono: Icons.check_circle_rounded,
          color: AppColors.tomada,
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: AppColors.omitida,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _confirmarEliminar() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar medicamento'),
        content: const Text(
          '¿Estás seguro de que quieres eliminar este medicamento? '
          'Se cancelarán todas las notificaciones programadas.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirm == true && widget.medicamentoUuid != null) {
      try {
        await ref
            .read(medicamentoNotifierProvider.notifier)
            .eliminarMedicamento(widget.medicamentoUuid!);
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text('No se pudo eliminar: $e'),
            backgroundColor: AppColors.omitida,
          ));
        }
        return;
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Medicamento eliminado'),
          ),
        );
        context.pop();
      }
    }
  }
}
