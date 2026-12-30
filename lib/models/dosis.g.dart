// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dosis.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetDosisCollection on Isar {
  IsarCollection<Dosis> get dosis => this.collection();
}

const DosisSchema = CollectionSchema(
  name: r'Dosis',
  id: 6855900834175924562,
  properties: {
    r'actualizado': PropertySchema(
      id: 0,
      name: r'actualizado',
      type: IsarType.dateTime,
    ),
    r'esHoraDeTomar': PropertySchema(
      id: 1,
      name: r'esHoraDeTomar',
      type: IsarType.bool,
    ),
    r'estaRetrasada': PropertySchema(
      id: 2,
      name: r'estaRetrasada',
      type: IsarType.bool,
    ),
    r'estado': PropertySchema(
      id: 3,
      name: r'estado',
      type: IsarType.string,
      enumMap: _DosisestadoEnumValueMap,
    ),
    r'faltaMenosDe15Min': PropertySchema(
      id: 4,
      name: r'faltaMenosDe15Min',
      type: IsarType.bool,
    ),
    r'fechaCreacion': PropertySchema(
      id: 5,
      name: r'fechaCreacion',
      type: IsarType.dateTime,
    ),
    r'fechaHoraOriginal': PropertySchema(
      id: 6,
      name: r'fechaHoraOriginal',
      type: IsarType.dateTime,
    ),
    r'fechaHoraProgramada': PropertySchema(
      id: 7,
      name: r'fechaHoraProgramada',
      type: IsarType.dateTime,
    ),
    r'fechaHoraTomada': PropertySchema(
      id: 8,
      name: r'fechaHoraTomada',
      type: IsarType.dateTime,
    ),
    r'medicamentoUuid': PropertySchema(
      id: 9,
      name: r'medicamentoUuid',
      type: IsarType.string,
    ),
    r'minutosRetraso': PropertySchema(
      id: 10,
      name: r'minutosRetraso',
      type: IsarType.long,
    ),
    r'notas': PropertySchema(
      id: 11,
      name: r'notas',
      type: IsarType.string,
    ),
    r'notificacionAlertaEnviada': PropertySchema(
      id: 12,
      name: r'notificacionAlertaEnviada',
      type: IsarType.bool,
    ),
    r'notificacionId': PropertySchema(
      id: 13,
      name: r'notificacionId',
      type: IsarType.long,
    ),
    r'notificacionRecordatorioId': PropertySchema(
      id: 14,
      name: r'notificacionRecordatorioId',
      type: IsarType.long,
    ),
    r'pendienteSubir': PropertySchema(
      id: 15,
      name: r'pendienteSubir',
      type: IsarType.bool,
    ),
    r'uuid': PropertySchema(
      id: 16,
      name: r'uuid',
      type: IsarType.string,
    ),
    r'vecesPospuesta': PropertySchema(
      id: 17,
      name: r'vecesPospuesta',
      type: IsarType.long,
    )
  },
  estimateSize: _dosisEstimateSize,
  serialize: _dosisSerialize,
  deserialize: _dosisDeserialize,
  deserializeProp: _dosisDeserializeProp,
  idName: r'id',
  indexes: {
    r'uuid': IndexSchema(
      id: 2134397340427724972,
      name: r'uuid',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'uuid',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'medicamentoUuid': IndexSchema(
      id: -242376598518298954,
      name: r'medicamentoUuid',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'medicamentoUuid',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'fechaHoraProgramada': IndexSchema(
      id: -7738799577048443102,
      name: r'fechaHoraProgramada',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'fechaHoraProgramada',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    ),
    r'estado': IndexSchema(
      id: -4800696143246816208,
      name: r'estado',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'estado',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'pendienteSubir': IndexSchema(
      id: 3607854998537031422,
      name: r'pendienteSubir',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'pendienteSubir',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {
    r'medicamento': LinkSchema(
      id: 3898078405710656159,
      name: r'medicamento',
      target: r'Medicamento',
      single: true,
    )
  },
  embeddedSchemas: {},
  getId: _dosisGetId,
  getLinks: _dosisGetLinks,
  attach: _dosisAttach,
  version: '3.3.0-dev.1',
);

int _dosisEstimateSize(
  Dosis object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.estado.name.length * 3;
  bytesCount += 3 + object.medicamentoUuid.length * 3;
  {
    final value = object.notas;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _dosisSerialize(
  Dosis object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.actualizado);
  writer.writeBool(offsets[1], object.esHoraDeTomar);
  writer.writeBool(offsets[2], object.estaRetrasada);
  writer.writeString(offsets[3], object.estado.name);
  writer.writeBool(offsets[4], object.faltaMenosDe15Min);
  writer.writeDateTime(offsets[5], object.fechaCreacion);
  writer.writeDateTime(offsets[6], object.fechaHoraOriginal);
  writer.writeDateTime(offsets[7], object.fechaHoraProgramada);
  writer.writeDateTime(offsets[8], object.fechaHoraTomada);
  writer.writeString(offsets[9], object.medicamentoUuid);
  writer.writeLong(offsets[10], object.minutosRetraso);
  writer.writeString(offsets[11], object.notas);
  writer.writeBool(offsets[12], object.notificacionAlertaEnviada);
  writer.writeLong(offsets[13], object.notificacionId);
  writer.writeLong(offsets[14], object.notificacionRecordatorioId);
  writer.writeBool(offsets[15], object.pendienteSubir);
  writer.writeString(offsets[16], object.uuid);
  writer.writeLong(offsets[17], object.vecesPospuesta);
}

Dosis _dosisDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Dosis();
  object.actualizado = reader.readDateTimeOrNull(offsets[0]);
  object.estado =
      _DosisestadoValueEnumMap[reader.readStringOrNull(offsets[3])] ??
          EstadoDosis.pendiente;
  object.fechaCreacion = reader.readDateTime(offsets[5]);
  object.fechaHoraOriginal = reader.readDateTimeOrNull(offsets[6]);
  object.fechaHoraProgramada = reader.readDateTime(offsets[7]);
  object.fechaHoraTomada = reader.readDateTimeOrNull(offsets[8]);
  object.id = id;
  object.medicamentoUuid = reader.readString(offsets[9]);
  object.notas = reader.readStringOrNull(offsets[11]);
  object.notificacionAlertaEnviada = reader.readBool(offsets[12]);
  object.notificacionId = reader.readLongOrNull(offsets[13]);
  object.notificacionRecordatorioId = reader.readLongOrNull(offsets[14]);
  object.pendienteSubir = reader.readBool(offsets[15]);
  object.uuid = reader.readString(offsets[16]);
  object.vecesPospuesta = reader.readLong(offsets[17]);
  return object;
}

P _dosisDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 1:
      return (reader.readBool(offset)) as P;
    case 2:
      return (reader.readBool(offset)) as P;
    case 3:
      return (_DosisestadoValueEnumMap[reader.readStringOrNull(offset)] ??
          EstadoDosis.pendiente) as P;
    case 4:
      return (reader.readBool(offset)) as P;
    case 5:
      return (reader.readDateTime(offset)) as P;
    case 6:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 7:
      return (reader.readDateTime(offset)) as P;
    case 8:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readLong(offset)) as P;
    case 11:
      return (reader.readStringOrNull(offset)) as P;
    case 12:
      return (reader.readBool(offset)) as P;
    case 13:
      return (reader.readLongOrNull(offset)) as P;
    case 14:
      return (reader.readLongOrNull(offset)) as P;
    case 15:
      return (reader.readBool(offset)) as P;
    case 16:
      return (reader.readString(offset)) as P;
    case 17:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _DosisestadoEnumValueMap = {
  r'pendiente': r'pendiente',
  r'tomada': r'tomada',
  r'omitida': r'omitida',
  r'pospuesta': r'pospuesta',
};
const _DosisestadoValueEnumMap = {
  r'pendiente': EstadoDosis.pendiente,
  r'tomada': EstadoDosis.tomada,
  r'omitida': EstadoDosis.omitida,
  r'pospuesta': EstadoDosis.pospuesta,
};

Id _dosisGetId(Dosis object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _dosisGetLinks(Dosis object) {
  return [object.medicamento];
}

void _dosisAttach(IsarCollection<dynamic> col, Id id, Dosis object) {
  object.id = id;
  object.medicamento
      .attach(col, col.isar.collection<Medicamento>(), r'medicamento', id);
}

extension DosisByIndex on IsarCollection<Dosis> {
  Future<Dosis?> getByUuid(String uuid) {
    return getByIndex(r'uuid', [uuid]);
  }

  Dosis? getByUuidSync(String uuid) {
    return getByIndexSync(r'uuid', [uuid]);
  }

  Future<bool> deleteByUuid(String uuid) {
    return deleteByIndex(r'uuid', [uuid]);
  }

  bool deleteByUuidSync(String uuid) {
    return deleteByIndexSync(r'uuid', [uuid]);
  }

  Future<List<Dosis?>> getAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndex(r'uuid', values);
  }

  List<Dosis?> getAllByUuidSync(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'uuid', values);
  }

  Future<int> deleteAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'uuid', values);
  }

  int deleteAllByUuidSync(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'uuid', values);
  }

  Future<Id> putByUuid(Dosis object) {
    return putByIndex(r'uuid', object);
  }

  Id putByUuidSync(Dosis object, {bool saveLinks = true}) {
    return putByIndexSync(r'uuid', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUuid(List<Dosis> objects) {
    return putAllByIndex(r'uuid', objects);
  }

  List<Id> putAllByUuidSync(List<Dosis> objects, {bool saveLinks = true}) {
    return putAllByIndexSync(r'uuid', objects, saveLinks: saveLinks);
  }
}

extension DosisQueryWhereSort on QueryBuilder<Dosis, Dosis, QWhere> {
  QueryBuilder<Dosis, Dosis, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhere> anyFechaHoraProgramada() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'fechaHoraProgramada'),
      );
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhere> anyPendienteSubir() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'pendienteSubir'),
      );
    });
  }
}

extension DosisQueryWhere on QueryBuilder<Dosis, Dosis, QWhereClause> {
  QueryBuilder<Dosis, Dosis, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhereClause> uuidEqualTo(String uuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'uuid',
        value: [uuid],
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhereClause> uuidNotEqualTo(String uuid) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [],
              upper: [uuid],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [uuid],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [uuid],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [],
              upper: [uuid],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhereClause> medicamentoUuidEqualTo(
      String medicamentoUuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'medicamentoUuid',
        value: [medicamentoUuid],
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhereClause> medicamentoUuidNotEqualTo(
      String medicamentoUuid) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'medicamentoUuid',
              lower: [],
              upper: [medicamentoUuid],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'medicamentoUuid',
              lower: [medicamentoUuid],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'medicamentoUuid',
              lower: [medicamentoUuid],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'medicamentoUuid',
              lower: [],
              upper: [medicamentoUuid],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhereClause> fechaHoraProgramadaEqualTo(
      DateTime fechaHoraProgramada) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'fechaHoraProgramada',
        value: [fechaHoraProgramada],
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhereClause> fechaHoraProgramadaNotEqualTo(
      DateTime fechaHoraProgramada) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'fechaHoraProgramada',
              lower: [],
              upper: [fechaHoraProgramada],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'fechaHoraProgramada',
              lower: [fechaHoraProgramada],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'fechaHoraProgramada',
              lower: [fechaHoraProgramada],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'fechaHoraProgramada',
              lower: [],
              upper: [fechaHoraProgramada],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhereClause> fechaHoraProgramadaGreaterThan(
    DateTime fechaHoraProgramada, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'fechaHoraProgramada',
        lower: [fechaHoraProgramada],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhereClause> fechaHoraProgramadaLessThan(
    DateTime fechaHoraProgramada, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'fechaHoraProgramada',
        lower: [],
        upper: [fechaHoraProgramada],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhereClause> fechaHoraProgramadaBetween(
    DateTime lowerFechaHoraProgramada,
    DateTime upperFechaHoraProgramada, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'fechaHoraProgramada',
        lower: [lowerFechaHoraProgramada],
        includeLower: includeLower,
        upper: [upperFechaHoraProgramada],
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhereClause> estadoEqualTo(
      EstadoDosis estado) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'estado',
        value: [estado],
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhereClause> estadoNotEqualTo(
      EstadoDosis estado) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'estado',
              lower: [],
              upper: [estado],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'estado',
              lower: [estado],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'estado',
              lower: [estado],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'estado',
              lower: [],
              upper: [estado],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhereClause> pendienteSubirEqualTo(
      bool pendienteSubir) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'pendienteSubir',
        value: [pendienteSubir],
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterWhereClause> pendienteSubirNotEqualTo(
      bool pendienteSubir) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'pendienteSubir',
              lower: [],
              upper: [pendienteSubir],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'pendienteSubir',
              lower: [pendienteSubir],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'pendienteSubir',
              lower: [pendienteSubir],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'pendienteSubir',
              lower: [],
              upper: [pendienteSubir],
              includeUpper: false,
            ));
      }
    });
  }
}

extension DosisQueryFilter on QueryBuilder<Dosis, Dosis, QFilterCondition> {
  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> actualizadoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'actualizado',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> actualizadoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'actualizado',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> actualizadoEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'actualizado',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> actualizadoGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'actualizado',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> actualizadoLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'actualizado',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> actualizadoBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'actualizado',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> esHoraDeTomarEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'esHoraDeTomar',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> estaRetrasadaEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'estaRetrasada',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> estadoEqualTo(
    EstadoDosis value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'estado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> estadoGreaterThan(
    EstadoDosis value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'estado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> estadoLessThan(
    EstadoDosis value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'estado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> estadoBetween(
    EstadoDosis lower,
    EstadoDosis upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'estado',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> estadoStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'estado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> estadoEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'estado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> estadoContains(String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'estado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> estadoMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'estado',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> estadoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'estado',
        value: '',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> estadoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'estado',
        value: '',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> faltaMenosDe15MinEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'faltaMenosDe15Min',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> fechaCreacionEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechaCreacion',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> fechaCreacionGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fechaCreacion',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> fechaCreacionLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fechaCreacion',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> fechaCreacionBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fechaCreacion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> fechaHoraOriginalIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'fechaHoraOriginal',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition>
      fechaHoraOriginalIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'fechaHoraOriginal',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> fechaHoraOriginalEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechaHoraOriginal',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition>
      fechaHoraOriginalGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fechaHoraOriginal',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> fechaHoraOriginalLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fechaHoraOriginal',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> fechaHoraOriginalBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fechaHoraOriginal',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> fechaHoraProgramadaEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechaHoraProgramada',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition>
      fechaHoraProgramadaGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fechaHoraProgramada',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> fechaHoraProgramadaLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fechaHoraProgramada',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> fechaHoraProgramadaBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fechaHoraProgramada',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> fechaHoraTomadaIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'fechaHoraTomada',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> fechaHoraTomadaIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'fechaHoraTomada',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> fechaHoraTomadaEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechaHoraTomada',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> fechaHoraTomadaGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fechaHoraTomada',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> fechaHoraTomadaLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fechaHoraTomada',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> fechaHoraTomadaBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fechaHoraTomada',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> medicamentoUuidEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'medicamentoUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> medicamentoUuidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'medicamentoUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> medicamentoUuidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'medicamentoUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> medicamentoUuidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'medicamentoUuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> medicamentoUuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'medicamentoUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> medicamentoUuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'medicamentoUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> medicamentoUuidContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'medicamentoUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> medicamentoUuidMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'medicamentoUuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> medicamentoUuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'medicamentoUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition>
      medicamentoUuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'medicamentoUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> minutosRetrasoEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'minutosRetraso',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> minutosRetrasoGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'minutosRetraso',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> minutosRetrasoLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'minutosRetraso',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> minutosRetrasoBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'minutosRetraso',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notasIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'notas',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notasIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'notas',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notasEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notas',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notasGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'notas',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notasLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'notas',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notasBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'notas',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notasStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'notas',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notasEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'notas',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notasContains(String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'notas',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notasMatches(String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'notas',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notasIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notas',
        value: '',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notasIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'notas',
        value: '',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition>
      notificacionAlertaEnviadaEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notificacionAlertaEnviada',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notificacionIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'notificacionId',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notificacionIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'notificacionId',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notificacionIdEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notificacionId',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notificacionIdGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'notificacionId',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notificacionIdLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'notificacionId',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> notificacionIdBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'notificacionId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition>
      notificacionRecordatorioIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'notificacionRecordatorioId',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition>
      notificacionRecordatorioIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'notificacionRecordatorioId',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition>
      notificacionRecordatorioIdEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notificacionRecordatorioId',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition>
      notificacionRecordatorioIdGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'notificacionRecordatorioId',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition>
      notificacionRecordatorioIdLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'notificacionRecordatorioId',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition>
      notificacionRecordatorioIdBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'notificacionRecordatorioId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> pendienteSubirEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pendienteSubir',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> uuidEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> uuidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> uuidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> uuidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'uuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> uuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> uuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> uuidContains(String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> uuidMatches(String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> vecesPospuestaEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'vecesPospuesta',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> vecesPospuestaGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'vecesPospuesta',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> vecesPospuestaLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'vecesPospuesta',
        value: value,
      ));
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> vecesPospuestaBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'vecesPospuesta',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension DosisQueryObject on QueryBuilder<Dosis, Dosis, QFilterCondition> {}

extension DosisQueryLinks on QueryBuilder<Dosis, Dosis, QFilterCondition> {
  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> medicamento(
      FilterQuery<Medicamento> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'medicamento');
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterFilterCondition> medicamentoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'medicamento', 0, true, 0, true);
    });
  }
}

extension DosisQuerySortBy on QueryBuilder<Dosis, Dosis, QSortBy> {
  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByActualizado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualizado', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByActualizadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualizado', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByEsHoraDeTomar() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'esHoraDeTomar', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByEsHoraDeTomarDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'esHoraDeTomar', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByEstaRetrasada() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estaRetrasada', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByEstaRetrasadaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estaRetrasada', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByEstado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estado', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByEstadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estado', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByFaltaMenosDe15Min() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'faltaMenosDe15Min', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByFaltaMenosDe15MinDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'faltaMenosDe15Min', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByFechaCreacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCreacion', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByFechaCreacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCreacion', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByFechaHoraOriginal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaHoraOriginal', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByFechaHoraOriginalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaHoraOriginal', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByFechaHoraProgramada() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaHoraProgramada', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByFechaHoraProgramadaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaHoraProgramada', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByFechaHoraTomada() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaHoraTomada', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByFechaHoraTomadaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaHoraTomada', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByMedicamentoUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'medicamentoUuid', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByMedicamentoUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'medicamentoUuid', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByMinutosRetraso() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minutosRetraso', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByMinutosRetrasoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minutosRetraso', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByNotas() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notas', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByNotasDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notas', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByNotificacionAlertaEnviada() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notificacionAlertaEnviada', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy>
      sortByNotificacionAlertaEnviadaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notificacionAlertaEnviada', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByNotificacionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notificacionId', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByNotificacionIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notificacionId', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByNotificacionRecordatorioId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notificacionRecordatorioId', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy>
      sortByNotificacionRecordatorioIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notificacionRecordatorioId', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByPendienteSubir() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pendienteSubir', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByPendienteSubirDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pendienteSubir', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByVecesPospuesta() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vecesPospuesta', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> sortByVecesPospuestaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vecesPospuesta', Sort.desc);
    });
  }
}

extension DosisQuerySortThenBy on QueryBuilder<Dosis, Dosis, QSortThenBy> {
  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByActualizado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualizado', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByActualizadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualizado', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByEsHoraDeTomar() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'esHoraDeTomar', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByEsHoraDeTomarDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'esHoraDeTomar', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByEstaRetrasada() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estaRetrasada', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByEstaRetrasadaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estaRetrasada', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByEstado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estado', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByEstadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estado', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByFaltaMenosDe15Min() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'faltaMenosDe15Min', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByFaltaMenosDe15MinDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'faltaMenosDe15Min', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByFechaCreacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCreacion', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByFechaCreacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCreacion', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByFechaHoraOriginal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaHoraOriginal', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByFechaHoraOriginalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaHoraOriginal', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByFechaHoraProgramada() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaHoraProgramada', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByFechaHoraProgramadaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaHoraProgramada', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByFechaHoraTomada() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaHoraTomada', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByFechaHoraTomadaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaHoraTomada', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByMedicamentoUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'medicamentoUuid', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByMedicamentoUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'medicamentoUuid', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByMinutosRetraso() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minutosRetraso', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByMinutosRetrasoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minutosRetraso', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByNotas() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notas', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByNotasDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notas', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByNotificacionAlertaEnviada() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notificacionAlertaEnviada', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy>
      thenByNotificacionAlertaEnviadaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notificacionAlertaEnviada', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByNotificacionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notificacionId', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByNotificacionIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notificacionId', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByNotificacionRecordatorioId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notificacionRecordatorioId', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy>
      thenByNotificacionRecordatorioIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notificacionRecordatorioId', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByPendienteSubir() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pendienteSubir', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByPendienteSubirDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pendienteSubir', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByVecesPospuesta() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vecesPospuesta', Sort.asc);
    });
  }

  QueryBuilder<Dosis, Dosis, QAfterSortBy> thenByVecesPospuestaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vecesPospuesta', Sort.desc);
    });
  }
}

extension DosisQueryWhereDistinct on QueryBuilder<Dosis, Dosis, QDistinct> {
  QueryBuilder<Dosis, Dosis, QDistinct> distinctByActualizado() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'actualizado');
    });
  }

  QueryBuilder<Dosis, Dosis, QDistinct> distinctByEsHoraDeTomar() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'esHoraDeTomar');
    });
  }

  QueryBuilder<Dosis, Dosis, QDistinct> distinctByEstaRetrasada() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'estaRetrasada');
    });
  }

  QueryBuilder<Dosis, Dosis, QDistinct> distinctByEstado(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'estado', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Dosis, Dosis, QDistinct> distinctByFaltaMenosDe15Min() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'faltaMenosDe15Min');
    });
  }

  QueryBuilder<Dosis, Dosis, QDistinct> distinctByFechaCreacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaCreacion');
    });
  }

  QueryBuilder<Dosis, Dosis, QDistinct> distinctByFechaHoraOriginal() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaHoraOriginal');
    });
  }

  QueryBuilder<Dosis, Dosis, QDistinct> distinctByFechaHoraProgramada() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaHoraProgramada');
    });
  }

  QueryBuilder<Dosis, Dosis, QDistinct> distinctByFechaHoraTomada() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaHoraTomada');
    });
  }

  QueryBuilder<Dosis, Dosis, QDistinct> distinctByMedicamentoUuid(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'medicamentoUuid',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Dosis, Dosis, QDistinct> distinctByMinutosRetraso() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'minutosRetraso');
    });
  }

  QueryBuilder<Dosis, Dosis, QDistinct> distinctByNotas(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'notas', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Dosis, Dosis, QDistinct> distinctByNotificacionAlertaEnviada() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'notificacionAlertaEnviada');
    });
  }

  QueryBuilder<Dosis, Dosis, QDistinct> distinctByNotificacionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'notificacionId');
    });
  }

  QueryBuilder<Dosis, Dosis, QDistinct> distinctByNotificacionRecordatorioId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'notificacionRecordatorioId');
    });
  }

  QueryBuilder<Dosis, Dosis, QDistinct> distinctByPendienteSubir() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pendienteSubir');
    });
  }

  QueryBuilder<Dosis, Dosis, QDistinct> distinctByUuid(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uuid', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Dosis, Dosis, QDistinct> distinctByVecesPospuesta() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'vecesPospuesta');
    });
  }
}

extension DosisQueryProperty on QueryBuilder<Dosis, Dosis, QQueryProperty> {
  QueryBuilder<Dosis, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Dosis, DateTime?, QQueryOperations> actualizadoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'actualizado');
    });
  }

  QueryBuilder<Dosis, bool, QQueryOperations> esHoraDeTomarProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'esHoraDeTomar');
    });
  }

  QueryBuilder<Dosis, bool, QQueryOperations> estaRetrasadaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'estaRetrasada');
    });
  }

  QueryBuilder<Dosis, EstadoDosis, QQueryOperations> estadoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'estado');
    });
  }

  QueryBuilder<Dosis, bool, QQueryOperations> faltaMenosDe15MinProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'faltaMenosDe15Min');
    });
  }

  QueryBuilder<Dosis, DateTime, QQueryOperations> fechaCreacionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaCreacion');
    });
  }

  QueryBuilder<Dosis, DateTime?, QQueryOperations> fechaHoraOriginalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaHoraOriginal');
    });
  }

  QueryBuilder<Dosis, DateTime, QQueryOperations>
      fechaHoraProgramadaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaHoraProgramada');
    });
  }

  QueryBuilder<Dosis, DateTime?, QQueryOperations> fechaHoraTomadaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaHoraTomada');
    });
  }

  QueryBuilder<Dosis, String, QQueryOperations> medicamentoUuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'medicamentoUuid');
    });
  }

  QueryBuilder<Dosis, int, QQueryOperations> minutosRetrasoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'minutosRetraso');
    });
  }

  QueryBuilder<Dosis, String?, QQueryOperations> notasProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'notas');
    });
  }

  QueryBuilder<Dosis, bool, QQueryOperations>
      notificacionAlertaEnviadaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'notificacionAlertaEnviada');
    });
  }

  QueryBuilder<Dosis, int?, QQueryOperations> notificacionIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'notificacionId');
    });
  }

  QueryBuilder<Dosis, int?, QQueryOperations>
      notificacionRecordatorioIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'notificacionRecordatorioId');
    });
  }

  QueryBuilder<Dosis, bool, QQueryOperations> pendienteSubirProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pendienteSubir');
    });
  }

  QueryBuilder<Dosis, String, QQueryOperations> uuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uuid');
    });
  }

  QueryBuilder<Dosis, int, QQueryOperations> vecesPospuestaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'vecesPospuesta');
    });
  }
}
