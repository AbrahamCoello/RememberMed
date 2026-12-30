/// Tipos de medicamentos disponibles
enum TipoMedicamento {
  pastilla,
  capsula,
  jarabe,
  gotas,
  inyeccion,
  inhalador,
  crema,
  otro,
}

/// Frecuencias de toma del medicamento
enum FrecuenciaTipo {
  diaria, // Todos los días a horas específicas

  diasEspecificos, // Días específicos de la semana

  intervaloHoras, // Cada X horas

  ciclo, // X días sí, Y días no

  periodo, // Solo por un periodo (tratamiento de 7 días, por ejemplo)
}

/// Estado de una dosis
enum EstadoDosis {
  pendiente,

  tomada,

  omitida,

  pospuesta,
}

/// Días de la semana
enum DiaSemana {
  lunes,
  martes,
  miercoles,
  jueves,
  viernes,
  sabado,
  domingo,
}

/// Extensión para obtener el índice del día (1-7, lunes = 1)
extension DiaSemanaExtension on DiaSemana {
  int get index {
    switch (this) {
      case DiaSemana.lunes:
        return 1;
      case DiaSemana.martes:
        return 2;
      case DiaSemana.miercoles:
        return 3;
      case DiaSemana.jueves:
        return 4;
      case DiaSemana.viernes:
        return 5;
      case DiaSemana.sabado:
        return 6;
      case DiaSemana.domingo:
        return 7;
    }
  }

  String get nombre {
    switch (this) {
      case DiaSemana.lunes:
        return 'Lunes';
      case DiaSemana.martes:
        return 'Martes';
      case DiaSemana.miercoles:
        return 'Miércoles';
      case DiaSemana.jueves:
        return 'Jueves';
      case DiaSemana.viernes:
        return 'Viernes';
      case DiaSemana.sabado:
        return 'Sábado';
      case DiaSemana.domingo:
        return 'Domingo';
    }
  }

  String get nombreCorto {
    switch (this) {
      case DiaSemana.lunes:
        return 'Lun';
      case DiaSemana.martes:
        return 'Mar';
      case DiaSemana.miercoles:
        return 'Mié';
      case DiaSemana.jueves:
        return 'Jue';
      case DiaSemana.viernes:
        return 'Vie';
      case DiaSemana.sabado:
        return 'Sáb';
      case DiaSemana.domingo:
        return 'Dom';
    }
  }
}

extension TipoMedicamentoExtension on TipoMedicamento {
  String get nombre {
    switch (this) {
      case TipoMedicamento.pastilla:
        return 'Pastilla';
      case TipoMedicamento.capsula:
        return 'Cápsula';
      case TipoMedicamento.jarabe:
        return 'Jarabe';
      case TipoMedicamento.gotas:
        return 'Gotas';
      case TipoMedicamento.inyeccion:
        return 'Inyección';
      case TipoMedicamento.inhalador:
        return 'Inhalador';
      case TipoMedicamento.crema:
        return 'Crema';
      case TipoMedicamento.otro:
        return 'Otro';
    }
  }

  String get icono {
    switch (this) {
      case TipoMedicamento.pastilla:
        return '💊';
      case TipoMedicamento.capsula:
        return '💊';
      case TipoMedicamento.jarabe:
        return '🧪';
      case TipoMedicamento.gotas:
        return '💧';
      case TipoMedicamento.inyeccion:
        return '💉';
      case TipoMedicamento.inhalador:
        return '🫁';
      case TipoMedicamento.crema:
        return '🧴';
      case TipoMedicamento.otro:
        return '📦';
    }
  }
}

extension EstadoDosisExtension on EstadoDosis {
  String get nombre {
    switch (this) {
      case EstadoDosis.pendiente:
        return 'Pendiente';
      case EstadoDosis.tomada:
        return 'Tomada';
      case EstadoDosis.omitida:
        return 'Omitida';
      case EstadoDosis.pospuesta:
        return 'Pospuesta';
    }
  }
}
