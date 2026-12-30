// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medicamento.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetMedicamentoCollection on Isar {
  IsarCollection<Medicamento> get medicamentos => this.collection();
}

const MedicamentoSchema = CollectionSchema(
  name: r'Medicamento',
  id: 673612425840967858,
  properties: {
    r'activo': PropertySchema(
      id: 0,
      name: r'activo',
      type: IsarType.bool,
    ),
    r'actualizado': PropertySchema(
      id: 1,
      name: r'actualizado',
      type: IsarType.dateTime,
    ),
    r'alertasStockHabilitadas': PropertySchema(
      id: 2,
      name: r'alertasStockHabilitadas',
      type: IsarType.bool,
    ),
    r'color': PropertySchema(
      id: 3,
      name: r'color',
      type: IsarType.string,
    ),
    r'diasAnticipacionReabastecer': PropertySchema(
      id: 4,
      name: r'diasAnticipacionReabastecer',
      type: IsarType.long,
    ),
    r'dosis': PropertySchema(
      id: 5,
      name: r'dosis',
      type: IsarType.string,
    ),
    r'fechaCreacion': PropertySchema(
      id: 6,
      name: r'fechaCreacion',
      type: IsarType.dateTime,
    ),
    r'fechaFin': PropertySchema(
      id: 7,
      name: r'fechaFin',
      type: IsarType.dateTime,
    ),
    r'fechaInicio': PropertySchema(
      id: 8,
      name: r'fechaInicio',
      type: IsarType.dateTime,
    ),
    r'fechaModificacion': PropertySchema(
      id: 9,
      name: r'fechaModificacion',
      type: IsarType.dateTime,
    ),
    r'frecuencia': PropertySchema(
      id: 10,
      name: r'frecuencia',
      type: IsarType.object,
      target: r'Frecuencia',
    ),
    r'icono': PropertySchema(
      id: 11,
      name: r'icono',
      type: IsarType.string,
    ),
    r'necesitaReabastecer': PropertySchema(
      id: 12,
      name: r'necesitaReabastecer',
      type: IsarType.bool,
    ),
    r'nombre': PropertySchema(
      id: 13,
      name: r'nombre',
      type: IsarType.string,
    ),
    r'notas': PropertySchema(
      id: 14,
      name: r'notas',
      type: IsarType.string,
    ),
    r'pendienteSubir': PropertySchema(
      id: 15,
      name: r'pendienteSubir',
      type: IsarType.bool,
    ),
    r'perfilUuid': PropertySchema(
      id: 16,
      name: r'perfilUuid',
      type: IsarType.string,
    ),
    r'porcentajeStock': PropertySchema(
      id: 17,
      name: r'porcentajeStock',
      type: IsarType.double,
    ),
    r'recordatorioReabastecerHabilitado': PropertySchema(
      id: 18,
      name: r'recordatorioReabastecerHabilitado',
      type: IsarType.bool,
    ),
    r'stockActual': PropertySchema(
      id: 19,
      name: r'stockActual',
      type: IsarType.long,
    ),
    r'stockAgotado': PropertySchema(
      id: 20,
      name: r'stockAgotado',
      type: IsarType.bool,
    ),
    r'stockBajo': PropertySchema(
      id: 21,
      name: r'stockBajo',
      type: IsarType.bool,
    ),
    r'stockInicial': PropertySchema(
      id: 22,
      name: r'stockInicial',
      type: IsarType.long,
    ),
    r'stockMinimo': PropertySchema(
      id: 23,
      name: r'stockMinimo',
      type: IsarType.long,
    ),
    r'tipo': PropertySchema(
      id: 24,
      name: r'tipo',
      type: IsarType.string,
      enumMap: _MedicamentotipoEnumValueMap,
    ),
    r'uuid': PropertySchema(
      id: 25,
      name: r'uuid',
      type: IsarType.string,
    )
  },
  estimateSize: _medicamentoEstimateSize,
  serialize: _medicamentoSerialize,
  deserialize: _medicamentoDeserialize,
  deserializeProp: _medicamentoDeserializeProp,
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
    r'nombre': IndexSchema(
      id: -8239814765453414572,
      name: r'nombre',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'nombre',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'activo': IndexSchema(
      id: -3757994991770495292,
      name: r'activo',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'activo',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    ),
    r'perfilUuid': IndexSchema(
      id: 83431812569039660,
      name: r'perfilUuid',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'perfilUuid',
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
  links: {},
  embeddedSchemas: {r'Frecuencia': FrecuenciaSchema},
  getId: _medicamentoGetId,
  getLinks: _medicamentoGetLinks,
  attach: _medicamentoAttach,
  version: '3.3.0-dev.1',
);

int _medicamentoEstimateSize(
  Medicamento object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.color.length * 3;
  bytesCount += 3 + object.dosis.length * 3;
  bytesCount += 3 +
      FrecuenciaSchema.estimateSize(
          object.frecuencia, allOffsets[Frecuencia]!, allOffsets);
  {
    final value = object.icono;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.nombre.length * 3;
  {
    final value = object.notas;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.perfilUuid;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.tipo.name.length * 3;
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _medicamentoSerialize(
  Medicamento object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeBool(offsets[0], object.activo);
  writer.writeDateTime(offsets[1], object.actualizado);
  writer.writeBool(offsets[2], object.alertasStockHabilitadas);
  writer.writeString(offsets[3], object.color);
  writer.writeLong(offsets[4], object.diasAnticipacionReabastecer);
  writer.writeString(offsets[5], object.dosis);
  writer.writeDateTime(offsets[6], object.fechaCreacion);
  writer.writeDateTime(offsets[7], object.fechaFin);
  writer.writeDateTime(offsets[8], object.fechaInicio);
  writer.writeDateTime(offsets[9], object.fechaModificacion);
  writer.writeObject<Frecuencia>(
    offsets[10],
    allOffsets,
    FrecuenciaSchema.serialize,
    object.frecuencia,
  );
  writer.writeString(offsets[11], object.icono);
  writer.writeBool(offsets[12], object.necesitaReabastecer);
  writer.writeString(offsets[13], object.nombre);
  writer.writeString(offsets[14], object.notas);
  writer.writeBool(offsets[15], object.pendienteSubir);
  writer.writeString(offsets[16], object.perfilUuid);
  writer.writeDouble(offsets[17], object.porcentajeStock);
  writer.writeBool(offsets[18], object.recordatorioReabastecerHabilitado);
  writer.writeLong(offsets[19], object.stockActual);
  writer.writeBool(offsets[20], object.stockAgotado);
  writer.writeBool(offsets[21], object.stockBajo);
  writer.writeLong(offsets[22], object.stockInicial);
  writer.writeLong(offsets[23], object.stockMinimo);
  writer.writeString(offsets[24], object.tipo.name);
  writer.writeString(offsets[25], object.uuid);
}

Medicamento _medicamentoDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Medicamento();
  object.activo = reader.readBool(offsets[0]);
  object.actualizado = reader.readDateTimeOrNull(offsets[1]);
  object.alertasStockHabilitadas = reader.readBool(offsets[2]);
  object.color = reader.readString(offsets[3]);
  object.diasAnticipacionReabastecer = reader.readLong(offsets[4]);
  object.dosis = reader.readString(offsets[5]);
  object.fechaCreacion = reader.readDateTime(offsets[6]);
  object.fechaFin = reader.readDateTimeOrNull(offsets[7]);
  object.fechaInicio = reader.readDateTime(offsets[8]);
  object.fechaModificacion = reader.readDateTimeOrNull(offsets[9]);
  object.frecuencia = reader.readObjectOrNull<Frecuencia>(
        offsets[10],
        FrecuenciaSchema.deserialize,
        allOffsets,
      ) ??
      Frecuencia();
  object.icono = reader.readStringOrNull(offsets[11]);
  object.id = id;
  object.nombre = reader.readString(offsets[13]);
  object.notas = reader.readStringOrNull(offsets[14]);
  object.pendienteSubir = reader.readBool(offsets[15]);
  object.perfilUuid = reader.readStringOrNull(offsets[16]);
  object.recordatorioReabastecerHabilitado = reader.readBool(offsets[18]);
  object.stockActual = reader.readLong(offsets[19]);
  object.stockInicial = reader.readLong(offsets[22]);
  object.stockMinimo = reader.readLong(offsets[23]);
  object.tipo =
      _MedicamentotipoValueEnumMap[reader.readStringOrNull(offsets[24])] ??
          TipoMedicamento.pastilla;
  object.uuid = reader.readString(offsets[25]);
  return object;
}

P _medicamentoDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readBool(offset)) as P;
    case 1:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 2:
      return (reader.readBool(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readDateTime(offset)) as P;
    case 7:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 8:
      return (reader.readDateTime(offset)) as P;
    case 9:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 10:
      return (reader.readObjectOrNull<Frecuencia>(
            offset,
            FrecuenciaSchema.deserialize,
            allOffsets,
          ) ??
          Frecuencia()) as P;
    case 11:
      return (reader.readStringOrNull(offset)) as P;
    case 12:
      return (reader.readBool(offset)) as P;
    case 13:
      return (reader.readString(offset)) as P;
    case 14:
      return (reader.readStringOrNull(offset)) as P;
    case 15:
      return (reader.readBool(offset)) as P;
    case 16:
      return (reader.readStringOrNull(offset)) as P;
    case 17:
      return (reader.readDouble(offset)) as P;
    case 18:
      return (reader.readBool(offset)) as P;
    case 19:
      return (reader.readLong(offset)) as P;
    case 20:
      return (reader.readBool(offset)) as P;
    case 21:
      return (reader.readBool(offset)) as P;
    case 22:
      return (reader.readLong(offset)) as P;
    case 23:
      return (reader.readLong(offset)) as P;
    case 24:
      return (_MedicamentotipoValueEnumMap[reader.readStringOrNull(offset)] ??
          TipoMedicamento.pastilla) as P;
    case 25:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _MedicamentotipoEnumValueMap = {
  r'pastilla': r'pastilla',
  r'capsula': r'capsula',
  r'jarabe': r'jarabe',
  r'gotas': r'gotas',
  r'inyeccion': r'inyeccion',
  r'inhalador': r'inhalador',
  r'crema': r'crema',
  r'otro': r'otro',
};
const _MedicamentotipoValueEnumMap = {
  r'pastilla': TipoMedicamento.pastilla,
  r'capsula': TipoMedicamento.capsula,
  r'jarabe': TipoMedicamento.jarabe,
  r'gotas': TipoMedicamento.gotas,
  r'inyeccion': TipoMedicamento.inyeccion,
  r'inhalador': TipoMedicamento.inhalador,
  r'crema': TipoMedicamento.crema,
  r'otro': TipoMedicamento.otro,
};

Id _medicamentoGetId(Medicamento object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _medicamentoGetLinks(Medicamento object) {
  return [];
}

void _medicamentoAttach(
    IsarCollection<dynamic> col, Id id, Medicamento object) {
  object.id = id;
}

extension MedicamentoByIndex on IsarCollection<Medicamento> {
  Future<Medicamento?> getByUuid(String uuid) {
    return getByIndex(r'uuid', [uuid]);
  }

  Medicamento? getByUuidSync(String uuid) {
    return getByIndexSync(r'uuid', [uuid]);
  }

  Future<bool> deleteByUuid(String uuid) {
    return deleteByIndex(r'uuid', [uuid]);
  }

  bool deleteByUuidSync(String uuid) {
    return deleteByIndexSync(r'uuid', [uuid]);
  }

  Future<List<Medicamento?>> getAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndex(r'uuid', values);
  }

  List<Medicamento?> getAllByUuidSync(List<String> uuidValues) {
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

  Future<Id> putByUuid(Medicamento object) {
    return putByIndex(r'uuid', object);
  }

  Id putByUuidSync(Medicamento object, {bool saveLinks = true}) {
    return putByIndexSync(r'uuid', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUuid(List<Medicamento> objects) {
    return putAllByIndex(r'uuid', objects);
  }

  List<Id> putAllByUuidSync(List<Medicamento> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'uuid', objects, saveLinks: saveLinks);
  }
}

extension MedicamentoQueryWhereSort
    on QueryBuilder<Medicamento, Medicamento, QWhere> {
  QueryBuilder<Medicamento, Medicamento, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterWhere> anyActivo() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'activo'),
      );
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterWhere> anyPendienteSubir() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'pendienteSubir'),
      );
    });
  }
}

extension MedicamentoQueryWhere
    on QueryBuilder<Medicamento, Medicamento, QWhereClause> {
  QueryBuilder<Medicamento, Medicamento, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterWhereClause> idNotEqualTo(
      Id id) {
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

  QueryBuilder<Medicamento, Medicamento, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterWhereClause> idBetween(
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

  QueryBuilder<Medicamento, Medicamento, QAfterWhereClause> uuidEqualTo(
      String uuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'uuid',
        value: [uuid],
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterWhereClause> uuidNotEqualTo(
      String uuid) {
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

  QueryBuilder<Medicamento, Medicamento, QAfterWhereClause> nombreEqualTo(
      String nombre) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'nombre',
        value: [nombre],
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterWhereClause> nombreNotEqualTo(
      String nombre) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'nombre',
              lower: [],
              upper: [nombre],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'nombre',
              lower: [nombre],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'nombre',
              lower: [nombre],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'nombre',
              lower: [],
              upper: [nombre],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterWhereClause> activoEqualTo(
      bool activo) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'activo',
        value: [activo],
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterWhereClause> activoNotEqualTo(
      bool activo) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'activo',
              lower: [],
              upper: [activo],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'activo',
              lower: [activo],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'activo',
              lower: [activo],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'activo',
              lower: [],
              upper: [activo],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterWhereClause> perfilUuidIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'perfilUuid',
        value: [null],
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterWhereClause>
      perfilUuidIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'perfilUuid',
        lower: [null],
        includeLower: false,
        upper: [],
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterWhereClause> perfilUuidEqualTo(
      String? perfilUuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'perfilUuid',
        value: [perfilUuid],
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterWhereClause>
      perfilUuidNotEqualTo(String? perfilUuid) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'perfilUuid',
              lower: [],
              upper: [perfilUuid],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'perfilUuid',
              lower: [perfilUuid],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'perfilUuid',
              lower: [perfilUuid],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'perfilUuid',
              lower: [],
              upper: [perfilUuid],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterWhereClause>
      pendienteSubirEqualTo(bool pendienteSubir) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'pendienteSubir',
        value: [pendienteSubir],
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterWhereClause>
      pendienteSubirNotEqualTo(bool pendienteSubir) {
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

extension MedicamentoQueryFilter
    on QueryBuilder<Medicamento, Medicamento, QFilterCondition> {
  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> activoEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'activo',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      actualizadoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'actualizado',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      actualizadoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'actualizado',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      actualizadoEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'actualizado',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      actualizadoGreaterThan(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      actualizadoLessThan(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      actualizadoBetween(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      alertasStockHabilitadasEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'alertasStockHabilitadas',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> colorEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'color',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      colorGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'color',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> colorLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'color',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> colorBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'color',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> colorStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'color',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> colorEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'color',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> colorContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'color',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> colorMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'color',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> colorIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'color',
        value: '',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      colorIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'color',
        value: '',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      diasAnticipacionReabastecerEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'diasAnticipacionReabastecer',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      diasAnticipacionReabastecerGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'diasAnticipacionReabastecer',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      diasAnticipacionReabastecerLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'diasAnticipacionReabastecer',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      diasAnticipacionReabastecerBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'diasAnticipacionReabastecer',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> dosisEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dosis',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      dosisGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'dosis',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> dosisLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'dosis',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> dosisBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'dosis',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> dosisStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'dosis',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> dosisEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'dosis',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> dosisContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'dosis',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> dosisMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'dosis',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> dosisIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dosis',
        value: '',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      dosisIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'dosis',
        value: '',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaCreacionEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechaCreacion',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaCreacionGreaterThan(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaCreacionLessThan(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaCreacionBetween(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaFinIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'fechaFin',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaFinIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'fechaFin',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> fechaFinEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechaFin',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaFinGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fechaFin',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaFinLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fechaFin',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> fechaFinBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fechaFin',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaInicioEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechaInicio',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaInicioGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fechaInicio',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaInicioLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fechaInicio',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaInicioBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fechaInicio',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaModificacionIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'fechaModificacion',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaModificacionIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'fechaModificacion',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaModificacionEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechaModificacion',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaModificacionGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fechaModificacion',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaModificacionLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fechaModificacion',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      fechaModificacionBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fechaModificacion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> iconoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'icono',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      iconoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'icono',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> iconoEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'icono',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      iconoGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'icono',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> iconoLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'icono',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> iconoBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'icono',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> iconoStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'icono',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> iconoEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'icono',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> iconoContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'icono',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> iconoMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'icono',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> iconoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'icono',
        value: '',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      iconoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'icono',
        value: '',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> idBetween(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      necesitaReabastecerEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'necesitaReabastecer',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> nombreEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      nombreGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'nombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> nombreLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'nombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> nombreBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'nombre',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      nombreStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'nombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> nombreEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'nombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> nombreContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'nombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> nombreMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'nombre',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      nombreIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nombre',
        value: '',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      nombreIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'nombre',
        value: '',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> notasIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'notas',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      notasIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'notas',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> notasEqualTo(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      notasGreaterThan(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> notasLessThan(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> notasBetween(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> notasStartsWith(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> notasEndsWith(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> notasContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'notas',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> notasMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'notas',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> notasIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notas',
        value: '',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      notasIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'notas',
        value: '',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      pendienteSubirEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pendienteSubir',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      perfilUuidIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'perfilUuid',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      perfilUuidIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'perfilUuid',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      perfilUuidEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'perfilUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      perfilUuidGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'perfilUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      perfilUuidLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'perfilUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      perfilUuidBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'perfilUuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      perfilUuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'perfilUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      perfilUuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'perfilUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      perfilUuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'perfilUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      perfilUuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'perfilUuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      perfilUuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'perfilUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      perfilUuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'perfilUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      porcentajeStockEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'porcentajeStock',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      porcentajeStockGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'porcentajeStock',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      porcentajeStockLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'porcentajeStock',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      porcentajeStockBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'porcentajeStock',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      recordatorioReabastecerHabilitadoEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'recordatorioReabastecerHabilitado',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      stockActualEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'stockActual',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      stockActualGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'stockActual',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      stockActualLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'stockActual',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      stockActualBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'stockActual',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      stockAgotadoEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'stockAgotado',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      stockBajoEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'stockBajo',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      stockInicialEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'stockInicial',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      stockInicialGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'stockInicial',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      stockInicialLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'stockInicial',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      stockInicialBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'stockInicial',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      stockMinimoEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'stockMinimo',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      stockMinimoGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'stockMinimo',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      stockMinimoLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'stockMinimo',
        value: value,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      stockMinimoBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'stockMinimo',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> tipoEqualTo(
    TipoMedicamento value, {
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> tipoGreaterThan(
    TipoMedicamento value, {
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> tipoLessThan(
    TipoMedicamento value, {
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> tipoBetween(
    TipoMedicamento lower,
    TipoMedicamento upper, {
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> tipoStartsWith(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> tipoEndsWith(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> tipoContains(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> tipoMatches(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> tipoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tipo',
        value: '',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      tipoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'tipo',
        value: '',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> uuidEqualTo(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> uuidGreaterThan(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> uuidLessThan(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> uuidBetween(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> uuidStartsWith(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> uuidEndsWith(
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

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> uuidContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> uuidMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition>
      uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }
}

extension MedicamentoQueryObject
    on QueryBuilder<Medicamento, Medicamento, QFilterCondition> {
  QueryBuilder<Medicamento, Medicamento, QAfterFilterCondition> frecuencia(
      FilterQuery<Frecuencia> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'frecuencia');
    });
  }
}

extension MedicamentoQueryLinks
    on QueryBuilder<Medicamento, Medicamento, QFilterCondition> {}

extension MedicamentoQuerySortBy
    on QueryBuilder<Medicamento, Medicamento, QSortBy> {
  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByActivo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activo', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByActivoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activo', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByActualizado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualizado', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByActualizadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualizado', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      sortByAlertasStockHabilitadas() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alertasStockHabilitadas', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      sortByAlertasStockHabilitadasDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alertasStockHabilitadas', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByColor() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'color', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByColorDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'color', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      sortByDiasAnticipacionReabastecer() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'diasAnticipacionReabastecer', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      sortByDiasAnticipacionReabastecerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'diasAnticipacionReabastecer', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByDosis() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dosis', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByDosisDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dosis', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByFechaCreacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCreacion', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      sortByFechaCreacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCreacion', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByFechaFin() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaFin', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByFechaFinDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaFin', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByFechaInicio() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaInicio', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByFechaInicioDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaInicio', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      sortByFechaModificacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaModificacion', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      sortByFechaModificacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaModificacion', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByIcono() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'icono', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByIconoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'icono', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      sortByNecesitaReabastecer() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'necesitaReabastecer', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      sortByNecesitaReabastecerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'necesitaReabastecer', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByNotas() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notas', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByNotasDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notas', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByPendienteSubir() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pendienteSubir', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      sortByPendienteSubirDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pendienteSubir', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByPerfilUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'perfilUuid', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByPerfilUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'perfilUuid', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByPorcentajeStock() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'porcentajeStock', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      sortByPorcentajeStockDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'porcentajeStock', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      sortByRecordatorioReabastecerHabilitado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recordatorioReabastecerHabilitado', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      sortByRecordatorioReabastecerHabilitadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recordatorioReabastecerHabilitado', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByStockActual() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockActual', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByStockActualDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockActual', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByStockAgotado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockAgotado', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      sortByStockAgotadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockAgotado', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByStockBajo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockBajo', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByStockBajoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockBajo', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByStockInicial() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockInicial', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      sortByStockInicialDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockInicial', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByStockMinimo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockMinimo', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByStockMinimoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockMinimo', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByTipo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipo', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByTipoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipo', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> sortByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension MedicamentoQuerySortThenBy
    on QueryBuilder<Medicamento, Medicamento, QSortThenBy> {
  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByActivo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activo', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByActivoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activo', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByActualizado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualizado', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByActualizadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualizado', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      thenByAlertasStockHabilitadas() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alertasStockHabilitadas', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      thenByAlertasStockHabilitadasDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alertasStockHabilitadas', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByColor() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'color', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByColorDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'color', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      thenByDiasAnticipacionReabastecer() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'diasAnticipacionReabastecer', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      thenByDiasAnticipacionReabastecerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'diasAnticipacionReabastecer', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByDosis() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dosis', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByDosisDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dosis', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByFechaCreacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCreacion', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      thenByFechaCreacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCreacion', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByFechaFin() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaFin', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByFechaFinDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaFin', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByFechaInicio() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaInicio', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByFechaInicioDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaInicio', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      thenByFechaModificacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaModificacion', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      thenByFechaModificacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaModificacion', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByIcono() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'icono', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByIconoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'icono', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      thenByNecesitaReabastecer() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'necesitaReabastecer', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      thenByNecesitaReabastecerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'necesitaReabastecer', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByNotas() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notas', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByNotasDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notas', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByPendienteSubir() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pendienteSubir', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      thenByPendienteSubirDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pendienteSubir', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByPerfilUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'perfilUuid', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByPerfilUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'perfilUuid', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByPorcentajeStock() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'porcentajeStock', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      thenByPorcentajeStockDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'porcentajeStock', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      thenByRecordatorioReabastecerHabilitado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recordatorioReabastecerHabilitado', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      thenByRecordatorioReabastecerHabilitadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recordatorioReabastecerHabilitado', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByStockActual() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockActual', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByStockActualDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockActual', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByStockAgotado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockAgotado', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      thenByStockAgotadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockAgotado', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByStockBajo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockBajo', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByStockBajoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockBajo', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByStockInicial() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockInicial', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy>
      thenByStockInicialDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockInicial', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByStockMinimo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockMinimo', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByStockMinimoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stockMinimo', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByTipo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipo', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByTipoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipo', Sort.desc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QAfterSortBy> thenByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension MedicamentoQueryWhereDistinct
    on QueryBuilder<Medicamento, Medicamento, QDistinct> {
  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByActivo() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'activo');
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByActualizado() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'actualizado');
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct>
      distinctByAlertasStockHabilitadas() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'alertasStockHabilitadas');
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByColor(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'color', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct>
      distinctByDiasAnticipacionReabastecer() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'diasAnticipacionReabastecer');
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByDosis(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dosis', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByFechaCreacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaCreacion');
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByFechaFin() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaFin');
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByFechaInicio() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaInicio');
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct>
      distinctByFechaModificacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaModificacion');
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByIcono(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'icono', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct>
      distinctByNecesitaReabastecer() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'necesitaReabastecer');
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByNombre(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nombre', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByNotas(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'notas', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByPendienteSubir() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pendienteSubir');
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByPerfilUuid(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'perfilUuid', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct>
      distinctByPorcentajeStock() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'porcentajeStock');
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct>
      distinctByRecordatorioReabastecerHabilitado() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'recordatorioReabastecerHabilitado');
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByStockActual() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'stockActual');
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByStockAgotado() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'stockAgotado');
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByStockBajo() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'stockBajo');
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByStockInicial() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'stockInicial');
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByStockMinimo() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'stockMinimo');
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByTipo(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tipo', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Medicamento, Medicamento, QDistinct> distinctByUuid(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uuid', caseSensitive: caseSensitive);
    });
  }
}

extension MedicamentoQueryProperty
    on QueryBuilder<Medicamento, Medicamento, QQueryProperty> {
  QueryBuilder<Medicamento, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Medicamento, bool, QQueryOperations> activoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'activo');
    });
  }

  QueryBuilder<Medicamento, DateTime?, QQueryOperations> actualizadoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'actualizado');
    });
  }

  QueryBuilder<Medicamento, bool, QQueryOperations>
      alertasStockHabilitadasProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'alertasStockHabilitadas');
    });
  }

  QueryBuilder<Medicamento, String, QQueryOperations> colorProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'color');
    });
  }

  QueryBuilder<Medicamento, int, QQueryOperations>
      diasAnticipacionReabastecerProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'diasAnticipacionReabastecer');
    });
  }

  QueryBuilder<Medicamento, String, QQueryOperations> dosisProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dosis');
    });
  }

  QueryBuilder<Medicamento, DateTime, QQueryOperations>
      fechaCreacionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaCreacion');
    });
  }

  QueryBuilder<Medicamento, DateTime?, QQueryOperations> fechaFinProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaFin');
    });
  }

  QueryBuilder<Medicamento, DateTime, QQueryOperations> fechaInicioProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaInicio');
    });
  }

  QueryBuilder<Medicamento, DateTime?, QQueryOperations>
      fechaModificacionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaModificacion');
    });
  }

  QueryBuilder<Medicamento, Frecuencia, QQueryOperations> frecuenciaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'frecuencia');
    });
  }

  QueryBuilder<Medicamento, String?, QQueryOperations> iconoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'icono');
    });
  }

  QueryBuilder<Medicamento, bool, QQueryOperations>
      necesitaReabastecerProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'necesitaReabastecer');
    });
  }

  QueryBuilder<Medicamento, String, QQueryOperations> nombreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nombre');
    });
  }

  QueryBuilder<Medicamento, String?, QQueryOperations> notasProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'notas');
    });
  }

  QueryBuilder<Medicamento, bool, QQueryOperations> pendienteSubirProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pendienteSubir');
    });
  }

  QueryBuilder<Medicamento, String?, QQueryOperations> perfilUuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'perfilUuid');
    });
  }

  QueryBuilder<Medicamento, double, QQueryOperations>
      porcentajeStockProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'porcentajeStock');
    });
  }

  QueryBuilder<Medicamento, bool, QQueryOperations>
      recordatorioReabastecerHabilitadoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'recordatorioReabastecerHabilitado');
    });
  }

  QueryBuilder<Medicamento, int, QQueryOperations> stockActualProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'stockActual');
    });
  }

  QueryBuilder<Medicamento, bool, QQueryOperations> stockAgotadoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'stockAgotado');
    });
  }

  QueryBuilder<Medicamento, bool, QQueryOperations> stockBajoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'stockBajo');
    });
  }

  QueryBuilder<Medicamento, int, QQueryOperations> stockInicialProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'stockInicial');
    });
  }

  QueryBuilder<Medicamento, int, QQueryOperations> stockMinimoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'stockMinimo');
    });
  }

  QueryBuilder<Medicamento, TipoMedicamento, QQueryOperations> tipoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tipo');
    });
  }

  QueryBuilder<Medicamento, String, QQueryOperations> uuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uuid');
    });
  }
}
