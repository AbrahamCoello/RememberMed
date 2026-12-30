// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'perfil.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetPerfilCollection on Isar {
  IsarCollection<Perfil> get perfiles => this.collection();
}

const PerfilSchema = CollectionSchema(
  name: r'Perfil',
  id: 5634901419375507757,
  properties: {
    r'actualizado': PropertySchema(
      id: 0,
      name: r'actualizado',
      type: IsarType.dateTime,
    ),
    r'color': PropertySchema(
      id: 1,
      name: r'color',
      type: IsarType.string,
    ),
    r'emoji': PropertySchema(
      id: 2,
      name: r'emoji',
      type: IsarType.string,
    ),
    r'esPrincipal': PropertySchema(
      id: 3,
      name: r'esPrincipal',
      type: IsarType.bool,
    ),
    r'fechaCreacion': PropertySchema(
      id: 4,
      name: r'fechaCreacion',
      type: IsarType.dateTime,
    ),
    r'marcaDosis': PropertySchema(
      id: 5,
      name: r'marcaDosis',
      type: IsarType.dateTime,
    ),
    r'marcaMedicamentos': PropertySchema(
      id: 6,
      name: r'marcaMedicamentos',
      type: IsarType.dateTime,
    ),
    r'miembros': PropertySchema(
      id: 7,
      name: r'miembros',
      type: IsarType.stringList,
    ),
    r'nombre': PropertySchema(
      id: 8,
      name: r'nombre',
      type: IsarType.string,
    ),
    r'pendienteSubir': PropertySchema(
      id: 9,
      name: r'pendienteSubir',
      type: IsarType.bool,
    ),
    r'principalDe': PropertySchema(
      id: 10,
      name: r'principalDe',
      type: IsarType.string,
    ),
    r'propietarioUid': PropertySchema(
      id: 11,
      name: r'propietarioUid',
      type: IsarType.string,
    ),
    r'uuid': PropertySchema(
      id: 12,
      name: r'uuid',
      type: IsarType.string,
    )
  },
  estimateSize: _perfilEstimateSize,
  serialize: _perfilSerialize,
  deserialize: _perfilDeserialize,
  deserializeProp: _perfilDeserializeProp,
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
    r'esPrincipal': IndexSchema(
      id: -2771813987792933379,
      name: r'esPrincipal',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'esPrincipal',
          type: IndexType.value,
          caseSensitive: false,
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
  embeddedSchemas: {},
  getId: _perfilGetId,
  getLinks: _perfilGetLinks,
  attach: _perfilAttach,
  version: '3.3.0-dev.1',
);

int _perfilEstimateSize(
  Perfil object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.color.length * 3;
  bytesCount += 3 + object.emoji.length * 3;
  bytesCount += 3 + object.miembros.length * 3;
  {
    for (var i = 0; i < object.miembros.length; i++) {
      final value = object.miembros[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.nombre.length * 3;
  {
    final value = object.principalDe;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.propietarioUid;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _perfilSerialize(
  Perfil object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.actualizado);
  writer.writeString(offsets[1], object.color);
  writer.writeString(offsets[2], object.emoji);
  writer.writeBool(offsets[3], object.esPrincipal);
  writer.writeDateTime(offsets[4], object.fechaCreacion);
  writer.writeDateTime(offsets[5], object.marcaDosis);
  writer.writeDateTime(offsets[6], object.marcaMedicamentos);
  writer.writeStringList(offsets[7], object.miembros);
  writer.writeString(offsets[8], object.nombre);
  writer.writeBool(offsets[9], object.pendienteSubir);
  writer.writeString(offsets[10], object.principalDe);
  writer.writeString(offsets[11], object.propietarioUid);
  writer.writeString(offsets[12], object.uuid);
}

Perfil _perfilDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Perfil();
  object.actualizado = reader.readDateTimeOrNull(offsets[0]);
  object.color = reader.readString(offsets[1]);
  object.emoji = reader.readString(offsets[2]);
  object.esPrincipal = reader.readBool(offsets[3]);
  object.fechaCreacion = reader.readDateTime(offsets[4]);
  object.id = id;
  object.marcaDosis = reader.readDateTimeOrNull(offsets[5]);
  object.marcaMedicamentos = reader.readDateTimeOrNull(offsets[6]);
  object.miembros = reader.readStringList(offsets[7]) ?? [];
  object.nombre = reader.readString(offsets[8]);
  object.pendienteSubir = reader.readBool(offsets[9]);
  object.principalDe = reader.readStringOrNull(offsets[10]);
  object.propietarioUid = reader.readStringOrNull(offsets[11]);
  object.uuid = reader.readString(offsets[12]);
  return object;
}

P _perfilDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readBool(offset)) as P;
    case 4:
      return (reader.readDateTime(offset)) as P;
    case 5:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 6:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 7:
      return (reader.readStringList(offset) ?? []) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readBool(offset)) as P;
    case 10:
      return (reader.readStringOrNull(offset)) as P;
    case 11:
      return (reader.readStringOrNull(offset)) as P;
    case 12:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _perfilGetId(Perfil object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _perfilGetLinks(Perfil object) {
  return [];
}

void _perfilAttach(IsarCollection<dynamic> col, Id id, Perfil object) {
  object.id = id;
}

extension PerfilByIndex on IsarCollection<Perfil> {
  Future<Perfil?> getByUuid(String uuid) {
    return getByIndex(r'uuid', [uuid]);
  }

  Perfil? getByUuidSync(String uuid) {
    return getByIndexSync(r'uuid', [uuid]);
  }

  Future<bool> deleteByUuid(String uuid) {
    return deleteByIndex(r'uuid', [uuid]);
  }

  bool deleteByUuidSync(String uuid) {
    return deleteByIndexSync(r'uuid', [uuid]);
  }

  Future<List<Perfil?>> getAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndex(r'uuid', values);
  }

  List<Perfil?> getAllByUuidSync(List<String> uuidValues) {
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

  Future<Id> putByUuid(Perfil object) {
    return putByIndex(r'uuid', object);
  }

  Id putByUuidSync(Perfil object, {bool saveLinks = true}) {
    return putByIndexSync(r'uuid', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUuid(List<Perfil> objects) {
    return putAllByIndex(r'uuid', objects);
  }

  List<Id> putAllByUuidSync(List<Perfil> objects, {bool saveLinks = true}) {
    return putAllByIndexSync(r'uuid', objects, saveLinks: saveLinks);
  }
}

extension PerfilQueryWhereSort on QueryBuilder<Perfil, Perfil, QWhere> {
  QueryBuilder<Perfil, Perfil, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterWhere> anyEsPrincipal() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'esPrincipal'),
      );
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterWhere> anyPendienteSubir() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'pendienteSubir'),
      );
    });
  }
}

extension PerfilQueryWhere on QueryBuilder<Perfil, Perfil, QWhereClause> {
  QueryBuilder<Perfil, Perfil, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<Perfil, Perfil, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterWhereClause> idBetween(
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

  QueryBuilder<Perfil, Perfil, QAfterWhereClause> uuidEqualTo(String uuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'uuid',
        value: [uuid],
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterWhereClause> uuidNotEqualTo(String uuid) {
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

  QueryBuilder<Perfil, Perfil, QAfterWhereClause> esPrincipalEqualTo(
      bool esPrincipal) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'esPrincipal',
        value: [esPrincipal],
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterWhereClause> esPrincipalNotEqualTo(
      bool esPrincipal) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'esPrincipal',
              lower: [],
              upper: [esPrincipal],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'esPrincipal',
              lower: [esPrincipal],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'esPrincipal',
              lower: [esPrincipal],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'esPrincipal',
              lower: [],
              upper: [esPrincipal],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterWhereClause> pendienteSubirEqualTo(
      bool pendienteSubir) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'pendienteSubir',
        value: [pendienteSubir],
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterWhereClause> pendienteSubirNotEqualTo(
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

extension PerfilQueryFilter on QueryBuilder<Perfil, Perfil, QFilterCondition> {
  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> actualizadoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'actualizado',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> actualizadoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'actualizado',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> actualizadoEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'actualizado',
        value: value,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> actualizadoGreaterThan(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> actualizadoLessThan(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> actualizadoBetween(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> colorEqualTo(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> colorGreaterThan(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> colorLessThan(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> colorBetween(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> colorStartsWith(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> colorEndsWith(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> colorContains(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> colorMatches(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> colorIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'color',
        value: '',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> colorIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'color',
        value: '',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> emojiEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'emoji',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> emojiGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'emoji',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> emojiLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'emoji',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> emojiBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'emoji',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> emojiStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'emoji',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> emojiEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'emoji',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> emojiContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'emoji',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> emojiMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'emoji',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> emojiIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'emoji',
        value: '',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> emojiIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'emoji',
        value: '',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> esPrincipalEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'esPrincipal',
        value: value,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> fechaCreacionEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechaCreacion',
        value: value,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> fechaCreacionGreaterThan(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> fechaCreacionLessThan(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> fechaCreacionBetween(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> idBetween(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> marcaDosisIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'marcaDosis',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> marcaDosisIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'marcaDosis',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> marcaDosisEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'marcaDosis',
        value: value,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> marcaDosisGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'marcaDosis',
        value: value,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> marcaDosisLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'marcaDosis',
        value: value,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> marcaDosisBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'marcaDosis',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition>
      marcaMedicamentosIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'marcaMedicamentos',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition>
      marcaMedicamentosIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'marcaMedicamentos',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> marcaMedicamentosEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'marcaMedicamentos',
        value: value,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition>
      marcaMedicamentosGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'marcaMedicamentos',
        value: value,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> marcaMedicamentosLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'marcaMedicamentos',
        value: value,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> marcaMedicamentosBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'marcaMedicamentos',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> miembrosElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'miembros',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition>
      miembrosElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'miembros',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> miembrosElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'miembros',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> miembrosElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'miembros',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> miembrosElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'miembros',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> miembrosElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'miembros',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> miembrosElementContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'miembros',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> miembrosElementMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'miembros',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> miembrosElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'miembros',
        value: '',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition>
      miembrosElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'miembros',
        value: '',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> miembrosLengthEqualTo(
      int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'miembros',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> miembrosIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'miembros',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> miembrosIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'miembros',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> miembrosLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'miembros',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> miembrosLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'miembros',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> miembrosLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'miembros',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> nombreEqualTo(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> nombreGreaterThan(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> nombreLessThan(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> nombreBetween(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> nombreStartsWith(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> nombreEndsWith(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> nombreContains(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> nombreMatches(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> nombreIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nombre',
        value: '',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> nombreIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'nombre',
        value: '',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> pendienteSubirEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pendienteSubir',
        value: value,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> principalDeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'principalDe',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> principalDeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'principalDe',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> principalDeEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'principalDe',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> principalDeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'principalDe',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> principalDeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'principalDe',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> principalDeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'principalDe',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> principalDeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'principalDe',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> principalDeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'principalDe',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> principalDeContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'principalDe',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> principalDeMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'principalDe',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> principalDeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'principalDe',
        value: '',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> principalDeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'principalDe',
        value: '',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> propietarioUidIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'propietarioUid',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition>
      propietarioUidIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'propietarioUid',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> propietarioUidEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'propietarioUid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> propietarioUidGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'propietarioUid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> propietarioUidLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'propietarioUid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> propietarioUidBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'propietarioUid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> propietarioUidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'propietarioUid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> propietarioUidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'propietarioUid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> propietarioUidContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'propietarioUid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> propietarioUidMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'propietarioUid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> propietarioUidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'propietarioUid',
        value: '',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition>
      propietarioUidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'propietarioUid',
        value: '',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> uuidEqualTo(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> uuidGreaterThan(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> uuidLessThan(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> uuidBetween(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> uuidStartsWith(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> uuidEndsWith(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> uuidContains(String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> uuidMatches(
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

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterFilterCondition> uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }
}

extension PerfilQueryObject on QueryBuilder<Perfil, Perfil, QFilterCondition> {}

extension PerfilQueryLinks on QueryBuilder<Perfil, Perfil, QFilterCondition> {}

extension PerfilQuerySortBy on QueryBuilder<Perfil, Perfil, QSortBy> {
  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByActualizado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualizado', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByActualizadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualizado', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByColor() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'color', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByColorDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'color', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByEmoji() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'emoji', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByEmojiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'emoji', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByEsPrincipal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'esPrincipal', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByEsPrincipalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'esPrincipal', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByFechaCreacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCreacion', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByFechaCreacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCreacion', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByMarcaDosis() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'marcaDosis', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByMarcaDosisDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'marcaDosis', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByMarcaMedicamentos() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'marcaMedicamentos', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByMarcaMedicamentosDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'marcaMedicamentos', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByPendienteSubir() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pendienteSubir', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByPendienteSubirDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pendienteSubir', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByPrincipalDe() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'principalDe', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByPrincipalDeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'principalDe', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByPropietarioUid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'propietarioUid', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByPropietarioUidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'propietarioUid', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> sortByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension PerfilQuerySortThenBy on QueryBuilder<Perfil, Perfil, QSortThenBy> {
  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByActualizado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualizado', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByActualizadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualizado', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByColor() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'color', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByColorDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'color', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByEmoji() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'emoji', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByEmojiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'emoji', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByEsPrincipal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'esPrincipal', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByEsPrincipalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'esPrincipal', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByFechaCreacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCreacion', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByFechaCreacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCreacion', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByMarcaDosis() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'marcaDosis', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByMarcaDosisDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'marcaDosis', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByMarcaMedicamentos() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'marcaMedicamentos', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByMarcaMedicamentosDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'marcaMedicamentos', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByPendienteSubir() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pendienteSubir', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByPendienteSubirDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pendienteSubir', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByPrincipalDe() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'principalDe', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByPrincipalDeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'principalDe', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByPropietarioUid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'propietarioUid', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByPropietarioUidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'propietarioUid', Sort.desc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<Perfil, Perfil, QAfterSortBy> thenByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension PerfilQueryWhereDistinct on QueryBuilder<Perfil, Perfil, QDistinct> {
  QueryBuilder<Perfil, Perfil, QDistinct> distinctByActualizado() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'actualizado');
    });
  }

  QueryBuilder<Perfil, Perfil, QDistinct> distinctByColor(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'color', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Perfil, Perfil, QDistinct> distinctByEmoji(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'emoji', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Perfil, Perfil, QDistinct> distinctByEsPrincipal() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'esPrincipal');
    });
  }

  QueryBuilder<Perfil, Perfil, QDistinct> distinctByFechaCreacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaCreacion');
    });
  }

  QueryBuilder<Perfil, Perfil, QDistinct> distinctByMarcaDosis() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'marcaDosis');
    });
  }

  QueryBuilder<Perfil, Perfil, QDistinct> distinctByMarcaMedicamentos() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'marcaMedicamentos');
    });
  }

  QueryBuilder<Perfil, Perfil, QDistinct> distinctByMiembros() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'miembros');
    });
  }

  QueryBuilder<Perfil, Perfil, QDistinct> distinctByNombre(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nombre', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Perfil, Perfil, QDistinct> distinctByPendienteSubir() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pendienteSubir');
    });
  }

  QueryBuilder<Perfil, Perfil, QDistinct> distinctByPrincipalDe(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'principalDe', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Perfil, Perfil, QDistinct> distinctByPropietarioUid(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'propietarioUid',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Perfil, Perfil, QDistinct> distinctByUuid(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uuid', caseSensitive: caseSensitive);
    });
  }
}

extension PerfilQueryProperty on QueryBuilder<Perfil, Perfil, QQueryProperty> {
  QueryBuilder<Perfil, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Perfil, DateTime?, QQueryOperations> actualizadoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'actualizado');
    });
  }

  QueryBuilder<Perfil, String, QQueryOperations> colorProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'color');
    });
  }

  QueryBuilder<Perfil, String, QQueryOperations> emojiProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'emoji');
    });
  }

  QueryBuilder<Perfil, bool, QQueryOperations> esPrincipalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'esPrincipal');
    });
  }

  QueryBuilder<Perfil, DateTime, QQueryOperations> fechaCreacionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaCreacion');
    });
  }

  QueryBuilder<Perfil, DateTime?, QQueryOperations> marcaDosisProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'marcaDosis');
    });
  }

  QueryBuilder<Perfil, DateTime?, QQueryOperations>
      marcaMedicamentosProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'marcaMedicamentos');
    });
  }

  QueryBuilder<Perfil, List<String>, QQueryOperations> miembrosProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'miembros');
    });
  }

  QueryBuilder<Perfil, String, QQueryOperations> nombreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nombre');
    });
  }

  QueryBuilder<Perfil, bool, QQueryOperations> pendienteSubirProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pendienteSubir');
    });
  }

  QueryBuilder<Perfil, String?, QQueryOperations> principalDeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'principalDe');
    });
  }

  QueryBuilder<Perfil, String?, QQueryOperations> propietarioUidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'propietarioUid');
    });
  }

  QueryBuilder<Perfil, String, QQueryOperations> uuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uuid');
    });
  }
}
