import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

/// Pantalla principal con navegación inferior
class MainScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainScreen({
    super.key,
    required this.navigationShell,
  });

  /// Icono de la pestaña elegida: aparece con un pequeño rebote
  static Widget _iconoElegido(IconData icono) => Icon(icono)
      .animate()
      .scaleXY(begin: 0.6, end: 1, duration: 450.ms, curve: Curves.elasticOut);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          if (index != navigationShell.currentIndex) {
            HapticFeedback.selectionClick();
          }
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.today_outlined),
            selectedIcon: _iconoElegido(Icons.today_rounded),
            label: 'Hoy',
          ),
          NavigationDestination(
            icon: const Icon(Icons.medication_outlined),
            selectedIcon: _iconoElegido(Icons.medication_rounded),
            label: 'Medicamentos',
          ),
          NavigationDestination(
            icon: const Icon(Icons.insights_outlined),
            selectedIcon: _iconoElegido(Icons.insights_rounded),
            label: 'Historial',
          ),
        ],
      ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.5, end: 0),
    );
  }
}
