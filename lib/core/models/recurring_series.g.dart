// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_series.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetRecurringSeriesCollection on Isar {
  IsarCollection<RecurringSeries> get recurringSeries => this.collection();
}

const RecurringSeriesSchema = CollectionSchema(
  name: r'RecurringSeries',
  id: -3036417188199031059,
  properties: {
    r'cadence': PropertySchema(
      id: 0,
      name: r'cadence',
      type: IsarType.byte,
      enumMap: _RecurringSeriescadenceEnumValueMap,
    ),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'everyNDays': PropertySchema(
      id: 2,
      name: r'everyNDays',
      type: IsarType.long,
    ),
    r'kg': PropertySchema(
      id: 3,
      name: r'kg',
      type: IsarType.double,
    ),
    r'nextNeededBy': PropertySchema(
      id: 4,
      name: r'nextNeededBy',
      type: IsarType.dateTime,
    ),
    r'qualityPresetKey': PropertySchema(
      id: 5,
      name: r'qualityPresetKey',
      type: IsarType.string,
    ),
    r'remoteId': PropertySchema(
      id: 6,
      name: r'remoteId',
      type: IsarType.string,
    ),
    r'stallRemoteId': PropertySchema(
      id: 7,
      name: r'stallRemoteId',
      type: IsarType.string,
    ),
    r'status': PropertySchema(
      id: 8,
      name: r'status',
      type: IsarType.byte,
      enumMap: _RecurringSeriesstatusEnumValueMap,
    ),
    r'updatedAt': PropertySchema(
      id: 9,
      name: r'updatedAt',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _recurringSeriesEstimateSize,
  serialize: _recurringSeriesSerialize,
  deserialize: _recurringSeriesDeserialize,
  deserializeProp: _recurringSeriesDeserializeProp,
  idName: r'id',
  indexes: {
    r'remoteId': IndexSchema(
      id: 6301175856541681032,
      name: r'remoteId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'remoteId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'stallRemoteId': IndexSchema(
      id: 7654018595318721800,
      name: r'stallRemoteId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'stallRemoteId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'status': IndexSchema(
      id: -107785170620420283,
      name: r'status',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'status',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _recurringSeriesGetId,
  getLinks: _recurringSeriesGetLinks,
  attach: _recurringSeriesAttach,
  version: '3.1.0+1',
);

int _recurringSeriesEstimateSize(
  RecurringSeries object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.qualityPresetKey.length * 3;
  bytesCount += 3 + object.remoteId.length * 3;
  bytesCount += 3 + object.stallRemoteId.length * 3;
  return bytesCount;
}

void _recurringSeriesSerialize(
  RecurringSeries object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeByte(offsets[0], object.cadence.index);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeLong(offsets[2], object.everyNDays);
  writer.writeDouble(offsets[3], object.kg);
  writer.writeDateTime(offsets[4], object.nextNeededBy);
  writer.writeString(offsets[5], object.qualityPresetKey);
  writer.writeString(offsets[6], object.remoteId);
  writer.writeString(offsets[7], object.stallRemoteId);
  writer.writeByte(offsets[8], object.status.index);
  writer.writeDateTime(offsets[9], object.updatedAt);
}

RecurringSeries _recurringSeriesDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = RecurringSeries();
  object.cadence =
      _RecurringSeriescadenceValueEnumMap[reader.readByteOrNull(offsets[0])] ??
          RecurrenceCadence.hourly;
  object.createdAt = reader.readDateTime(offsets[1]);
  object.everyNDays = reader.readLongOrNull(offsets[2]);
  object.id = id;
  object.kg = reader.readDouble(offsets[3]);
  object.nextNeededBy = reader.readDateTimeOrNull(offsets[4]);
  object.qualityPresetKey = reader.readString(offsets[5]);
  object.remoteId = reader.readString(offsets[6]);
  object.stallRemoteId = reader.readString(offsets[7]);
  object.status =
      _RecurringSeriesstatusValueEnumMap[reader.readByteOrNull(offsets[8])] ??
          SeriesStatus.active;
  object.updatedAt = reader.readDateTime(offsets[9]);
  return object;
}

P _recurringSeriesDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (_RecurringSeriescadenceValueEnumMap[
              reader.readByteOrNull(offset)] ??
          RecurrenceCadence.hourly) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readLongOrNull(offset)) as P;
    case 3:
      return (reader.readDouble(offset)) as P;
    case 4:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (_RecurringSeriesstatusValueEnumMap[
              reader.readByteOrNull(offset)] ??
          SeriesStatus.active) as P;
    case 9:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _RecurringSeriescadenceEnumValueMap = {
  'hourly': 0,
  'daily': 1,
  'customNDays': 2,
};
const _RecurringSeriescadenceValueEnumMap = {
  0: RecurrenceCadence.hourly,
  1: RecurrenceCadence.daily,
  2: RecurrenceCadence.customNDays,
};
const _RecurringSeriesstatusEnumValueMap = {
  'active': 0,
  'paused': 1,
  'cancelled': 2,
};
const _RecurringSeriesstatusValueEnumMap = {
  0: SeriesStatus.active,
  1: SeriesStatus.paused,
  2: SeriesStatus.cancelled,
};

Id _recurringSeriesGetId(RecurringSeries object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _recurringSeriesGetLinks(RecurringSeries object) {
  return [];
}

void _recurringSeriesAttach(
    IsarCollection<dynamic> col, Id id, RecurringSeries object) {
  object.id = id;
}

extension RecurringSeriesByIndex on IsarCollection<RecurringSeries> {
  Future<RecurringSeries?> getByRemoteId(String remoteId) {
    return getByIndex(r'remoteId', [remoteId]);
  }

  RecurringSeries? getByRemoteIdSync(String remoteId) {
    return getByIndexSync(r'remoteId', [remoteId]);
  }

  Future<bool> deleteByRemoteId(String remoteId) {
    return deleteByIndex(r'remoteId', [remoteId]);
  }

  bool deleteByRemoteIdSync(String remoteId) {
    return deleteByIndexSync(r'remoteId', [remoteId]);
  }

  Future<List<RecurringSeries?>> getAllByRemoteId(List<String> remoteIdValues) {
    final values = remoteIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'remoteId', values);
  }

  List<RecurringSeries?> getAllByRemoteIdSync(List<String> remoteIdValues) {
    final values = remoteIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'remoteId', values);
  }

  Future<int> deleteAllByRemoteId(List<String> remoteIdValues) {
    final values = remoteIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'remoteId', values);
  }

  int deleteAllByRemoteIdSync(List<String> remoteIdValues) {
    final values = remoteIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'remoteId', values);
  }

  Future<Id> putByRemoteId(RecurringSeries object) {
    return putByIndex(r'remoteId', object);
  }

  Id putByRemoteIdSync(RecurringSeries object, {bool saveLinks = true}) {
    return putByIndexSync(r'remoteId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByRemoteId(List<RecurringSeries> objects) {
    return putAllByIndex(r'remoteId', objects);
  }

  List<Id> putAllByRemoteIdSync(List<RecurringSeries> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'remoteId', objects, saveLinks: saveLinks);
  }
}

extension RecurringSeriesQueryWhereSort
    on QueryBuilder<RecurringSeries, RecurringSeries, QWhere> {
  QueryBuilder<RecurringSeries, RecurringSeries, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterWhere> anyStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'status'),
      );
    });
  }
}

extension RecurringSeriesQueryWhere
    on QueryBuilder<RecurringSeries, RecurringSeries, QWhereClause> {
  QueryBuilder<RecurringSeries, RecurringSeries, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterWhereClause>
      idNotEqualTo(Id id) {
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

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterWhereClause> idBetween(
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

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterWhereClause>
      remoteIdEqualTo(String remoteId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'remoteId',
        value: [remoteId],
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterWhereClause>
      remoteIdNotEqualTo(String remoteId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'remoteId',
              lower: [],
              upper: [remoteId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'remoteId',
              lower: [remoteId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'remoteId',
              lower: [remoteId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'remoteId',
              lower: [],
              upper: [remoteId],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterWhereClause>
      stallRemoteIdEqualTo(String stallRemoteId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'stallRemoteId',
        value: [stallRemoteId],
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterWhereClause>
      stallRemoteIdNotEqualTo(String stallRemoteId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'stallRemoteId',
              lower: [],
              upper: [stallRemoteId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'stallRemoteId',
              lower: [stallRemoteId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'stallRemoteId',
              lower: [stallRemoteId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'stallRemoteId',
              lower: [],
              upper: [stallRemoteId],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterWhereClause>
      statusEqualTo(SeriesStatus status) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'status',
        value: [status],
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterWhereClause>
      statusNotEqualTo(SeriesStatus status) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'status',
              lower: [],
              upper: [status],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'status',
              lower: [status],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'status',
              lower: [status],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'status',
              lower: [],
              upper: [status],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterWhereClause>
      statusGreaterThan(
    SeriesStatus status, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'status',
        lower: [status],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterWhereClause>
      statusLessThan(
    SeriesStatus status, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'status',
        lower: [],
        upper: [status],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterWhereClause>
      statusBetween(
    SeriesStatus lowerStatus,
    SeriesStatus upperStatus, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'status',
        lower: [lowerStatus],
        includeLower: includeLower,
        upper: [upperStatus],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension RecurringSeriesQueryFilter
    on QueryBuilder<RecurringSeries, RecurringSeries, QFilterCondition> {
  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      cadenceEqualTo(RecurrenceCadence value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cadence',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      cadenceGreaterThan(
    RecurrenceCadence value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cadence',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      cadenceLessThan(
    RecurrenceCadence value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cadence',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      cadenceBetween(
    RecurrenceCadence lower,
    RecurrenceCadence upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cadence',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      createdAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      createdAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      everyNDaysIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'everyNDays',
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      everyNDaysIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'everyNDays',
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      everyNDaysEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'everyNDays',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      everyNDaysGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'everyNDays',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      everyNDaysLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'everyNDays',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      everyNDaysBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'everyNDays',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      idGreaterThan(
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

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      idLessThan(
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

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      idBetween(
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

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      kgEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'kg',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      kgGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'kg',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      kgLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'kg',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      kgBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'kg',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      nextNeededByIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'nextNeededBy',
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      nextNeededByIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'nextNeededBy',
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      nextNeededByEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nextNeededBy',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      nextNeededByGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'nextNeededBy',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      nextNeededByLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'nextNeededBy',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      nextNeededByBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'nextNeededBy',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      qualityPresetKeyEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'qualityPresetKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      qualityPresetKeyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'qualityPresetKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      qualityPresetKeyLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'qualityPresetKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      qualityPresetKeyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'qualityPresetKey',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      qualityPresetKeyStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'qualityPresetKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      qualityPresetKeyEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'qualityPresetKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      qualityPresetKeyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'qualityPresetKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      qualityPresetKeyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'qualityPresetKey',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      qualityPresetKeyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'qualityPresetKey',
        value: '',
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      qualityPresetKeyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'qualityPresetKey',
        value: '',
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      remoteIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      remoteIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      remoteIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      remoteIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'remoteId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      remoteIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      remoteIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      remoteIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      remoteIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'remoteId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      remoteIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'remoteId',
        value: '',
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      remoteIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'remoteId',
        value: '',
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      stallRemoteIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'stallRemoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      stallRemoteIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'stallRemoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      stallRemoteIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'stallRemoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      stallRemoteIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'stallRemoteId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      stallRemoteIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'stallRemoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      stallRemoteIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'stallRemoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      stallRemoteIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'stallRemoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      stallRemoteIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'stallRemoteId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      stallRemoteIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'stallRemoteId',
        value: '',
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      stallRemoteIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'stallRemoteId',
        value: '',
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      statusEqualTo(SeriesStatus value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      statusGreaterThan(
    SeriesStatus value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'status',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      statusLessThan(
    SeriesStatus value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'status',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      statusBetween(
    SeriesStatus lower,
    SeriesStatus upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'status',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      updatedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      updatedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterFilterCondition>
      updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'updatedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension RecurringSeriesQueryObject
    on QueryBuilder<RecurringSeries, RecurringSeries, QFilterCondition> {}

extension RecurringSeriesQueryLinks
    on QueryBuilder<RecurringSeries, RecurringSeries, QFilterCondition> {}

extension RecurringSeriesQuerySortBy
    on QueryBuilder<RecurringSeries, RecurringSeries, QSortBy> {
  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy> sortByCadence() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cadence', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      sortByCadenceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cadence', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      sortByEveryNDays() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'everyNDays', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      sortByEveryNDaysDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'everyNDays', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy> sortByKg() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kg', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy> sortByKgDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kg', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      sortByNextNeededBy() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nextNeededBy', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      sortByNextNeededByDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nextNeededBy', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      sortByQualityPresetKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qualityPresetKey', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      sortByQualityPresetKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qualityPresetKey', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      sortByRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      sortByRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      sortByStallRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stallRemoteId', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      sortByStallRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stallRemoteId', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy> sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension RecurringSeriesQuerySortThenBy
    on QueryBuilder<RecurringSeries, RecurringSeries, QSortThenBy> {
  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy> thenByCadence() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cadence', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      thenByCadenceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cadence', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      thenByEveryNDays() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'everyNDays', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      thenByEveryNDaysDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'everyNDays', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy> thenByKg() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kg', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy> thenByKgDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kg', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      thenByNextNeededBy() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nextNeededBy', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      thenByNextNeededByDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nextNeededBy', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      thenByQualityPresetKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qualityPresetKey', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      thenByQualityPresetKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qualityPresetKey', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      thenByRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      thenByRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      thenByStallRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stallRemoteId', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      thenByStallRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stallRemoteId', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy> thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QAfterSortBy>
      thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension RecurringSeriesQueryWhereDistinct
    on QueryBuilder<RecurringSeries, RecurringSeries, QDistinct> {
  QueryBuilder<RecurringSeries, RecurringSeries, QDistinct>
      distinctByCadence() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cadence');
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QDistinct>
      distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QDistinct>
      distinctByEveryNDays() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'everyNDays');
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QDistinct> distinctByKg() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kg');
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QDistinct>
      distinctByNextNeededBy() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nextNeededBy');
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QDistinct>
      distinctByQualityPresetKey({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'qualityPresetKey',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QDistinct> distinctByRemoteId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'remoteId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QDistinct>
      distinctByStallRemoteId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'stallRemoteId',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QDistinct> distinctByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status');
    });
  }

  QueryBuilder<RecurringSeries, RecurringSeries, QDistinct>
      distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension RecurringSeriesQueryProperty
    on QueryBuilder<RecurringSeries, RecurringSeries, QQueryProperty> {
  QueryBuilder<RecurringSeries, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<RecurringSeries, RecurrenceCadence, QQueryOperations>
      cadenceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cadence');
    });
  }

  QueryBuilder<RecurringSeries, DateTime, QQueryOperations>
      createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<RecurringSeries, int?, QQueryOperations> everyNDaysProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'everyNDays');
    });
  }

  QueryBuilder<RecurringSeries, double, QQueryOperations> kgProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kg');
    });
  }

  QueryBuilder<RecurringSeries, DateTime?, QQueryOperations>
      nextNeededByProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nextNeededBy');
    });
  }

  QueryBuilder<RecurringSeries, String, QQueryOperations>
      qualityPresetKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'qualityPresetKey');
    });
  }

  QueryBuilder<RecurringSeries, String, QQueryOperations> remoteIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'remoteId');
    });
  }

  QueryBuilder<RecurringSeries, String, QQueryOperations>
      stallRemoteIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'stallRemoteId');
    });
  }

  QueryBuilder<RecurringSeries, SeriesStatus, QQueryOperations>
      statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<RecurringSeries, DateTime, QQueryOperations>
      updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}
