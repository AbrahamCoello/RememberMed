package com.recuerdamed.app

import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.PowerManager
import android.provider.Settings
import android.util.Log
import com.dexterous.flutterlocalnotifications.ReprogramadorAlarmas
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Además de mostrar Flutter, expone un canal con lo que la app necesita del
 * sistema para que los avisos lleguen: estado de la optimización de batería,
 * accesos a los ajustes del fabricante y reprogramación de alarmas.
 */
class MainActivity : FlutterActivity() {

    companion object {
        private const val CANAL = "com.recuerdamed.app/dispositivo"
        private const val TAG = "RecuerdaMed"

        /** Pantallas de "inicio automático" de los fabricantes más restrictivos */
        private val INICIO_AUTOMATICO = listOf(
            ComponentName("com.miui.securitycenter", "com.miui.permcenter.autostart.AutoStartManagementActivity"),
            ComponentName("com.huawei.systemmanager", "com.huawei.systemmanager.startupmgr.ui.StartupNormalAppListActivity"),
            ComponentName("com.huawei.systemmanager", "com.huawei.systemmanager.optimize.process.ProtectActivity"),
            ComponentName("com.coloros.safecenter", "com.coloros.safecenter.permission.startup.StartupAppListActivity"),
            ComponentName("com.oppo.safe", "com.oppo.safe.permission.startup.StartupAppListActivity"),
            ComponentName("com.vivo.permissionmanager", "com.vivo.permissionmanager.activity.BgStartUpManagerActivity"),
            ComponentName("com.asus.mobilemanager", "com.asus.mobilemanager.autostart.AutoStartActivity"),
        )
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CANAL).setMethodCallHandler { call, result ->
            when (call.method) {
                "info" -> result.success(
                    mapOf(
                        "fabricante" to Build.MANUFACTURER,
                        "marca" to Build.BRAND,
                        "sdk" to Build.VERSION.SDK_INT,
                        "sinOptimizacionBateria" to sinOptimizacionBateria(),
                    )
                )
                "pedirSinOptimizacionBateria" -> result.success(pedirSinOptimizacionBateria())
                "abrirInicioAutomatico" -> result.success(abrirInicioAutomatico())
                "abrirAjustesApp" -> result.success(abrirAjustesApp())
                "abrirAjustesNotificaciones" -> result.success(abrirAjustesNotificaciones())
                "reprogramarAlarmas" -> {
                    try {
                        ReprogramadorAlarmas.reprogramar(applicationContext)
                        result.success(true)
                    } catch (e: Exception) {
                        Log.e(TAG, "No se pudieron reprogramar las alarmas", e)
                        result.success(false)
                    }
                }
                "actualizarWidget" -> {
                    WidgetProximaDosis.actualizarTodos(applicationContext)
                    result.success(true)
                }
                "puedeAnadirWidget" -> result.success(puedeAnadirWidget())
                "anadirWidget" -> result.success(anadirWidget())
                "compartirTexto" -> result.success(compartirTexto(call.arguments as? String ?: ""))
                else -> result.notImplemented()
            }
        }
    }

    /** El lanzador deja colocar el widget desde la app (Android 8+) */
    private fun puedeAnadirWidget(): Boolean =
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
            AppWidgetManager.getInstance(this).isRequestPinAppWidgetSupported

    private fun anadirWidget(): Boolean {
        if (!puedeAnadirWidget()) return false
        return try {
            AppWidgetManager.getInstance(this).requestPinAppWidget(
                ComponentName(this, WidgetProximaDosis::class.java), null, null
            )
        } catch (e: Exception) {
            Log.e(TAG, "No se pudo pedir el widget", e)
            false
        }
    }

    private fun compartirTexto(texto: String): Boolean {
        val enviar = Intent(Intent.ACTION_SEND)
            .setType("text/plain")
            .putExtra(Intent.EXTRA_TEXT, texto)
        return abrir(Intent.createChooser(enviar, "Compartir con"))
    }

    private fun sinOptimizacionBateria(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) return true
        val power = getSystemService(POWER_SERVICE) as PowerManager
        return power.isIgnoringBatteryOptimizations(packageName)
    }

    private fun pedirSinOptimizacionBateria(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) return true
        val directo = Intent(
            Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS,
            Uri.parse("package:$packageName")
        )
        return abrir(directo) || abrir(Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS)) || abrirAjustesApp()
    }

    private fun abrirInicioAutomatico(): Boolean {
        for (componente in INICIO_AUTOMATICO) {
            if (abrir(Intent().setComponent(componente))) return true
        }
        return abrirAjustesApp()
    }

    private fun abrirAjustesApp(): Boolean = abrir(
        Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:$packageName"))
    )

    private fun abrirAjustesNotificaciones(): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val intent = Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
                .putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
            if (abrir(intent)) return true
        }
        return abrirAjustesApp()
    }

    private fun abrir(intent: Intent): Boolean = try {
        startActivity(intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
        true
    } catch (e: Exception) {
        false
    }
}
