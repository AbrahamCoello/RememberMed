import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../ui/screens/home_screen.dart';
import '../ui/screens/medications_list_screen.dart';
import '../ui/screens/history_screen.dart';
import '../ui/screens/add_edit_medication_screen.dart';
import '../ui/screens/main_screen.dart';
import '../ui/screens/notification_setup_screen.dart';
import '../ui/screens/perfiles_screen.dart';
import '../ui/screens/informe_screen.dart';
import '../ui/screens/bienvenida_screen.dart';
import '../ui/screens/cuenta_screen.dart';

/// Clave global del navigator
final _rootNavigatorKey = GlobalKey<NavigatorState>();

/// Configuración de rutas de la aplicación
class AppRouter {
  static GoRouter? _router;

  static GoRouter get router => _router ??= _crear('/home');

  /// Se llama en main() antes de runApp: la primera vez se abre la bienvenida
  static void configurar({required bool mostrarBienvenida}) {
    _router = _crear(mostrarBienvenida ? '/bienvenida' : '/home');
  }

  static GoRouter _crear(String inicio) => GoRouter(
        navigatorKey: _rootNavigatorKey,
        initialLocation: inicio,
        routes: [
          GoRoute(
            path: '/bienvenida',
            name: 'bienvenida',
            parentNavigatorKey: _rootNavigatorKey,
            pageBuilder: (context, state) =>
                _paginaConTransicion(state, const BienvenidaScreen()),
          ),
          GoRoute(
            path: '/perfiles',
            name: 'perfiles',
            parentNavigatorKey: _rootNavigatorKey,
            pageBuilder: (context, state) =>
                _paginaConTransicion(state, const PerfilesScreen()),
          ),
          GoRoute(
            path: '/cuenta',
            name: 'cuenta',
            parentNavigatorKey: _rootNavigatorKey,
            pageBuilder: (context, state) =>
                _paginaConTransicion(state, const CuentaScreen()),
          ),
          GoRoute(
            path: '/informe',
            name: 'informe',
            parentNavigatorKey: _rootNavigatorKey,
            pageBuilder: (context, state) =>
                _paginaConTransicion(state, const InformeScreen()),
          ),
          // Shell route con navegación inferior; las pestañas conservan su estado
          // y cambian con un fundido
          StatefulShellRoute(
            builder: (context, state, navigationShell) {
              return MainScreen(navigationShell: navigationShell);
            },
            navigatorContainerBuilder: (context, navigationShell, children) =>
                _PestanasAnimadas(
              indiceActual: navigationShell.currentIndex,
              children: children,
            ),
            branches: [
              // Tab Hoy
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: '/home',
                    name: 'home',
                    builder: (context, state) => const HomeScreen(),
                  ),
                ],
              ),

              // Tab Medicamentos
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: '/medications',
                    name: 'medications',
                    builder: (context, state) => const MedicationsListScreen(),
                  ),
                ],
              ),

              // Tab Historial
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: '/history',
                    name: 'history',
                    builder: (context, state) => const HistoryScreen(),
                  ),
                ],
              ),
            ],
          ),

          // Rutas fuera del shell (pantallas completas)
          GoRoute(
            path: '/configurar-avisos',
            name: 'configurarAvisos',
            parentNavigatorKey: _rootNavigatorKey,
            pageBuilder: (context, state) =>
                _paginaConTransicion(state, const NotificationSetupScreen()),
          ),
          GoRoute(
            path: '/medication/new',
            name: 'newMedication',
            parentNavigatorKey: _rootNavigatorKey,
            pageBuilder: (context, state) =>
                _paginaConTransicion(state, const AddEditMedicationScreen()),
          ),
          GoRoute(
            path: '/medication/:uuid',
            name: 'editMedication',
            parentNavigatorKey: _rootNavigatorKey,
            pageBuilder: (context, state) => _paginaConTransicion(
              state,
              AddEditMedicationScreen(
                  medicamentoUuid: state.pathParameters['uuid']),
            ),
          ),
        ],
        errorBuilder: (context, state) => Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text('Página no encontrada: ${state.matchedLocation}'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => context.go('/home'),
                  child: const Text('Ir al inicio'),
                ),
              ],
            ),
          ),
        ),
      );
}

/// Pantalla completa que entra subiendo un poco y apareciendo
CustomTransitionPage<void> _paginaConTransicion(
    GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 320),
    reverseTransitionDuration: const Duration(milliseconds: 240),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curva = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: curva,
        child: SlideTransition(
          position: Tween(begin: const Offset(0, 0.06), end: Offset.zero)
              .animate(curva),
          child: child,
        ),
      );
    },
  );
}

/// Contenedor de las pestañas: mantiene vivas las tres y muestra la elegida
/// con un fundido y un pequeño desplazamiento
class _PestanasAnimadas extends StatelessWidget {
  const _PestanasAnimadas({required this.indiceActual, required this.children});

  final int indiceActual;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final sinAnimaciones = MediaQuery.maybeDisableAnimationsOf(context) == true;
    final duracion =
        sinAnimaciones ? Duration.zero : const Duration(milliseconds: 260);
    return Stack(
      fit: StackFit.expand,
      children: [
        for (var i = 0; i < children.length; i++)
          IgnorePointer(
            ignoring: i != indiceActual,
            child: AnimatedOpacity(
              opacity: i == indiceActual ? 1 : 0,
              duration: duracion,
              curve: Curves.easeOut,
              child: AnimatedSlide(
                offset:
                    i == indiceActual ? Offset.zero : const Offset(0, 0.015),
                duration: duracion,
                curve: Curves.easeOutCubic,
                child:
                    TickerMode(enabled: i == indiceActual, child: children[i]),
              ),
            ),
          ),
      ],
    );
  }
}
