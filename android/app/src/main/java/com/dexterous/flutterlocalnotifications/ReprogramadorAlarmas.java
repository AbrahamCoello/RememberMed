package com.dexterous.flutterlocalnotifications;

import android.content.Context;

/**
 * Vuelve a armar en AlarmManager todos los avisos que flutter_local_notifications
 * tiene guardados.
 *
 * Algunos fabricantes (Xiaomi, por ejemplo) detienen la app a la fuerza al
 * limpiar las apps recientes, y eso borra sus alarmas aunque el plugin siga
 * teniéndolas guardadas como pendientes. El plugin solo las reprograma al
 * reiniciar el teléfono; este acceso permite hacerlo también al abrir la app.
 *
 * Está en el paquete del plugin porque el método que reprograma no es público.
 */
public final class ReprogramadorAlarmas {
  private ReprogramadorAlarmas() {}

  public static void reprogramar(Context context) {
    FlutterLocalNotificationsPlugin.rescheduleNotifications(context);
  }
}
