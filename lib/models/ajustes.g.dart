// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ajustes.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetAjustesCollection on Isar {
  IsarCollection<Ajustes> get ajustes => this.collection();
}

const AjustesSchema = CollectionSchema(
  name: r'Ajustes',
  id: -2741010994426594023,
  properties: {
    r'bienvenidaCompletada': PropertySchema(
      id: 0,
      name: r'bienvenidaCompletada',
      type: IsarType.bool,
    ),
    r'consentimientoNube': PropertySchema(
      id: 1,
      name: r'consentimientoNube',
      type: IsarType.bool,
    ),
    r'fechaConsentimiento': PropertySchema(
      id: 2,
      name: r'fechaConsentimiento',
      type: IsarType.dateTime,
    ),
    r'perfilActivoUuid': PropertySchema(
      id: 3,
      name: r'perfilActivoUuid',
      type: IsarType.string,
    ),
    r'uidNube': PropertySchema(
      id: 4,
      name: r'uidNube',
      type: IsarType.string,
    )
  },
  estimateSize: _ajustesEstimateSize,
  serialize: _ajustesSerialize,
  deserialize: _ajustesDeserialize,
  deserializeProp: _ajustesDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _ajustesGetId,
  getLinks: _ajustesGetLinks,
  attach: _ajustesAttach,
  version: '3.3.0-dev.1',
);

int _ajustesEstimateSize(
  Ajustes object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.perfilActivoUuid;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.uidNube;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _ajustesSerialize(
  Ajustes object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeBool(offsets[0], object.bienvenidaCompletada);
  writer.writeBool(offsets[1], object.consentimientoNube);
  writer.writeDateTime(offsets[2], object.fechaConsentimiento);
  writer.writeString(offsets[3], object.perfilActivoUuid);
  writer.writeString(offsets[4], object.uidNube);
}

Ajustes _ajustesDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Ajustes();
  object.bienvenidaCompletada = reader.readBool(offsets[0]);
  object.consentimientoNube = reader.readBool(offsets[1]);
  object.fechaConsentimiento = reader.readDateTimeOrNull(offsets[2]);
  object.id = id;
  object.perfilActivoUuid = reader.readStringOrNull(offsets[3]);
  object.uidNube = reader.readStringOrNull(offsets[4]);
  return object;
}

P _ajustesDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readBool(offset)) as P;
    case 1:
      return (reader.readBool(offset)) as P;
    case 2:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _ajustesGetId(Ajustes object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _ajustesGetLinks(Ajustes object) {
  return [];
}

void _ajustesAttach(IsarCollection<dynamic> col, Id id, Ajustes object) {
  object.id = id;
}

extension AjustesQueryWhereSort on QueryBuilder<Ajustes, Ajustes, QWhere> {
  QueryBuilder<Ajustes, Ajustes, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension AjustesQueryWhere on QueryBuilder<Ajustes, Ajustes, QWhereClause> {
  QueryBuilder<Ajustes, Ajustes, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<Ajustes, Ajustes, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterWhereClause> idBetween(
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
}

extension AjustesQueryFilter
    on QueryBuilder<Ajustes, Ajustes, QFilterCondition> {
  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition>
      bienvenidaCompletadaEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bienvenidaCompletada',
        value: value,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition>
      consentimientoNubeEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'consentimientoNube',
        value: value,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition>
      fechaConsentimientoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'fechaConsentimiento',
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition>
      fechaConsentimientoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'fechaConsentimiento',
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition>
      fechaConsentimientoEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechaConsentimiento',
        value: value,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition>
      fechaConsentimientoGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fechaConsentimiento',
        value: value,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition>
      fechaConsentimientoLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fechaConsentimiento',
        value: value,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition>
      fechaConsentimientoBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fechaConsentimiento',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> idBetween(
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

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition>
      perfilActivoUuidIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'perfilActivoUuid',
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition>
      perfilActivoUuidIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'perfilActivoUuid',
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> perfilActivoUuidEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'perfilActivoUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition>
      perfilActivoUuidGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'perfilActivoUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition>
      perfilActivoUuidLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'perfilActivoUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> perfilActivoUuidBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'perfilActivoUuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition>
      perfilActivoUuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'perfilActivoUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition>
      perfilActivoUuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'perfilActivoUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition>
      perfilActivoUuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'perfilActivoUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> perfilActivoUuidMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'perfilActivoUuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition>
      perfilActivoUuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'perfilActivoUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition>
      perfilActivoUuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'perfilActivoUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> uidNubeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'uidNube',
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> uidNubeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'uidNube',
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> uidNubeEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uidNube',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> uidNubeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'uidNube',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> uidNubeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'uidNube',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> uidNubeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'uidNube',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> uidNubeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'uidNube',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> uidNubeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'uidNube',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> uidNubeContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uidNube',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> uidNubeMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uidNube',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> uidNubeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uidNube',
        value: '',
      ));
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterFilterCondition> uidNubeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uidNube',
        value: '',
      ));
    });
  }
}

extension AjustesQueryObject
    on QueryBuilder<Ajustes, Ajustes, QFilterCondition> {}

extension AjustesQueryLinks
    on QueryBuilder<Ajustes, Ajustes, QFilterCondition> {}

extension AjustesQuerySortBy on QueryBuilder<Ajustes, Ajustes, QSortBy> {
  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> sortByBienvenidaCompletada() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bienvenidaCompletada', Sort.asc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy>
      sortByBienvenidaCompletadaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bienvenidaCompletada', Sort.desc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> sortByConsentimientoNube() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'consentimientoNube', Sort.asc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> sortByConsentimientoNubeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'consentimientoNube', Sort.desc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> sortByFechaConsentimiento() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaConsentimiento', Sort.asc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> sortByFechaConsentimientoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaConsentimiento', Sort.desc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> sortByPerfilActivoUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'perfilActivoUuid', Sort.asc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> sortByPerfilActivoUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'perfilActivoUuid', Sort.desc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> sortByUidNube() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uidNube', Sort.asc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> sortByUidNubeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uidNube', Sort.desc);
    });
  }
}

extension AjustesQuerySortThenBy
    on QueryBuilder<Ajustes, Ajustes, QSortThenBy> {
  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> thenByBienvenidaCompletada() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bienvenidaCompletada', Sort.asc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy>
      thenByBienvenidaCompletadaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bienvenidaCompletada', Sort.desc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> thenByConsentimientoNube() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'consentimientoNube', Sort.asc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> thenByConsentimientoNubeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'consentimientoNube', Sort.desc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> thenByFechaConsentimiento() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaConsentimiento', Sort.asc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> thenByFechaConsentimientoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaConsentimiento', Sort.desc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> thenByPerfilActivoUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'perfilActivoUuid', Sort.asc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> thenByPerfilActivoUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'perfilActivoUuid', Sort.desc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> thenByUidNube() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uidNube', Sort.asc);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QAfterSortBy> thenByUidNubeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uidNube', Sort.desc);
    });
  }
}

extension AjustesQueryWhereDistinct
    on QueryBuilder<Ajustes, Ajustes, QDistinct> {
  QueryBuilder<Ajustes, Ajustes, QDistinct> distinctByBienvenidaCompletada() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'bienvenidaCompletada');
    });
  }

  QueryBuilder<Ajustes, Ajustes, QDistinct> distinctByConsentimientoNube() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'consentimientoNube');
    });
  }

  QueryBuilder<Ajustes, Ajustes, QDistinct> distinctByFechaConsentimiento() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaConsentimiento');
    });
  }

  QueryBuilder<Ajustes, Ajustes, QDistinct> distinctByPerfilActivoUuid(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'perfilActivoUuid',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Ajustes, Ajustes, QDistinct> distinctByUidNube(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uidNube', caseSensitive: caseSensitive);
    });
  }
}

extension AjustesQueryProperty
    on QueryBuilder<Ajustes, Ajustes, QQueryProperty> {
  QueryBuilder<Ajustes, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Ajustes, bool, QQueryOperations> bienvenidaCompletadaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'bienvenidaCompletada');
    });
  }

  QueryBuilder<Ajustes, bool, QQueryOperations> consentimientoNubeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'consentimientoNube');
    });
  }

  QueryBuilder<Ajustes, DateTime?, QQueryOperations>
      fechaConsentimientoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaConsentimiento');
    });
  }

  QueryBuilder<Ajustes, String?, QQueryOperations> perfilActivoUuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'perfilActivoUuid');
    });
  }

  QueryBuilder<Ajustes, String?, QQueryOperations> uidNubeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uidNube');
    });
  }
}
