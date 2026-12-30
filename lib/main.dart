import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'database/database.dart';
import 'models/models.dart';
import 'providers/providers.dart';
import 'router/app_router.dart';
import 'ui/theme/app_theme.dart';
import 'ui/widgets/margen_sistema.dart';
import 'services/services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializar localización en español
  await initializeDateFormatting('es_ES', null);

  // Configurar orientación vertical
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Zona horaria, plugin y canales de notificación (rápido, sin diálogos)
  try {
    await NotificationService().initialize();
  } catch (e) {
    debugPrint('Error inicializando notificaciones: $e');
  }

  // Cuenta y nube (si la app tiene Firebase configurado)
  await FirebaseService.iniciar();

  // Perfil principal y ajustes antes de mostrar nada: deciden la primera pantalla
  var ajustes = Ajustes();
  try {
    final isar = await AppDatabase().isar;
    final perfiles = PerfilService(isar);
    await perfiles.asegurarPrincipal();
    ajustes = await perfiles.leerAjustes();
    // Quien ya usaba la app antes de existir la guía no la necesita
    if (!ajustes.bienvenidaCompletada && await isar.medicamentos.count() > 0) {
      ajustes.bienvenidaCompletada = true;
      await perfiles.guardarAjustes(ajustes);
    }
  } catch (e) {
    debugPrint('Error preparando perfiles y ajustes: $e');
  }
  AppRouter.configurar(mostrarBienvenida: !ajustes.bienvenidaCompletada);

  runApp(
    ProviderScope(
      overrides: [ajustesInicialesProvider.overrideWithValue(ajustes)],
      child: const RecuerdaMedApp(),
    ),
  );
}

class RecuerdaMedApp extends ConsumerStatefulWidget {
  const RecuerdaMedApp({super.key});

  @override
  ConsumerState<RecuerdaMedApp> createState() => _RecuerdaMedAppState();
}

class _RecuerdaMedAppState extends ConsumerState<RecuerdaMedApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _alIniciar());
    // Empieza a escuchar la sesión y, si hay cuenta, a sincronizar
    ref.read(nubeProvider);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _alIniciar() async {
    // La primera vez, la guía de bienvenida pide los permisos explicando por qué
    final enBienvenida =
        !ref.read(ajustesInicialesProvider).bienvenidaCompletada;
    if (enBienvenida) {
      await _actualizarDosis();
      return;
    }
    await NotificationService().solicitarPermisos();
    await _actualizarDosis();
    ref.invalidate(estadoAvisosProvider);

    // En teléfonos que bloquean las apps en segundo plano (Xiaomi y otros),
    // llevar al usuario a la guía mientras falte quitar la restricción de batería
    final info = await DeviceService().info();
    if (info.fabricanteRestrictivo && !info.sinOptimizacionBateria) {
      AppRouter.router.push('/configurar-avisos');
    }
  }

  /// Crea las dosis de los próximos días, deja los avisos programados y vuelve
  /// a armar sus alarmas por si el sistema las borró al cerrar la app a la fuerza
  Future<void> _actualizarDosis() async {
    try {
      final service = await ref.read(doseServiceProvider.future);
      await service.actualizarTodo();
      await DeviceService().reprogramarAlarmas();
    } catch (e) {
      debugPrint('Error actualizando dosis y avisos: $e');
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    // Al volver a la app puede haber cambiado el día o haberse resuelto dosis
    // desde las notificaciones: refrescar lo que depende de la fecha actual
    ref.invalidate(dosisHoyProvider);
    ref.invalidate(proximaDosisProvider);
    ref.invalidate(estadisticasHoyProvider);
    ref.invalidate(estadisticasSemanaActualProvider);
    ref.invalidate(estadisticasMesActualProvider);
    ref.invalidate(estadoAvisosProvider);
    _actualizarDosis();
    ref.read(nubeProvider.notifier).sincronizarAhora();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'RecuerdaMed',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: AppRouter.router,
      builder: (context, child) => ColorBarraSistema(child: child!),
      locale: const Locale('es', 'ES'),
      supportedLocales: const [Locale('es', 'ES')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}
