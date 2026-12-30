// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'frecuencia.dart';

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const FrecuenciaSchema = Schema(
  name: r'Frecuencia',
  id: -1759668115751336942,
  properties: {
    r'descripcion': PropertySchema(
      id: 0,
      name: r'descripcion',
      type: IsarType.string,
    ),
    r'diasSemana': PropertySchema(
      id: 1,
      name: r'diasSemana',
      type: IsarType.stringList,
      enumMap: _FrecuenciadiasSemanaEnumValueMap,
    ),
    r'diasTomaNo': PropertySchema(
      id: 2,
      name: r'diasTomaNo',
      type: IsarType.long,
    ),
    r'diasTomaSi': PropertySchema(
      id: 3,
      name: r'diasTomaSi',
      type: IsarType.long,
    ),
    r'fechaFinPeriodo': PropertySchema(
      id: 4,
      name: r'fechaFinPeriodo',
      type: IsarType.dateTime,
    ),
    r'fechaInicioCiclo': PropertySchema(
      id: 5,
      name: r'fechaInicioCiclo',
      type: IsarType.dateTime,
    ),
    r'fechaInicioPeriodo': PropertySchema(
      id: 6,
      name: r'fechaInicioPeriodo',
      type: IsarType.dateTime,
    ),
    r'horaInicio': PropertySchema(
      id: 7,
      name: r'horaInicio',
      type: IsarType.string,
    ),
    r'horarios': PropertySchema(
      id: 8,
      name: r'horarios',
      type: IsarType.stringList,
    ),
    r'intervaloHoras': PropertySchema(
      id: 9,
      name: r'intervaloHoras',
      type: IsarType.long,
    ),
    r'tipo': PropertySchema(
      id: 10,
      name: r'tipo',
      type: IsarType.string,
      enumMap: _FrecuenciatipoEnumValueMap,
    )
  },
  estimateSize: _frecuenciaEstimateSize,
  serialize: _frecuenciaSerialize,
  deserialize: _frecuenciaDeserialize,
  deserializeProp: _frecuenciaDeserializeProp,
);

int _frecuenciaEstimateSize(
  Frecuencia object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.descripcion.length * 3;
  bytesCount += 3 + object.diasSemana.length * 3;
  {
    for (var i = 0; i < object.diasSemana.length; i++) {
      final value = object.diasSemana[i];
      bytesCount += value.name.length * 3;
    }
  }
  {
    final value = object.horaInicio;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.horarios.length * 3;
  {
    for (var i = 0; i < object.horarios.length; i++) {
      final value = object.horarios[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.tipo.name.length * 3;
  return bytesCount;
}

void _frecuenciaSerialize(
  Frecuencia object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.descripcion);
  writer.writeStringList(
      offsets[1], object.diasSemana.map((e) => e.name).toList());
  writer.writeLong(offsets[2], object.diasTomaNo);
  writer.writeLong(offsets[3], object.diasTomaSi);
  writer.writeDateTime(offsets[4], object.fechaFinPeriodo);
  writer.writeDateTime(offsets[5], object.fechaInicioCiclo);
  writer.writeDateTime(offsets[6], object.fechaInicioPeriodo);
  writer.writeString(offsets[7], object.horaInicio);
  writer.writeStringList(offsets[8], object.horarios);
  writer.writeLong(offsets[9], object.intervaloHoras);
  writer.writeString(offsets[10], object.tipo.name);
}

Frecuencia _frecuenciaDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Frecuencia();
  object.diasSemana = reader
          .readStringList(offsets[1])
          ?.map((e) => _FrecuenciadiasSemanaValueEnumMap[e] ?? DiaSemana.lunes)
          .toList() ??
      [];
  object.diasTomaNo = reader.readLongOrNull(offsets[2]);
  object.diasTomaSi = reader.readLongOrNull(offsets[3]);
  object.fechaFinPeriodo = reader.readDateTimeOrNull(offsets[4]);
  object.fechaInicioCiclo = reader.readDateTimeOrNull(offsets[5]);
  object.fechaInicioPeriodo = reader.readDateTimeOrNull(offsets[6]);
  object.horaInicio = reader.readStringOrNull(offsets[7]);
  object.horarios = reader.readStringList(offsets[8]) ?? [];
  object.intervaloHoras = reader.readLongOrNull(offsets[9]);
  object.tipo =
      _FrecuenciatipoValueEnumMap[reader.readStringOrNull(offsets[10])] ??
          FrecuenciaTipo.diaria;
  return object;
}

P _frecuenciaDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader
              .readStringList(offset)
              ?.map((e) =>
                  _FrecuenciadiasSemanaValueEnumMap[e] ?? DiaSemana.lunes)
              .toList() ??
          []) as P;
    case 2:
      return (reader.readLongOrNull(offset)) as P;
    case 3:
      return (reader.readLongOrNull(offset)) as P;
    case 4:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 5:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 6:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 7:
      return (reader.readStringOrNull(offset)) as P;
    case 8:
      return (reader.readStringList(offset) ?? []) as P;
    case 9:
      return (reader.readLongOrNull(offset)) as P;
    case 10:
      return (_FrecuenciatipoValueEnumMap[reader.readStringOrNull(offset)] ??
          FrecuenciaTipo.diaria) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _FrecuenciadiasSemanaEnumValueMap = {
  r'lunes': r'lunes',
  r'martes': r'martes',
  r'miercoles': r'miercoles',
  r'jueves': r'jueves',
  r'viernes': r'viernes',
  r'sabado': r'sabado',
  r'domingo': r'domingo',
};
const _FrecuenciadiasSemanaValueEnumMap = {
  r'lunes': DiaSemana.lunes,
  r'martes': DiaSemana.martes,
  r'miercoles': DiaSemana.miercoles,
  r'jueves': DiaSemana.jueves,
  r'viernes': DiaSemana.viernes,
  r'sabado': DiaSemana.sabado,
  r'domingo': DiaSemana.domingo,
};
const _FrecuenciatipoEnumValueMap = {
  r'diaria': r'diaria',
  r'diasEspecificos': r'diasEspecificos',
  r'intervaloHoras': r'intervaloHoras',
  r'ciclo': r'ciclo',
  r'periodo': r'periodo',
};
const _FrecuenciatipoValueEnumMap = {
  r'diaria': FrecuenciaTipo.diaria,
  r'diasEspecificos': FrecuenciaTipo.diasEspecificos,
  r'intervaloHoras': FrecuenciaTipo.intervaloHoras,
  r'ciclo': FrecuenciaTipo.ciclo,
  r'periodo': FrecuenciaTipo.periodo,
};

extension FrecuenciaQueryFilter
    on QueryBuilder<Frecuencia, Frecuencia, QFilterCondition> {
  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      descripcionEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'descripcion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      descripcionGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'descripcion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      descripcionLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'descripcion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      descripcionBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'descripcion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      descripcionStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'descripcion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      descripcionEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'descripcion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      descripcionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'descripcion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      descripcionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'descripcion',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      descripcionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'descripcion',
        value: '',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      descripcionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'descripcion',
        value: '',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasSemanaElementEqualTo(
    DiaSemana value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'diasSemana',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasSemanaElementGreaterThan(
    DiaSemana value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'diasSemana',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasSemanaElementLessThan(
    DiaSemana value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'diasSemana',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasSemanaElementBetween(
    DiaSemana lower,
    DiaSemana upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'diasSemana',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasSemanaElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'diasSemana',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasSemanaElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'diasSemana',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasSemanaElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'diasSemana',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasSemanaElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'diasSemana',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasSemanaElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'diasSemana',
        value: '',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasSemanaElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'diasSemana',
        value: '',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasSemanaLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'diasSemana',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasSemanaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'diasSemana',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasSemanaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'diasSemana',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasSemanaLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'diasSemana',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasSemanaLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'diasSemana',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasSemanaLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'diasSemana',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasTomaNoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'diasTomaNo',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasTomaNoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'diasTomaNo',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition> diasTomaNoEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'diasTomaNo',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasTomaNoGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'diasTomaNo',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasTomaNoLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'diasTomaNo',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition> diasTomaNoBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'diasTomaNo',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasTomaSiIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'diasTomaSi',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasTomaSiIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'diasTomaSi',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition> diasTomaSiEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'diasTomaSi',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasTomaSiGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'diasTomaSi',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      diasTomaSiLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'diasTomaSi',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition> diasTomaSiBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'diasTomaSi',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaFinPeriodoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'fechaFinPeriodo',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaFinPeriodoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'fechaFinPeriodo',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaFinPeriodoEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechaFinPeriodo',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaFinPeriodoGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fechaFinPeriodo',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaFinPeriodoLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fechaFinPeriodo',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaFinPeriodoBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fechaFinPeriodo',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaInicioCicloIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'fechaInicioCiclo',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaInicioCicloIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'fechaInicioCiclo',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaInicioCicloEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechaInicioCiclo',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaInicioCicloGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fechaInicioCiclo',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaInicioCicloLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fechaInicioCiclo',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaInicioCicloBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fechaInicioCiclo',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaInicioPeriodoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'fechaInicioPeriodo',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaInicioPeriodoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'fechaInicioPeriodo',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaInicioPeriodoEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechaInicioPeriodo',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaInicioPeriodoGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fechaInicioPeriodo',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaInicioPeriodoLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fechaInicioPeriodo',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      fechaInicioPeriodoBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fechaInicioPeriodo',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horaInicioIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'horaInicio',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horaInicioIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'horaInicio',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition> horaInicioEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'horaInicio',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horaInicioGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'horaInicio',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horaInicioLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'horaInicio',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition> horaInicioBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'horaInicio',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horaInicioStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'horaInicio',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horaInicioEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'horaInicio',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horaInicioContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'horaInicio',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition> horaInicioMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'horaInicio',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horaInicioIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'horaInicio',
        value: '',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horaInicioIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'horaInicio',
        value: '',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horariosElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'horarios',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horariosElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'horarios',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horariosElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'horarios',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horariosElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'horarios',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horariosElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'horarios',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horariosElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'horarios',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horariosElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'horarios',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horariosElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'horarios',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horariosElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'horarios',
        value: '',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horariosElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'horarios',
        value: '',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horariosLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'horarios',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horariosIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'horarios',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horariosIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'horarios',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horariosLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'horarios',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horariosLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'horarios',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      horariosLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'horarios',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      intervaloHorasIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'intervaloHoras',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      intervaloHorasIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'intervaloHoras',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      intervaloHorasEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'intervaloHoras',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      intervaloHorasGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'intervaloHoras',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      intervaloHorasLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'intervaloHoras',
        value: value,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition>
      intervaloHorasBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'intervaloHoras',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition> tipoEqualTo(
    FrecuenciaTipo value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tipo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition> tipoGreaterThan(
    FrecuenciaTipo value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'tipo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition> tipoLessThan(
    FrecuenciaTipo value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'tipo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition> tipoBetween(
    FrecuenciaTipo lower,
    FrecuenciaTipo upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'tipo',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition> tipoStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'tipo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition> tipoEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'tipo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition> tipoContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'tipo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition> tipoMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'tipo',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition> tipoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tipo',
        value: '',
      ));
    });
  }

  QueryBuilder<Frecuencia, Frecuencia, QAfterFilterCondition> tipoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'tipo',
        value: '',
      ));
    });
  }
}

extension FrecuenciaQueryObject
    on QueryBuilder<Frecuencia, Frecuencia, QFilterCondition> {}
