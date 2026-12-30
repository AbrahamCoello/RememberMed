package com.recuerdamed.app

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Build
import android.util.Log
import android.view.View
import android.widget.RemoteViews
import io.flutter.util.PathUtils
import org.json.JSONObject
import java.io.File
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Locale

/**
 * Widget de pantalla de inicio con la próxima dosis.
 *
 * La app (WidgetService en Dart) guarda en un JSON las próximas dosis
 * pendientes; aquí se elige la que toca según la hora actual. El widget se
 * programa una alarma para redibujarse cuando cambia lo que debe mostrar
 * (llega la hora, pasan 30 min o cambia el día), así sigue al día aunque la
 * app no se abra.
 */
class WidgetProximaDosis : AppWidgetProvider() {

    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) {
        actualizar(context, manager, ids)
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        if (intent.action == ACCION_REFRESCAR) actualizarTodos(context)
    }

    override fun onDisabled(context: Context) {
        alarmas(context).cancel(intentRefresco(context))
    }

    private data class DosisWidget(
        val hora: Long,
        val nombre: String,
        val dosis: String,
        val emoji: String,
        val perfil: String?,
    )

    companion object {
        private const val TAG = "RecuerdaMedWidget"
        private const val ARCHIVO = "widget_proximas_dosis.json"
        private const val ACCION_REFRESCAR = "com.recuerdamed.app.REFRESCAR_WIDGET"

        /** Una dosis sigue en el widget hasta 30 min después de su hora */
        private const val VISIBLE_TRAS_LA_HORA_MS = 30 * 60 * 1000L
        private const val DIA_MS = 24 * 60 * 60 * 1000L

        private val ES = Locale("es")

        fun actualizarTodos(context: Context) {
            val manager = AppWidgetManager.getInstance(context)
            val ids = manager.getAppWidgetIds(ComponentName(context, WidgetProximaDosis::class.java))
            if (ids.isNotEmpty()) actualizar(context, manager, ids)
        }

        fun actualizar(context: Context, manager: AppWidgetManager, ids: IntArray) {
            val ahora = System.currentTimeMillis()
            val dosis = leerDosis(context).filter { it.hora > ahora - VISIBLE_TRAS_LA_HORA_MS }
            val proxima = dosis.firstOrNull()
            val despues = dosis.getOrNull(1)

            for (id in ids) {
                val vistas = RemoteViews(context.packageName, R.layout.widget_proxima_dosis)
                if (proxima == null) {
                    vistas.setTextViewText(R.id.widget_etiqueta, "RECUERDAMED")
                    vistas.setTextViewText(R.id.widget_nombre, "Todo al día ✅")
                    vistas.setTextViewText(R.id.widget_dosis, "No hay dosis pendientes")
                    vistas.setViewVisibility(R.id.widget_fila_hora, View.GONE)
                    vistas.setViewVisibility(R.id.widget_despues, View.GONE)
                } else {
                    val perfil = proxima.perfil
                    val etiqueta = if (perfil.isNullOrBlank()) "PRÓXIMA DOSIS"
                    else "PRÓXIMA DOSIS · ${perfil.uppercase(ES)}"
                    vistas.setTextViewText(R.id.widget_etiqueta, etiqueta)
                    vistas.setTextViewText(R.id.widget_nombre, "${proxima.emoji} ${proxima.nombre}")
                    vistas.setTextViewText(R.id.widget_dosis, proxima.dosis)
                    vistas.setViewVisibility(R.id.widget_fila_hora, View.VISIBLE)
                    vistas.setTextViewText(R.id.widget_hora, hora(proxima.hora))
                    vistas.setTextViewText(R.id.widget_cuando, cuando(proxima.hora, ahora))
                    if (despues == null) {
                        vistas.setViewVisibility(R.id.widget_despues, View.GONE)
                    } else {
                        val dia = if (mismoDia(despues.hora, proxima.hora)) ""
                        else " (${cuando(despues.hora, ahora).lowercase(ES)})"
                        val quien = despues.perfil
                        val deQuien = if (quien.isNullOrBlank()) "" else " · $quien"
                        vistas.setViewVisibility(R.id.widget_despues, View.VISIBLE)
                        vistas.setTextViewText(
                            R.id.widget_despues,
                            "Después: ${despues.nombre}$deQuien · ${hora(despues.hora)}$dia"
                        )
                    }
                }
                vistas.setOnClickPendingIntent(R.id.widget_raiz, intentAbrirApp(context))
                manager.updateAppWidget(id, vistas)
            }
            programarRefresco(context, proxima, ahora)
        }

        private fun leerDosis(context: Context): List<DosisWidget> = try {
            val archivo = File(PathUtils.getDataDirectory(context), ARCHIVO)
            if (!archivo.exists()) {
                emptyList()
            } else {
                val lista = JSONObject(archivo.readText()).getJSONArray("dosis")
                (0 until lista.length()).map { i ->
                    val d = lista.getJSONObject(i)
                    DosisWidget(
                        hora = d.getLong("hora"),
                        nombre = d.optString("nombre"),
                        dosis = d.optString("dosis"),
                        emoji = d.optString("emoji", "💊"),
                        perfil = if (d.isNull("perfil")) null else d.optString("perfil"),
                    )
                }.sortedBy { it.hora }
            }
        } catch (e: Exception) {
            Log.e(TAG, "No se pudieron leer las dosis del widget", e)
            emptyList()
        }

        private fun hora(millis: Long): String = SimpleDateFormat("HH:mm", ES).format(millis)

        private fun mismoDia(a: Long, b: Long): Boolean {
            val ca = Calendar.getInstance().apply { timeInMillis = a }
            val cb = Calendar.getInstance().apply { timeInMillis = b }
            return ca.get(Calendar.YEAR) == cb.get(Calendar.YEAR) &&
                ca.get(Calendar.DAY_OF_YEAR) == cb.get(Calendar.DAY_OF_YEAR)
        }

        private fun cuando(millis: Long, ahora: Long): String {
            if (millis <= ahora) return "¡Es la hora!"
            if (mismoDia(millis, ahora)) return "Hoy"
            if (mismoDia(millis, ahora + DIA_MS)) return "Mañana"
            return SimpleDateFormat("EEEE", ES).format(millis)
                .replaceFirstChar { it.titlecase(ES) }
        }

        private fun inicioDeManana(ahora: Long): Long = Calendar.getInstance().apply {
            timeInMillis = ahora
            add(Calendar.DAY_OF_YEAR, 1)
            set(Calendar.HOUR_OF_DAY, 0)
            set(Calendar.MINUTE, 0)
            set(Calendar.SECOND, 0)
            set(Calendar.MILLISECOND, 0)
        }.timeInMillis

        /** Vuelve a dibujar el widget cuando cambie lo que debe mostrar */
        private fun programarRefresco(context: Context, proxima: DosisWidget?, ahora: Long) {
            val momentos = mutableListOf(inicioDeManana(ahora))
            if (proxima != null) {
                momentos.add(proxima.hora)
                momentos.add(proxima.hora + VISIBLE_TRAS_LA_HORA_MS)
            }
            val siguiente = momentos.filter { it > ahora }.minOrNull() ?: return
            try {
                alarmas(context).set(AlarmManager.RTC, siguiente + 1000, intentRefresco(context))
            } catch (e: Exception) {
                Log.e(TAG, "No se pudo programar el refresco del widget", e)
            }
        }

        private fun alarmas(context: Context) =
            context.getSystemService(Context.ALARM_SERVICE) as AlarmManager

        private fun flagsInmutable(): Int =
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) PendingIntent.FLAG_IMMUTABLE else 0

        private fun intentRefresco(context: Context): PendingIntent = PendingIntent.getBroadcast(
            context,
            0,
            Intent(context, WidgetProximaDosis::class.java).setAction(ACCION_REFRESCAR),
            PendingIntent.FLAG_UPDATE_CURRENT or flagsInmutable(),
        )

        private fun intentAbrirApp(context: Context): PendingIntent = PendingIntent.getActivity(
            context,
            1,
            Intent(context, MainActivity::class.java)
                .setFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP),
            PendingIntent.FLAG_UPDATE_CURRENT or flagsInmutable(),
        )
    }
}
