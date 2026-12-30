import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:recuerdamed/models/models.dart';
import 'package:recuerdamed/providers/providers.dart';
import 'package:recuerdamed/services/services.dart';
import 'package:recuerdamed/ui/screens/bienvenida_screen.dart';
import 'package:recuerdamed/ui/screens/cuenta_screen.dart';
import 'package:recuerdamed/ui/screens/perfiles_screen.dart';
import 'package:recuerdamed/ui/screens/screens.dart';
import 'package:recuerdamed/ui/theme/app_theme.dart';
import 'package:recuerdamed/ui/widgets/dose_card.dart';
import 'package:recuerdamed/ui/widgets/perfiles.dart';

/// Nube activada y sin sesión, sin tocar Firebase
class _NubeSinCuenta extends NubeController {
  _NubeSinCuenta(super.ref) {
    state = const EstadoNube(disponible: true, consentimiento: true);
  }
}

final _yo = Perfil.nuevo(uuid: 'yo', nombre: 'Yo', esPrincipal: true);
final _mama = Perfil.nuevo(uuid: 'mama', nombre: 'Mamá Josefina', emoji: '👵');

Medicamento _med(String uuid, String nombre, String perfil,
        {bool activo = true, int stock = 3}) =>
    Medicamento.nuevo(
      uuid: uuid,
      nombre: nombre,
      dosis: '50 mg',
      tipo: TipoMedicamento.pastilla,
      frecuencia: Frecuencia.diaria(horarios: ['08:00', '14:00', '20:00']),
      fechaInicio: DateTime(2026, 1, 1),
      stockActual: stock,
      stockInicial: 30,
      activo: activo,
      perfilUuid: perfil,
    );

final _meds = [
  _med('m1', 'Losartán potásico', 'yo'),
  _med('m2', 'Metformina', 'mama', stock: 25),
  _med('m3', 'Omeprazol', 'mama', activo: false),
];

final _dosis = [
  for (final (i, e) in EstadoDosis.values.indexed)
    Dosis.nueva(
      uuid: 'd$i',
      medicamentoUuid: 'm1',
      fechaHoraProgramada: DateTime.now().subtract(Duration(minutes: 90 + i)),
      estado: e,
    ),
];

/// Los estilos del tema sin tipo de letra usan la del sistema; en las pruebas
/// esa es una letra cuadrada enorme, así que se les pone Roboto.
ThemeData _conRoboto(ThemeData t) {
  const roboto = TextStyle(fontFamily: 'Roboto');
  ButtonStyle boton(ButtonStyle? s) {
    final base = s?.textStyle?.resolve({}) ?? t.textTheme.labelLarge!;
    return (s ?? const ButtonStyle())
        .copyWith(textStyle: WidgetStatePropertyAll(base.merge(roboto)));
  }

  return t.copyWith(
    appBarTheme: t.appBarTheme
        .copyWith(titleTextStyle: t.appBarTheme.titleTextStyle?.merge(roboto)),
    filledButtonTheme:
        FilledButtonThemeData(style: boton(t.filledButtonTheme.style)),
    outlinedButtonTheme:
        OutlinedButtonThemeData(style: boton(t.outlinedButtonTheme.style)),
    elevatedButtonTheme:
        ElevatedButtonThemeData(style: boton(t.elevatedButtonTheme.style)),
    floatingActionButtonTheme: t.floatingActionButtonTheme.copyWith(
        extendedTextStyle:
            t.floatingActionButtonTheme.extendedTextStyle?.merge(roboto)),
    tabBarTheme: t.tabBarTheme.copyWith(
        labelStyle: t.tabBarTheme.labelStyle?.merge(roboto),
        unselectedLabelStyle:
            t.tabBarTheme.unselectedLabelStyle?.merge(roboto)),
    chipTheme:
        t.chipTheme.copyWith(labelStyle: t.chipTheme.labelStyle?.merge(roboto)),
  );
}

/// Textos que no se ven enteros: recortados por su recuadro, partidos a mitad
/// de palabra o terminados en puntos suspensivos.
List<String> _textosCortados(WidgetTester tester) {
  final malos = <String>{};
  void visitar(RenderObject o) {
    if (o is RenderParagraph && o.hasSize && o.size.width > 0) {
      final texto = o.text.toPlainText().trim();
      if (texto.isNotEmpty) {
        if (o.textSize.height > o.size.height + 1) {
          malos.add('recortado: $texto');
        }
        if (o.getMinIntrinsicWidth(double.infinity) > o.size.width + 1) {
          malos.add('partido: $texto');
        }
        if (o.didExceedMaxLines) malos.add('con puntos suspensivos: $texto');
      }
    }
    o.visitChildren(visitar);
  }

  visitar(tester.binding.rootElement!.renderObject!);
  return malos.toList();
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es_ES');
    // La letra de las pruebas mide el doble que la real: usar Roboto
    final raiz = Platform.environment['FLUTTER_ROOT'];
    final roboto = FontLoader('Roboto');
    for (final peso in ['regular', 'medium', 'bold', 'black']) {
      final ttf =
          File('$raiz/bin/cache/artifacts/material_fonts/roboto-$peso.ttf');
      roboto.addFont(ttf.readAsBytes().then((b) => ByteData.sublistView(b)));
    }
    await roboto.load();
  });

  Future<void> esperar(WidgetTester tester) async {
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 700));
    }
  }

  Future<void> abrir(
    WidgetTester tester,
    Widget pantalla, {
    required double letra,
    Size tamano = const Size(360, 740),
    bool sinAnimaciones = false,
  }) async {
    if (sinAnimaciones) {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
    }
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = tamano;
    tester.platformDispatcher.textScaleFactorTestValue = letra;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);

    await tester.pumpWidget(ProviderScope(
      overrides: [
        perfilesProvider.overrideWith((ref) => Stream.value([_yo, _mama])),
        medicamentosProvider.overrideWith(
            (ref) => Stream.value(_meds.where((m) => m.activo).toList())),
        todosMedicamentosProvider.overrideWith((ref) => Stream.value(_meds)),
        dosisEnRangoProvider.overrideWith((ref, _) => Stream.value(_dosis)),
        nubeProvider.overrideWith((ref) => _NubeSinCuenta(ref)),
        estadoAvisosProvider.overrideWith((ref) async => const EstadoAvisos(
              dispositivo: InfoDispositivo(
                fabricante: 'xiaomi',
                sinOptimizacionBateria: false,
              ),
              notificaciones: DiagnosticoNotificaciones(
                notificacionesPermitidas: false,
                alarmasExactasPermitidas: false,
                avisosProgramados: 70,
                zonaHoraria: 'America/Panama',
              ),
            )),
      ],
      child:
          MaterialApp(theme: _conRoboto(AppTheme.lightTheme), home: pantalla),
    ));
    await esperar(tester);
  }

  /// Recorre la pantalla de arriba abajo comprobando cada tramo
  Future<void> comprobar(WidgetTester tester) async {
    final malos = <String>{..._textosCortados(tester)};
    final verticales = find.byWidgetPredicate(
        (w) => w is Scrollable && w.axisDirection == AxisDirection.down);
    if (verticales.evaluate().isNotEmpty) {
      final pos = tester.state<ScrollableState>(verticales.first).position;
      while (pos.pixels < pos.maxScrollExtent) {
        pos.jumpTo((pos.pixels + 500).clamp(0, pos.maxScrollExtent));
        await esperar(tester);
        malos.addAll(_textosCortados(tester));
      }
    }
    expect(malos, isEmpty);
    expect(tester.takeException(), isNull);
  }

  for (final letra in [1.0, 1.3, 2.0]) {
    group('Letra x$letra', () {
      final pantallas = <String, Widget Function()>{
        'Configurar avisos': () => const NotificationSetupScreen(),
        'Cuenta y nube': () => const CuentaScreen(),
        'Personas': () => const PerfilesScreen(),
        'Medicamentos': () => const MedicationsListScreen(),
        'Historial': () => const HistoryScreen(),
        'Nuevo medicamento': () => const AddEditMedicationScreen(),
      };
      pantallas.forEach((nombre, pantalla) {
        testWidgets(nombre, (tester) async {
          await abrir(tester, pantalla(), letra: letra);
          await comprobar(tester);
        });
      });

      testWidgets('Bienvenida, las cinco páginas', (tester) async {
        await abrir(tester, const BienvenidaScreen(), letra: letra);
        for (var i = 0; i < 5; i++) {
          if (i > 0) {
            await tester.tap(find.text('Siguiente'), warnIfMissed: false);
            await esperar(tester);
          }
          await comprobar(tester);
        }
      });

      testWidgets('Cuenta: entrar con correo', (tester) async {
        await abrir(tester, const CuentaScreen(),
            letra: letra, tamano: const Size(360, 2400));
        await tester.tap(find.text('Usar correo y contraseña'));
        await esperar(tester);
        await comprobar(tester);
      });

      testWidgets('Historial: calendario', (tester) async {
        await abrir(tester, const HistoryScreen(), letra: letra);
        await tester.tap(find.text('Calendario'));
        await esperar(tester);
        await comprobar(tester);
      });

      testWidgets('Formulario: cada tipo de frecuencia', (tester) async {
        for (final tipo in ['Cada X horas', 'Por ciclos', 'Por periodo']) {
          await abrir(tester, const AddEditMedicationScreen(),
              letra: letra, tamano: const Size(360, 4000));
          await tester.tap(find.text('Todos los días').last);
          await esperar(tester);
          await tester.tap(find.text(tipo).last);
          await esperar(tester);
          await comprobar(tester);
          await tester.pumpWidget(const SizedBox());
        }
      });

      testWidgets('Dosis del día y sus acciones', (tester) async {
        await abrir(
          tester,
          Scaffold(
            body: ListView(children: [
              for (final d in _dosis)
                DoseCard(dosis: d, medicamento: _meds.first, perfil: _yo),
            ]),
          ),
          letra: letra,
        );
        await comprobar(tester);
        await tester.pumpWidget(const SizedBox());
        await abrir(
          tester,
          Scaffold(
              body: DoseCard(dosis: _dosis.first, medicamento: _meds.first)),
          letra: letra,
        );
        await tester.tap(find.byType(DoseCard));
        await esperar(tester);
        expect(find.text('Posponer 10 min'), findsOneWidget);
        await comprobar(tester);
      });

      testWidgets('Hojas para elegir y añadir personas', (tester) async {
        await abrir(
          tester,
          Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => mostrarSelectorPerfil(context),
                child: const Text('Abrir'),
              ),
            ),
          ),
          letra: letra,
        );
        await tester.tap(find.text('Abrir'));
        await esperar(tester);
        expect(find.text('Administrar'), findsOneWidget);
        await comprobar(tester);
        await tester.ensureVisible(find.text('Añadir'));
        await esperar(tester);
        await tester.tap(find.text('Añadir'));
        await esperar(tester);
        expect(find.text('Añadir una persona'), findsOneWidget);
        await comprobar(tester);
      });
    });
  }

  group('Con las animaciones quitadas en el teléfono', () {
    testWidgets('Siguiente avanza en la bienvenida', (tester) async {
      await abrir(tester, const BienvenidaScreen(),
          letra: 1, sinAnimaciones: true);
      final paginas = tester.widget<PageView>(find.byType(PageView));
      expect(paginas.controller!.page, 0);
      for (var i = 1; i < 5; i++) {
        await tester.tap(find.text('Siguiente'));
        await esperar(tester);
        expect(tester.takeException(), isNull);
        expect(paginas.controller!.page, i);
      }
    });

    testWidgets('Se abre el formulario del correo', (tester) async {
      await abrir(tester, const CuentaScreen(),
          letra: 1, tamano: const Size(360, 2400), sinAnimaciones: true);
      await tester.tap(find.text('Usar correo y contraseña'));
      await esperar(tester);
      expect(tester.takeException(), isNull);
      expect(find.text('Contraseña'), findsOneWidget);
    });

    testWidgets('Cambia el tipo de frecuencia', (tester) async {
      await abrir(tester, const AddEditMedicationScreen(),
          letra: 1, tamano: const Size(360, 4000), sinAnimaciones: true);
      await tester.tap(find.text('Todos los días').last);
      await esperar(tester);
      await tester.tap(find.text('Cada X horas').last);
      await esperar(tester);
      expect(tester.takeException(), isNull);
      expect(find.text('Cada X horas'), findsWidgets);
    });
  });
}
