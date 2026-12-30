import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../theme/app_colors.dart';
import '../widgets/animaciones.dart';
import '../widgets/letra_grande.dart';
import '../widgets/perfiles.dart';

/// Filtros de la lista de medicamentos
enum _FiltroMedicamentos {
  activos('Solo activos'),
  stockBajo('Stock bajo'),
  todos('Todos (incluye eliminados)');

  const _FiltroMedicamentos(this.etiqueta);
  final String etiqueta;
}

/// Pantalla de lista de medicamentos
class MedicationsListScreen extends ConsumerStatefulWidget {
  const MedicationsListScreen({super.key});

  @override
  ConsumerState<MedicationsListScreen> createState() =>
      _MedicationsListScreenState();
}

class _MedicationsListScreenState extends ConsumerState<MedicationsListScreen> {
  final _busquedaController = TextEditingController();
  bool _buscando = false;
  String _busqueda = '';
  _FiltroMedicamentos _filtro = _FiltroMedicamentos.activos;

  @override
  void dispose() {
    _busquedaController.dispose();
    super.dispose();
  }

  List<Medicamento> _filtrar(List<Medicamento> meds, Perfil? perfil) {
    final texto = _busqueda.trim().toLowerCase();
    final filtrados = meds.where((m) {
      if (perfil != null && m.perfilUuid != perfil.uuid) return false;
      final pasaFiltro = switch (_filtro) {
        _FiltroMedicamentos.activos => m.activo,
        _FiltroMedicamentos.stockBajo =>
          m.activo && (m.stockBajo || m.stockAgotado),
        _FiltroMedicamentos.todos => true,
      };
      if (!pasaFiltro) return false;
      if (texto.isEmpty) return true;
      return m.nombre.toLowerCase().contains(texto) ||
          m.dosis.toLowerCase().contains(texto);
    }).toList();
    // Activos primero y luego por nombre
    filtrados.sort((a, b) {
      if (a.activo != b.activo) return a.activo ? -1 : 1;
      return a.nombre.toLowerCase().compareTo(b.nombre.toLowerCase());
    });
    return filtrados;
  }

  void _cerrarBusqueda() {
    setState(() {
      _buscando = false;
      _busqueda = '';
      _busquedaController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final medicamentos = ref.watch(todosMedicamentosProvider);
    final perfil = ref.watch(perfilActivoObjetoProvider);
    final mostrarPerfil = perfil == null && ref.watch(variasPersonasProvider);
    final perfilesPorUuid = {
      for (final p
          in ref.watch(perfilesProvider).valueOrNull ?? const <Perfil>[])
        p.uuid: p,
    };

    return Scaffold(
      appBar: AppBar(
        title: _buscando
            ? TextField(
                controller: _busquedaController,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Buscar medicamento',
                  border: InputBorder.none,
                  filled: false,
                ),
                onChanged: (value) => setState(() => _busqueda = value),
              )
            : TextoAjustado(perfil == null || perfil.esPrincipal
                ? 'Medicamentos'
                : 'De ${perfil.nombre}'),
        actions: [
          if (!_buscando) const BotonPerfil(),
          IconButton(
            icon: Icon(_buscando ? Icons.close : Icons.search),
            tooltip: _buscando ? 'Cerrar búsqueda' : 'Buscar',
            onPressed: () {
              if (_buscando) {
                _cerrarBusqueda();
              } else {
                setState(() => _buscando = true);
              }
            },
          ),
          PopupMenuButton<_FiltroMedicamentos>(
            icon: const Icon(Icons.filter_list),
            tooltip: 'Filtrar',
            initialValue: _filtro,
            onSelected: (value) => setState(() => _filtro = value),
            itemBuilder: (context) => [
              for (final filtro in _FiltroMedicamentos.values)
                CheckedPopupMenuItem(
                  value: filtro,
                  checked: filtro == _filtro,
                  child: Text(filtro.etiqueta),
                ),
            ],
          ),
        ],
      ),
      body: medicamentos.when(
        data: (todos) {
          if (!todos.any((m) => m.activo) &&
              _filtro != _FiltroMedicamentos.todos) {
            return _buildEmptyState(context);
          }
          final meds = _filtrar(todos, perfil);
          if (meds.isEmpty) {
            return const EstadoVacio(
              icono: Icons.search_off_rounded,
              titulo: 'Ningún medicamento coincide',
              mensaje: 'Prueba con otro nombre o cambia el filtro.',
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            itemCount: meds.length,
            itemBuilder: (context, index) {
              return _MedicationCard(
                medicamento: meds[index],
                index: index,
                perfil: mostrarPerfil
                    ? perfilesPorUuid[meds[index].perfilUuid]
                    : null,
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Text('Error: $error'),
        ),
      ),
      floatingActionButton: Rebote(
        child: FloatingActionButton.extended(
          onPressed: () => context.push('/medication/new'),
          icon: const Icon(Icons.add_rounded),
          label: const Text('Agregar'),
        ),
      )
          .animate()
          .scale(delay: 300.ms, duration: 400.ms, curve: Curves.easeOutBack),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return EstadoVacio(
      icono: Icons.medication_rounded,
      titulo: 'No tienes medicamentos',
      mensaje: 'Agrega tu primer medicamento para empezar',
      accion: FilledButton.icon(
        onPressed: () => context.push('/medication/new'),
        icon: const Icon(Icons.add),
        label: const Text('Agregar medicamento'),
      ),
    );
  }
}

class _MedicationCard extends ConsumerWidget {
  final Medicamento medicamento;
  final int index;
  final Perfil? perfil;

  const _MedicationCard({
    this.perfil,
    required this.medicamento,
    required this.index,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final color = AppColors.deMedicamento(medicamento.color);
    final grande = letraGrande(context);
    final eliminado = Chip(
      label: const Text('Eliminado'),
      visualDensity: VisualDensity.compact,
      labelStyle: theme.textTheme.labelSmall,
    );

    return TarjetaAnimada(
      margin: const EdgeInsets.only(bottom: 12),
      colorAcento: medicamento.activo ? color : theme.disabledColor,
      onTap: () => context.push('/medication/${medicamento.uuid}'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Icono con color
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        color.withValues(alpha: 0.35),
                        color.withValues(alpha: 0.12),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: EmojiIcono(
                      medicamento.icono ?? medicamento.tipo.icono,
                      tamano: 28,
                    ),
                  ),
                ),
                const SizedBox(width: 16),

                // Información principal
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        medicamento.nombre,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        medicamento.dosis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.textTheme.bodySmall?.color,
                        ),
                      ),
                      if (perfil != null) ...[
                        const SizedBox(height: 4),
                        EtiquetaPerfil(perfil: perfil!),
                      ],
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.schedule,
                            size: 14,
                            color: theme.textTheme.bodySmall?.color,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              medicamento.frecuencia.descripcion,
                              style: theme.textTheme.bodySmall,
                              maxLines: grande ? 4 : 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      if (!medicamento.activo && grande) eliminado,
                    ],
                  ),
                ),

                if (!medicamento.activo && !grande)
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: eliminado,
                  ),

                // Menú de acciones
                PopupMenuButton<String>(
                  onSelected: (value) => _handleMenuAction(context, ref, value),
                  itemBuilder: (context) => !medicamento.activo
                      ? const [
                          PopupMenuItem(
                            value: 'reactivar',
                            child: Row(
                              children: [
                                Icon(Icons.restore),
                                SizedBox(width: 8),
                                Text('Reactivar'),
                              ],
                            ),
                          ),
                        ]
                      : [
                          const PopupMenuItem(
                            value: 'editar',
                            child: Row(
                              children: [
                                Icon(Icons.edit),
                                SizedBox(width: 8),
                                Text('Editar'),
                              ],
                            ),
                          ),
                          const PopupMenuItem(
                            value: 'stock',
                            child: Row(
                              children: [
                                Icon(Icons.inventory_2),
                                SizedBox(width: 8),
                                Text('Ajustar stock'),
                              ],
                            ),
                          ),
                          const PopupMenuItem(
                            value: 'eliminar',
                            child: Row(
                              children: [
                                Icon(Icons.delete, color: Colors.red),
                                SizedBox(width: 8),
                                Text('Eliminar',
                                    style: TextStyle(color: Colors.red)),
                              ],
                            ),
                          ),
                        ],
                ),
              ],
            ),

            // Indicadores de stock
            if (medicamento.stockActual > 0 ||
                medicamento.stockBajo ||
                medicamento.stockAgotado) ...[
              const Divider(height: 24),
              Row(
                children: [
                  // Barra de stock
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          alignment: WrapAlignment.spaceBetween,
                          spacing: 8,
                          children: [
                            Text(
                              'Stock',
                              style: theme.textTheme.bodySmall,
                            ),
                            Text(
                              '${medicamento.stockActual} unidades',
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: _getStockColor(),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        BarraProgresoAnimada(
                          valor: medicamento.porcentajeStock,
                          color: _getStockColor(),
                          alto: 7,
                        ),
                      ],
                    ),
                  ),

                  // Alertas
                  if (medicamento.stockBajo || medicamento.stockAgotado) ...[
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _getStockColor().withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            medicamento.stockAgotado
                                ? Icons.error
                                : Icons.warning,
                            size: 16,
                            color: _getStockColor(),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            medicamento.stockAgotado ? 'Agotado' : 'Bajo',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: _getStockColor(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    )
        .animate(delay: (60 * index.clamp(0, 8)).ms)
        .fadeIn(duration: 350.ms)
        .slideX(begin: 0.12, end: 0, curve: Curves.easeOutCubic);
  }

  Color _getStockColor() {
    if (medicamento.stockAgotado) return AppColors.omitida;
    if (medicamento.stockBajo || medicamento.porcentajeStock < 0.3) {
      return AppColors.pospuesta;
    }
    return AppColors.tomada;
  }

  void _handleMenuAction(BuildContext context, WidgetRef ref, String action) {
    switch (action) {
      case 'editar':
        context.push('/medication/${medicamento.uuid}');
        break;
      case 'stock':
        _showStockDialog(context, ref);
        break;
      case 'eliminar':
        _confirmDelete(context, ref);
        break;
      case 'reactivar':
        _reactivar(context, ref);
        break;
    }
  }

  Future<void> _reactivar(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(medicamentoNotifierProvider.notifier)
          .reactivarMedicamento(medicamento.uuid);
      messenger.showSnackBar(
        SnackBar(content: Text('${medicamento.nombre} reactivado')),
      );
    } catch (e) {
      messenger.showSnackBar(SnackBar(
        content: Text('No se pudo reactivar: $e'),
        backgroundColor: Colors.red,
      ));
    }
  }

  void _showStockDialog(BuildContext context, WidgetRef ref) {
    final controller =
        TextEditingController(text: medicamento.stockActual.toString());

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: const Text('Ajustar stock'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('${medicamento.nombre} - ${medicamento.dosis}'),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Cantidad',
                suffixText: 'unidades',
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    final current = int.tryParse(controller.text) ?? 0;
                    controller.text = (current - 1).clamp(0, 9999).toString();
                  },
                  icon: const Icon(Icons.remove),
                  label: const Text('-1'),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    final current = int.tryParse(controller.text) ?? 0;
                    controller.text = (current + 1).toString();
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('+1'),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () async {
              final newStock =
                  int.tryParse(controller.text) ?? medicamento.stockActual;
              final messenger = ScaffoldMessenger.of(context);
              Navigator.pop(context);
              try {
                await ref
                    .read(medicamentoNotifierProvider.notifier)
                    .actualizarStock(medicamento.uuid, newStock);
                messenger.showSnackBar(
                  const SnackBar(content: Text('Stock actualizado')),
                );
              } catch (e) {
                messenger.showSnackBar(SnackBar(
                  content: Text('No se pudo actualizar el stock: $e'),
                  backgroundColor: Colors.red,
                ));
              }
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: const Text('Eliminar medicamento'),
        content: Text(
          '¿Estás seguro de que quieres eliminar ${medicamento.nombre}?\n\n'
          'Se cancelarán todas las notificaciones programadas.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              Navigator.pop(context);
              try {
                await ref
                    .read(medicamentoNotifierProvider.notifier)
                    .eliminarMedicamento(medicamento.uuid);
                messenger.showSnackBar(
                  const SnackBar(content: Text('Medicamento eliminado')),
                );
              } catch (e) {
                messenger.showSnackBar(SnackBar(
                  content: Text('No se pudo eliminar: $e'),
                  backgroundColor: Colors.red,
                ));
              }
            },
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}
