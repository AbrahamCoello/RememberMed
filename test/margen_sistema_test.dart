import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recuerdamed/providers/providers.dart';
import 'package:recuerdamed/services/services.dart';
import 'package:recuerdamed/ui/screens/bienvenida_screen.dart';
import 'package:recuerdamed/ui/screens/notification_setup_screen.dart';
import 'package:recuerdamed/ui/theme/app_theme.dart';
import 'package:recuerdamed/ui/widgets/margen_sistema.dart';

void main() {
  // Android 15+: la app se dibuja debajo de la barra de botones (48 dp)
  const barra = 48.0;
  const pantalla = Size(411, 914);

  testWidgets('La barra de botones no tapa el final de "Configurar avisos"',
      (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = pantalla;
    tester.view.padding = const FakeViewPadding(top: 24, bottom: barra);
    tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: barra);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(ProviderScope(
      overrides: [
        estadoAvisosProvider.overrideWith((ref) async => const EstadoAvisos(
              dispositivo: InfoDispositivo(
                fabricante: 'xiaomi',
                sinOptimizacionBateria: true,
              ),
              notificaciones: DiagnosticoNotificaciones(
                notificacionesPermitidas: true,
                alarmasExactasPermitidas: true,
                avisosProgramados: 3,
                zonaHoraria: 'America/Panama',
              ),
            )),
      ],
      child: const MaterialApp(home: NotificationSetupScreen()),
    ));
    await tester.pumpAndSettle();

    // Deslizar hasta el final
    final lista = tester.state<ScrollableState>(find.byType(Scrollable).first);
    for (var i = 0; i < 5; i++) {
      lista.position.jumpTo(lista.position.maxScrollExtent);
      await tester.pumpAndSettle();
    }

    final ultima = find.ancestor(
      of: find.text('Prueba rápida'),
      matching: find.byType(Card),
    );
    expect(ultima, findsOneWidget);
    expect(
      tester.getRect(ultima).bottom,
      lessThanOrEqualTo(pantalla.height - barra),
    );
  });

  final pantallas = <String, Widget>{
    'con barra superior': Scaffold(appBar: AppBar(title: const Text('Hoy'))),
    'de bienvenida': const BienvenidaScreen(),
  };
  for (final tema in [AppTheme.lightTheme, AppTheme.darkTheme]) {
    final claro = tema.brightness == Brightness.light;
    for (final MapEntry(key: nombre, value: pagina) in pantallas.entries) {
      testWidgets(
          'Los botones del sistema se ven en modo ${claro ? 'claro' : 'oscuro'}: '
          'pantalla $nombre', (tester) async {
        await tester.pumpWidget(ProviderScope(
          child: MaterialApp(
            theme: tema,
            builder: (context, child) => ColorBarraSistema(child: child!),
            home: pagina,
          ),
        ));
        await tester.pump(const Duration(seconds: 2));

        final estilo = SystemChrome.latestStyle!;
        expect(estilo.systemNavigationBarColor, tema.colorScheme.surface);
        expect(estilo.systemNavigationBarIconBrightness,
            claro ? Brightness.dark : Brightness.light);
        expect(estilo.statusBarIconBrightness,
            claro ? Brightness.dark : Brightness.light);
      });
    }
  }
}
