// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'eliminacion.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetEliminacionCollection on Isar {
  IsarCollection<Eliminacion> get eliminaciones => this.collection();
}

const EliminacionSchema = CollectionSchema(
  name: r'Eliminacion',
  id: 2891644039838879795,
  properties: {
    r'coleccion': PropertySchema(
      id: 0,
      name: r'coleccion',
      type: IsarType.string,
    ),
    r'docId': PropertySchema(
      id: 1,
      name: r'docId',
      type: IsarType.string,
    ),
    r'fecha': PropertySchema(
      id: 2,
      name: r'fecha',
      type: IsarType.dateTime,
    ),
    r'perfilUuid': PropertySchema(
      id: 3,
      name: r'perfilUuid',
      type: IsarType.string,
    ),
    r'salir': PropertySchema(
      id: 4,
      name: r'salir',
      type: IsarType.bool,
    )
  },
  estimateSize: _eliminacionEstimateSize,
  serialize: _eliminacionSerialize,
  deserialize: _eliminacionDeserialize,
  deserializeProp: _eliminacionDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _eliminacionGetId,
  getLinks: _eliminacionGetLinks,
  attach: _eliminacionAttach,
  version: '3.3.0-dev.1',
);

int _eliminacionEstimateSize(
  Eliminacion object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.coleccion.length * 3;
  bytesCount += 3 + object.docId.length * 3;
  bytesCount += 3 + object.perfilUuid.length * 3;
  return bytesCount;
}

void _eliminacionSerialize(
  Eliminacion object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.coleccion);
  writer.writeString(offsets[1], object.docId);
  writer.writeDateTime(offsets[2], object.fecha);
  writer.writeString(offsets[3], object.perfilUuid);
  writer.writeBool(offsets[4], object.salir);
}

Eliminacion _eliminacionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Eliminacion();
  object.coleccion = reader.readString(offsets[0]);
  object.docId = reader.readString(offsets[1]);
  object.fecha = reader.readDateTime(offsets[2]);
  object.id = id;
  object.perfilUuid = reader.readString(offsets[3]);
  object.salir = reader.readBool(offsets[4]);
  return object;
}

P _eliminacionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readDateTime(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readBool(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _eliminacionGetId(Eliminacion object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _eliminacionGetLinks(Eliminacion object) {
  return [];
}

void _eliminacionAttach(
    IsarCollection<dynamic> col, Id id, Eliminacion object) {
  object.id = id;
}

extension EliminacionQueryWhereSort
    on QueryBuilder<Eliminacion, Eliminacion, QWhere> {
  QueryBuilder<Eliminacion, Eliminacion, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension EliminacionQueryWhere
    on QueryBuilder<Eliminacion, Eliminacion, QWhereClause> {
  QueryBuilder<Eliminacion, Eliminacion, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<Eliminacion, Eliminacion, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterWhereClause> idBetween(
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

extension EliminacionQueryFilter
    on QueryBuilder<Eliminacion, Eliminacion, QFilterCondition> {
  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      coleccionEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'coleccion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      coleccionGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'coleccion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      coleccionLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'coleccion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      coleccionBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'coleccion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      coleccionStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'coleccion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      coleccionEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'coleccion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      coleccionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'coleccion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      coleccionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'coleccion',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      coleccionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'coleccion',
        value: '',
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      coleccionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'coleccion',
        value: '',
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition> docIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'docId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      docIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'docId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition> docIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'docId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition> docIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'docId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition> docIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'docId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition> docIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'docId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition> docIdContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'docId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition> docIdMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'docId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition> docIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'docId',
        value: '',
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      docIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'docId',
        value: '',
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition> fechaEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fecha',
        value: value,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      fechaGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fecha',
        value: value,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition> fechaLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fecha',
        value: value,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition> fechaBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fecha',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition> idBetween(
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

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      perfilUuidEqualTo(
    String value, {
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

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      perfilUuidGreaterThan(
    String value, {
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

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      perfilUuidLessThan(
    String value, {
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

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      perfilUuidBetween(
    String lower,
    String upper, {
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

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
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

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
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

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      perfilUuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'perfilUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      perfilUuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'perfilUuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      perfilUuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'perfilUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition>
      perfilUuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'perfilUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterFilterCondition> salirEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'salir',
        value: value,
      ));
    });
  }
}

extension EliminacionQueryObject
    on QueryBuilder<Eliminacion, Eliminacion, QFilterCondition> {}

extension EliminacionQueryLinks
    on QueryBuilder<Eliminacion, Eliminacion, QFilterCondition> {}

extension EliminacionQuerySortBy
    on QueryBuilder<Eliminacion, Eliminacion, QSortBy> {
  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> sortByColeccion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coleccion', Sort.asc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> sortByColeccionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coleccion', Sort.desc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> sortByDocId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'docId', Sort.asc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> sortByDocIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'docId', Sort.desc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> sortByFecha() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fecha', Sort.asc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> sortByFechaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fecha', Sort.desc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> sortByPerfilUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'perfilUuid', Sort.asc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> sortByPerfilUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'perfilUuid', Sort.desc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> sortBySalir() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'salir', Sort.asc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> sortBySalirDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'salir', Sort.desc);
    });
  }
}

extension EliminacionQuerySortThenBy
    on QueryBuilder<Eliminacion, Eliminacion, QSortThenBy> {
  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> thenByColeccion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coleccion', Sort.asc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> thenByColeccionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coleccion', Sort.desc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> thenByDocId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'docId', Sort.asc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> thenByDocIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'docId', Sort.desc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> thenByFecha() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fecha', Sort.asc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> thenByFechaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fecha', Sort.desc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> thenByPerfilUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'perfilUuid', Sort.asc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> thenByPerfilUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'perfilUuid', Sort.desc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> thenBySalir() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'salir', Sort.asc);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QAfterSortBy> thenBySalirDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'salir', Sort.desc);
    });
  }
}

extension EliminacionQueryWhereDistinct
    on QueryBuilder<Eliminacion, Eliminacion, QDistinct> {
  QueryBuilder<Eliminacion, Eliminacion, QDistinct> distinctByColeccion(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'coleccion', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QDistinct> distinctByDocId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'docId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QDistinct> distinctByFecha() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fecha');
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QDistinct> distinctByPerfilUuid(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'perfilUuid', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Eliminacion, Eliminacion, QDistinct> distinctBySalir() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'salir');
    });
  }
}

extension EliminacionQueryProperty
    on QueryBuilder<Eliminacion, Eliminacion, QQueryProperty> {
  QueryBuilder<Eliminacion, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Eliminacion, String, QQueryOperations> coleccionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'coleccion');
    });
  }

  QueryBuilder<Eliminacion, String, QQueryOperations> docIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'docId');
    });
  }

  QueryBuilder<Eliminacion, DateTime, QQueryOperations> fechaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fecha');
    });
  }

  QueryBuilder<Eliminacion, String, QQueryOperations> perfilUuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'perfilUuid');
    });
  }

  QueryBuilder<Eliminacion, bool, QQueryOperations> salirProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'salir');
    });
  }
}
