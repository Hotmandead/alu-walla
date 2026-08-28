// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stall_order.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetStallOrderCollection on Isar {
  IsarCollection<StallOrder> get stallOrders => this.collection();
}

const StallOrderSchema = CollectionSchema(
  name: r'StallOrder',
  id: -3346090564351877489,
  properties: {
    r'canCancel': PropertySchema(
      id: 0,
      name: r'canCancel',
      type: IsarType.bool,
    ),
    r'cancelledAt': PropertySchema(
      id: 1,
      name: r'cancelledAt',
      type: IsarType.dateTime,
    ),
    r'createdAt': PropertySchema(
      id: 2,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'isPending': PropertySchema(
      id: 3,
      name: r'isPending',
      type: IsarType.bool,
    ),
    r'kg': PropertySchema(
      id: 4,
      name: r'kg',
      type: IsarType.double,
    ),
    r'neededBy': PropertySchema(
      id: 5,
      name: r'neededBy',
      type: IsarType.dateTime,
    ),
    r'pinAddressLabel': PropertySchema(
      id: 6,
      name: r'pinAddressLabel',
      type: IsarType.string,
    ),
    r'pinLat': PropertySchema(
      id: 7,
      name: r'pinLat',
      type: IsarType.double,
    ),
    r'pinLng': PropertySchema(
      id: 8,
      name: r'pinLng',
      type: IsarType.double,
    ),
    r'qualityPresetKey': PropertySchema(
      id: 9,
      name: r'qualityPresetKey',
      type: IsarType.string,
    ),
    r'remoteId': PropertySchema(
      id: 10,
      name: r'remoteId',
      type: IsarType.string,
    ),
    r'seriesRemoteId': PropertySchema(
      id: 11,
      name: r'seriesRemoteId',
      type: IsarType.string,
    ),
    r'stallPseudonym': PropertySchema(
      id: 12,
      name: r'stallPseudonym',
      type: IsarType.string,
    ),
    r'stallRemoteId': PropertySchema(
      id: 13,
      name: r'stallRemoteId',
      type: IsarType.string,
    ),
    r'status': PropertySchema(
      id: 14,
      name: r'status',
      type: IsarType.byte,
      enumMap: _StallOrderstatusEnumValueMap,
    ),
    r'updatedAt': PropertySchema(
      id: 15,
      name: r'updatedAt',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _stallOrderEstimateSize,
  serialize: _stallOrderSerialize,
  deserialize: _stallOrderDeserialize,
  deserializeProp: _stallOrderDeserializeProp,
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
    ),
    r'seriesRemoteId': IndexSchema(
      id: -8723739722451156063,
      name: r'seriesRemoteId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'seriesRemoteId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _stallOrderGetId,
  getLinks: _stallOrderGetLinks,
  attach: _stallOrderAttach,
  version: '3.1.0+1',
);

int _stallOrderEstimateSize(
  StallOrder object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.pinAddressLabel;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.qualityPresetKey.length * 3;
  bytesCount += 3 + object.remoteId.length * 3;
  {
    final value = object.seriesRemoteId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.stallPseudonym.length * 3;
  bytesCount += 3 + object.stallRemoteId.length * 3;
  return bytesCount;
}

void _stallOrderSerialize(
  StallOrder object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeBool(offsets[0], object.canCancel);
  writer.writeDateTime(offsets[1], object.cancelledAt);
  writer.writeDateTime(offsets[2], object.createdAt);
  writer.writeBool(offsets[3], object.isPending);
  writer.writeDouble(offsets[4], object.kg);
  writer.writeDateTime(offsets[5], object.neededBy);
  writer.writeString(offsets[6], object.pinAddressLabel);
  writer.writeDouble(offsets[7], object.pinLat);
  writer.writeDouble(offsets[8], object.pinLng);
  writer.writeString(offsets[9], object.qualityPresetKey);
  writer.writeString(offsets[10], object.remoteId);
  writer.writeString(offsets[11], object.seriesRemoteId);
  writer.writeString(offsets[12], object.stallPseudonym);
  writer.writeString(offsets[13], object.stallRemoteId);
  writer.writeByte(offsets[14], object.status.index);
  writer.writeDateTime(offsets[15], object.updatedAt);
}

StallOrder _stallOrderDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = StallOrder();
  object.cancelledAt = reader.readDateTimeOrNull(offsets[1]);
  object.createdAt = reader.readDateTime(offsets[2]);
  object.id = id;
  object.kg = reader.readDouble(offsets[4]);
  object.neededBy = reader.readDateTime(offsets[5]);
  object.pinAddressLabel = reader.readStringOrNull(offsets[6]);
  object.pinLat = reader.readDouble(offsets[7]);
  object.pinLng = reader.readDouble(offsets[8]);
  object.qualityPresetKey = reader.readString(offsets[9]);
  object.remoteId = reader.readString(offsets[10]);
  object.seriesRemoteId = reader.readStringOrNull(offsets[11]);
  object.stallPseudonym = reader.readString(offsets[12]);
  object.stallRemoteId = reader.readString(offsets[13]);
  object.status =
      _StallOrderstatusValueEnumMap[reader.readByteOrNull(offsets[14])] ??
          OrderStatus.pending;
  object.updatedAt = reader.readDateTime(offsets[15]);
  return object;
}

P _stallOrderDeserializeProp<P>(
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
      return (reader.readDateTime(offset)) as P;
    case 3:
      return (reader.readBool(offset)) as P;
    case 4:
      return (reader.readDouble(offset)) as P;
    case 5:
      return (reader.readDateTime(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    case 7:
      return (reader.readDouble(offset)) as P;
    case 8:
      return (reader.readDouble(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readString(offset)) as P;
    case 11:
      return (reader.readStringOrNull(offset)) as P;
    case 12:
      return (reader.readString(offset)) as P;
    case 13:
      return (reader.readString(offset)) as P;
    case 14:
      return (_StallOrderstatusValueEnumMap[reader.readByteOrNull(offset)] ??
          OrderStatus.pending) as P;
    case 15:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _StallOrderstatusEnumValueMap = {
  'pending': 0,
  'dispatched': 1,
  'delivered': 2,
  'cancelled': 3,
};
const _StallOrderstatusValueEnumMap = {
  0: OrderStatus.pending,
  1: OrderStatus.dispatched,
  2: OrderStatus.delivered,
  3: OrderStatus.cancelled,
};

Id _stallOrderGetId(StallOrder object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _stallOrderGetLinks(StallOrder object) {
  return [];
}

void _stallOrderAttach(IsarCollection<dynamic> col, Id id, StallOrder object) {
  object.id = id;
}

extension StallOrderByIndex on IsarCollection<StallOrder> {
  Future<StallOrder?> getByRemoteId(String remoteId) {
    return getByIndex(r'remoteId', [remoteId]);
  }

  StallOrder? getByRemoteIdSync(String remoteId) {
    return getByIndexSync(r'remoteId', [remoteId]);
  }

  Future<bool> deleteByRemoteId(String remoteId) {
    return deleteByIndex(r'remoteId', [remoteId]);
  }

  bool deleteByRemoteIdSync(String remoteId) {
    return deleteByIndexSync(r'remoteId', [remoteId]);
  }

  Future<List<StallOrder?>> getAllByRemoteId(List<String> remoteIdValues) {
    final values = remoteIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'remoteId', values);
  }

  List<StallOrder?> getAllByRemoteIdSync(List<String> remoteIdValues) {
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

  Future<Id> putByRemoteId(StallOrder object) {
    return putByIndex(r'remoteId', object);
  }

  Id putByRemoteIdSync(StallOrder object, {bool saveLinks = true}) {
    return putByIndexSync(r'remoteId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByRemoteId(List<StallOrder> objects) {
    return putAllByIndex(r'remoteId', objects);
  }

  List<Id> putAllByRemoteIdSync(List<StallOrder> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'remoteId', objects, saveLinks: saveLinks);
  }
}

extension StallOrderQueryWhereSort
    on QueryBuilder<StallOrder, StallOrder, QWhere> {
  QueryBuilder<StallOrder, StallOrder, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterWhere> anyStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'status'),
      );
    });
  }
}

extension StallOrderQueryWhere
    on QueryBuilder<StallOrder, StallOrder, QWhereClause> {
  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause> idBetween(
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

  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause> remoteIdEqualTo(
      String remoteId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'remoteId',
        value: [remoteId],
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause> remoteIdNotEqualTo(
      String remoteId) {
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

  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause> stallRemoteIdEqualTo(
      String stallRemoteId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'stallRemoteId',
        value: [stallRemoteId],
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause>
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

  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause> statusEqualTo(
      OrderStatus status) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'status',
        value: [status],
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause> statusNotEqualTo(
      OrderStatus status) {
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

  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause> statusGreaterThan(
    OrderStatus status, {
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

  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause> statusLessThan(
    OrderStatus status, {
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

  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause> statusBetween(
    OrderStatus lowerStatus,
    OrderStatus upperStatus, {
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

  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause>
      seriesRemoteIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'seriesRemoteId',
        value: [null],
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause>
      seriesRemoteIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'seriesRemoteId',
        lower: [null],
        includeLower: false,
        upper: [],
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause> seriesRemoteIdEqualTo(
      String? seriesRemoteId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'seriesRemoteId',
        value: [seriesRemoteId],
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterWhereClause>
      seriesRemoteIdNotEqualTo(String? seriesRemoteId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'seriesRemoteId',
              lower: [],
              upper: [seriesRemoteId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'seriesRemoteId',
              lower: [seriesRemoteId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'seriesRemoteId',
              lower: [seriesRemoteId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'seriesRemoteId',
              lower: [],
              upper: [seriesRemoteId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension StallOrderQueryFilter
    on QueryBuilder<StallOrder, StallOrder, QFilterCondition> {
  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> canCancelEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'canCancel',
        value: value,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      cancelledAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'cancelledAt',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      cancelledAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'cancelledAt',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      cancelledAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cancelledAt',
        value: value,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      cancelledAtGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cancelledAt',
        value: value,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      cancelledAtLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cancelledAt',
        value: value,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      cancelledAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cancelledAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> createdAtEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> createdAtLessThan(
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> createdAtBetween(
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> idBetween(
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> isPendingEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isPending',
        value: value,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> kgEqualTo(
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> kgGreaterThan(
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> kgLessThan(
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> kgBetween(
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> neededByEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'neededBy',
        value: value,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      neededByGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'neededBy',
        value: value,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> neededByLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'neededBy',
        value: value,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> neededByBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'neededBy',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      pinAddressLabelIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'pinAddressLabel',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      pinAddressLabelIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'pinAddressLabel',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      pinAddressLabelEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pinAddressLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      pinAddressLabelGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'pinAddressLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      pinAddressLabelLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'pinAddressLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      pinAddressLabelBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'pinAddressLabel',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      pinAddressLabelStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'pinAddressLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      pinAddressLabelEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'pinAddressLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      pinAddressLabelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'pinAddressLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      pinAddressLabelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'pinAddressLabel',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      pinAddressLabelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pinAddressLabel',
        value: '',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      pinAddressLabelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'pinAddressLabel',
        value: '',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> pinLatEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pinLat',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> pinLatGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'pinLat',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> pinLatLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'pinLat',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> pinLatBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'pinLat',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> pinLngEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pinLng',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> pinLngGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'pinLng',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> pinLngLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'pinLng',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> pinLngBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'pinLng',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      qualityPresetKeyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'qualityPresetKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      qualityPresetKeyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'qualityPresetKey',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      qualityPresetKeyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'qualityPresetKey',
        value: '',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      qualityPresetKeyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'qualityPresetKey',
        value: '',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> remoteIdEqualTo(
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> remoteIdLessThan(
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> remoteIdBetween(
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> remoteIdEndsWith(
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> remoteIdContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> remoteIdMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'remoteId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      remoteIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'remoteId',
        value: '',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      remoteIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'remoteId',
        value: '',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      seriesRemoteIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'seriesRemoteId',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      seriesRemoteIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'seriesRemoteId',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      seriesRemoteIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'seriesRemoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      seriesRemoteIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'seriesRemoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      seriesRemoteIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'seriesRemoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      seriesRemoteIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'seriesRemoteId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      seriesRemoteIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'seriesRemoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      seriesRemoteIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'seriesRemoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      seriesRemoteIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'seriesRemoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      seriesRemoteIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'seriesRemoteId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      seriesRemoteIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'seriesRemoteId',
        value: '',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      seriesRemoteIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'seriesRemoteId',
        value: '',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      stallPseudonymEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'stallPseudonym',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      stallPseudonymGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'stallPseudonym',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      stallPseudonymLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'stallPseudonym',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      stallPseudonymBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'stallPseudonym',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      stallPseudonymStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'stallPseudonym',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      stallPseudonymEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'stallPseudonym',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      stallPseudonymContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'stallPseudonym',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      stallPseudonymMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'stallPseudonym',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      stallPseudonymIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'stallPseudonym',
        value: '',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      stallPseudonymIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'stallPseudonym',
        value: '',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      stallRemoteIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'stallRemoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      stallRemoteIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'stallRemoteId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      stallRemoteIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'stallRemoteId',
        value: '',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
      stallRemoteIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'stallRemoteId',
        value: '',
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> statusEqualTo(
      OrderStatus value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: value,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> statusGreaterThan(
    OrderStatus value, {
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> statusLessThan(
    OrderStatus value, {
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> statusBetween(
    OrderStatus lower,
    OrderStatus upper, {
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> updatedAtEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition>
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> updatedAtLessThan(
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

  QueryBuilder<StallOrder, StallOrder, QAfterFilterCondition> updatedAtBetween(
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

extension StallOrderQueryObject
    on QueryBuilder<StallOrder, StallOrder, QFilterCondition> {}

extension StallOrderQueryLinks
    on QueryBuilder<StallOrder, StallOrder, QFilterCondition> {}

extension StallOrderQuerySortBy
    on QueryBuilder<StallOrder, StallOrder, QSortBy> {
  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByCanCancel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'canCancel', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByCanCancelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'canCancel', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByCancelledAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cancelledAt', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByCancelledAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cancelledAt', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByIsPending() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isPending', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByIsPendingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isPending', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByKg() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kg', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByKgDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kg', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByNeededBy() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'neededBy', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByNeededByDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'neededBy', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByPinAddressLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pinAddressLabel', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy>
      sortByPinAddressLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pinAddressLabel', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByPinLat() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pinLat', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByPinLatDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pinLat', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByPinLng() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pinLng', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByPinLngDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pinLng', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByQualityPresetKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qualityPresetKey', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy>
      sortByQualityPresetKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qualityPresetKey', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortBySeriesRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'seriesRemoteId', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy>
      sortBySeriesRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'seriesRemoteId', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByStallPseudonym() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stallPseudonym', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy>
      sortByStallPseudonymDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stallPseudonym', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByStallRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stallRemoteId', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByStallRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stallRemoteId', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension StallOrderQuerySortThenBy
    on QueryBuilder<StallOrder, StallOrder, QSortThenBy> {
  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByCanCancel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'canCancel', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByCanCancelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'canCancel', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByCancelledAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cancelledAt', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByCancelledAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cancelledAt', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByIsPending() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isPending', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByIsPendingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isPending', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByKg() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kg', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByKgDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kg', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByNeededBy() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'neededBy', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByNeededByDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'neededBy', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByPinAddressLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pinAddressLabel', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy>
      thenByPinAddressLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pinAddressLabel', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByPinLat() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pinLat', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByPinLatDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pinLat', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByPinLng() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pinLng', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByPinLngDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pinLng', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByQualityPresetKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qualityPresetKey', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy>
      thenByQualityPresetKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qualityPresetKey', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenBySeriesRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'seriesRemoteId', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy>
      thenBySeriesRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'seriesRemoteId', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByStallPseudonym() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stallPseudonym', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy>
      thenByStallPseudonymDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stallPseudonym', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByStallRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stallRemoteId', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByStallRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stallRemoteId', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QAfterSortBy> thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension StallOrderQueryWhereDistinct
    on QueryBuilder<StallOrder, StallOrder, QDistinct> {
  QueryBuilder<StallOrder, StallOrder, QDistinct> distinctByCanCancel() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'canCancel');
    });
  }

  QueryBuilder<StallOrder, StallOrder, QDistinct> distinctByCancelledAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cancelledAt');
    });
  }

  QueryBuilder<StallOrder, StallOrder, QDistinct> distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<StallOrder, StallOrder, QDistinct> distinctByIsPending() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isPending');
    });
  }

  QueryBuilder<StallOrder, StallOrder, QDistinct> distinctByKg() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kg');
    });
  }

  QueryBuilder<StallOrder, StallOrder, QDistinct> distinctByNeededBy() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'neededBy');
    });
  }

  QueryBuilder<StallOrder, StallOrder, QDistinct> distinctByPinAddressLabel(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pinAddressLabel',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QDistinct> distinctByPinLat() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pinLat');
    });
  }

  QueryBuilder<StallOrder, StallOrder, QDistinct> distinctByPinLng() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pinLng');
    });
  }

  QueryBuilder<StallOrder, StallOrder, QDistinct> distinctByQualityPresetKey(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'qualityPresetKey',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QDistinct> distinctByRemoteId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'remoteId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QDistinct> distinctBySeriesRemoteId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'seriesRemoteId',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QDistinct> distinctByStallPseudonym(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'stallPseudonym',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QDistinct> distinctByStallRemoteId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'stallRemoteId',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<StallOrder, StallOrder, QDistinct> distinctByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status');
    });
  }

  QueryBuilder<StallOrder, StallOrder, QDistinct> distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension StallOrderQueryProperty
    on QueryBuilder<StallOrder, StallOrder, QQueryProperty> {
  QueryBuilder<StallOrder, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<StallOrder, bool, QQueryOperations> canCancelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'canCancel');
    });
  }

  QueryBuilder<StallOrder, DateTime?, QQueryOperations> cancelledAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cancelledAt');
    });
  }

  QueryBuilder<StallOrder, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<StallOrder, bool, QQueryOperations> isPendingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isPending');
    });
  }

  QueryBuilder<StallOrder, double, QQueryOperations> kgProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kg');
    });
  }

  QueryBuilder<StallOrder, DateTime, QQueryOperations> neededByProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'neededBy');
    });
  }

  QueryBuilder<StallOrder, String?, QQueryOperations>
      pinAddressLabelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pinAddressLabel');
    });
  }

  QueryBuilder<StallOrder, double, QQueryOperations> pinLatProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pinLat');
    });
  }

  QueryBuilder<StallOrder, double, QQueryOperations> pinLngProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pinLng');
    });
  }

  QueryBuilder<StallOrder, String, QQueryOperations>
      qualityPresetKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'qualityPresetKey');
    });
  }

  QueryBuilder<StallOrder, String, QQueryOperations> remoteIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'remoteId');
    });
  }

  QueryBuilder<StallOrder, String?, QQueryOperations> seriesRemoteIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'seriesRemoteId');
    });
  }

  QueryBuilder<StallOrder, String, QQueryOperations> stallPseudonymProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'stallPseudonym');
    });
  }

  QueryBuilder<StallOrder, String, QQueryOperations> stallRemoteIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'stallRemoteId');
    });
  }

  QueryBuilder<StallOrder, OrderStatus, QQueryOperations> statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<StallOrder, DateTime, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}
