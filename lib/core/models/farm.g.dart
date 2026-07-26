// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'farm.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetFarmCollection on Isar {
  IsarCollection<Farm> get farms => this.collection();
}

const FarmSchema = CollectionSchema(
  name: r'Farm',
  id: 7630401844282329995,
  properties: {
    r'approvalStatus': PropertySchema(
      id: 0,
      name: r'approvalStatus',
      type: IsarType.byte,
      enumMap: _FarmapprovalStatusEnumValueMap,
    ),
    r'crops': PropertySchema(
      id: 1,
      name: r'crops',
      type: IsarType.byteList,
      enumMap: _FarmcropsEnumValueMap,
    ),
    r'farmerId': PropertySchema(
      id: 2,
      name: r'farmerId',
      type: IsarType.long,
    ),
    r'isActive': PropertySchema(
      id: 3,
      name: r'isActive',
      type: IsarType.bool,
    ),
    r'location': PropertySchema(
      id: 4,
      name: r'location',
      type: IsarType.string,
    ),
    r'name': PropertySchema(
      id: 5,
      name: r'name',
      type: IsarType.string,
    ),
    r'registeredAt': PropertySchema(
      id: 6,
      name: r'registeredAt',
      type: IsarType.dateTime,
    ),
    r'reviewNotes': PropertySchema(
      id: 7,
      name: r'reviewNotes',
      type: IsarType.string,
    ),
    r'reviewedAt': PropertySchema(
      id: 8,
      name: r'reviewedAt',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _farmEstimateSize,
  serialize: _farmSerialize,
  deserialize: _farmDeserialize,
  deserializeProp: _farmDeserializeProp,
  idName: r'id',
  indexes: {
    r'farmerId': IndexSchema(
      id: -2038338479119917631,
      name: r'farmerId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'farmerId',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    ),
    r'approvalStatus': IndexSchema(
      id: 3389767744649434790,
      name: r'approvalStatus',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'approvalStatus',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _farmGetId,
  getLinks: _farmGetLinks,
  attach: _farmAttach,
  version: '3.1.0+1',
);

int _farmEstimateSize(
  Farm object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.crops.length;
  {
    final value = object.location;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.name.length * 3;
  {
    final value = object.reviewNotes;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _farmSerialize(
  Farm object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeByte(offsets[0], object.approvalStatus.index);
  writer.writeByteList(offsets[1], object.crops.map((e) => e.index).toList());
  writer.writeLong(offsets[2], object.farmerId);
  writer.writeBool(offsets[3], object.isActive);
  writer.writeString(offsets[4], object.location);
  writer.writeString(offsets[5], object.name);
  writer.writeDateTime(offsets[6], object.registeredAt);
  writer.writeString(offsets[7], object.reviewNotes);
  writer.writeDateTime(offsets[8], object.reviewedAt);
}

Farm _farmDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Farm();
  object.approvalStatus =
      _FarmapprovalStatusValueEnumMap[reader.readByteOrNull(offsets[0])] ??
          ApprovalStatus.pending;
  object.crops = reader
          .readByteList(offsets[1])
          ?.map((e) => _FarmcropsValueEnumMap[e] ?? CropType.potato)
          .toList() ??
      [];
  object.farmerId = reader.readLong(offsets[2]);
  object.id = id;
  object.isActive = reader.readBool(offsets[3]);
  object.location = reader.readStringOrNull(offsets[4]);
  object.name = reader.readString(offsets[5]);
  object.registeredAt = reader.readDateTime(offsets[6]);
  object.reviewNotes = reader.readStringOrNull(offsets[7]);
  object.reviewedAt = reader.readDateTimeOrNull(offsets[8]);
  return object;
}

P _farmDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (_FarmapprovalStatusValueEnumMap[reader.readByteOrNull(offset)] ??
          ApprovalStatus.pending) as P;
    case 1:
      return (reader
              .readByteList(offset)
              ?.map((e) => _FarmcropsValueEnumMap[e] ?? CropType.potato)
              .toList() ??
          []) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readBool(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readDateTime(offset)) as P;
    case 7:
      return (reader.readStringOrNull(offset)) as P;
    case 8:
      return (reader.readDateTimeOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _FarmapprovalStatusEnumValueMap = {
  'pending': 0,
  'approved': 1,
  'declined': 2,
};
const _FarmapprovalStatusValueEnumMap = {
  0: ApprovalStatus.pending,
  1: ApprovalStatus.approved,
  2: ApprovalStatus.declined,
};
const _FarmcropsEnumValueMap = {
  'potato': 0,
  'onion': 1,
  'tomato': 2,
  'carrot': 3,
  'garlic': 4,
  'other': 5,
};
const _FarmcropsValueEnumMap = {
  0: CropType.potato,
  1: CropType.onion,
  2: CropType.tomato,
  3: CropType.carrot,
  4: CropType.garlic,
  5: CropType.other,
};

Id _farmGetId(Farm object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _farmGetLinks(Farm object) {
  return [];
}

void _farmAttach(IsarCollection<dynamic> col, Id id, Farm object) {
  object.id = id;
}

extension FarmQueryWhereSort on QueryBuilder<Farm, Farm, QWhere> {
  QueryBuilder<Farm, Farm, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<Farm, Farm, QAfterWhere> anyFarmerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'farmerId'),
      );
    });
  }

  QueryBuilder<Farm, Farm, QAfterWhere> anyApprovalStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'approvalStatus'),
      );
    });
  }
}

extension FarmQueryWhere on QueryBuilder<Farm, Farm, QWhereClause> {
  QueryBuilder<Farm, Farm, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<Farm, Farm, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Farm, Farm, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Farm, Farm, QAfterWhereClause> idBetween(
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

  QueryBuilder<Farm, Farm, QAfterWhereClause> farmerIdEqualTo(int farmerId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'farmerId',
        value: [farmerId],
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterWhereClause> farmerIdNotEqualTo(int farmerId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'farmerId',
              lower: [],
              upper: [farmerId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'farmerId',
              lower: [farmerId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'farmerId',
              lower: [farmerId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'farmerId',
              lower: [],
              upper: [farmerId],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<Farm, Farm, QAfterWhereClause> farmerIdGreaterThan(
    int farmerId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'farmerId',
        lower: [farmerId],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterWhereClause> farmerIdLessThan(
    int farmerId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'farmerId',
        lower: [],
        upper: [farmerId],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterWhereClause> farmerIdBetween(
    int lowerFarmerId,
    int upperFarmerId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'farmerId',
        lower: [lowerFarmerId],
        includeLower: includeLower,
        upper: [upperFarmerId],
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterWhereClause> approvalStatusEqualTo(
      ApprovalStatus approvalStatus) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'approvalStatus',
        value: [approvalStatus],
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterWhereClause> approvalStatusNotEqualTo(
      ApprovalStatus approvalStatus) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'approvalStatus',
              lower: [],
              upper: [approvalStatus],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'approvalStatus',
              lower: [approvalStatus],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'approvalStatus',
              lower: [approvalStatus],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'approvalStatus',
              lower: [],
              upper: [approvalStatus],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<Farm, Farm, QAfterWhereClause> approvalStatusGreaterThan(
    ApprovalStatus approvalStatus, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'approvalStatus',
        lower: [approvalStatus],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterWhereClause> approvalStatusLessThan(
    ApprovalStatus approvalStatus, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'approvalStatus',
        lower: [],
        upper: [approvalStatus],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterWhereClause> approvalStatusBetween(
    ApprovalStatus lowerApprovalStatus,
    ApprovalStatus upperApprovalStatus, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'approvalStatus',
        lower: [lowerApprovalStatus],
        includeLower: includeLower,
        upper: [upperApprovalStatus],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension FarmQueryFilter on QueryBuilder<Farm, Farm, QFilterCondition> {
  QueryBuilder<Farm, Farm, QAfterFilterCondition> approvalStatusEqualTo(
      ApprovalStatus value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'approvalStatus',
        value: value,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> approvalStatusGreaterThan(
    ApprovalStatus value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'approvalStatus',
        value: value,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> approvalStatusLessThan(
    ApprovalStatus value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'approvalStatus',
        value: value,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> approvalStatusBetween(
    ApprovalStatus lower,
    ApprovalStatus upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'approvalStatus',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> cropsElementEqualTo(
      CropType value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'crops',
        value: value,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> cropsElementGreaterThan(
    CropType value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'crops',
        value: value,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> cropsElementLessThan(
    CropType value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'crops',
        value: value,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> cropsElementBetween(
    CropType lower,
    CropType upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'crops',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> cropsLengthEqualTo(
      int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'crops',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> cropsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'crops',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> cropsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'crops',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> cropsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'crops',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> cropsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'crops',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> cropsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'crops',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> farmerIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'farmerId',
        value: value,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> farmerIdGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'farmerId',
        value: value,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> farmerIdLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'farmerId',
        value: value,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> farmerIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'farmerId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<Farm, Farm, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<Farm, Farm, QAfterFilterCondition> idBetween(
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

  QueryBuilder<Farm, Farm, QAfterFilterCondition> isActiveEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isActive',
        value: value,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> locationIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'location',
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> locationIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'location',
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> locationEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'location',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> locationGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'location',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> locationLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'location',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> locationBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'location',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> locationStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'location',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> locationEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'location',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> locationContains(String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'location',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> locationMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'location',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> locationIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'location',
        value: '',
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> locationIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'location',
        value: '',
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> nameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> nameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> nameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> nameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'name',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> nameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> nameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> nameContains(String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> nameMatches(String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'name',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> registeredAtEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'registeredAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> registeredAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'registeredAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> registeredAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'registeredAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> registeredAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'registeredAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewNotesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'reviewNotes',
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewNotesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'reviewNotes',
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewNotesEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'reviewNotes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewNotesGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'reviewNotes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewNotesLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'reviewNotes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewNotesBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'reviewNotes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewNotesStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'reviewNotes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewNotesEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'reviewNotes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewNotesContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'reviewNotes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewNotesMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'reviewNotes',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewNotesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'reviewNotes',
        value: '',
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewNotesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'reviewNotes',
        value: '',
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'reviewedAt',
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'reviewedAt',
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewedAtEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'reviewedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewedAtGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'reviewedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewedAtLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'reviewedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Farm, Farm, QAfterFilterCondition> reviewedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'reviewedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension FarmQueryObject on QueryBuilder<Farm, Farm, QFilterCondition> {}

extension FarmQueryLinks on QueryBuilder<Farm, Farm, QFilterCondition> {}

extension FarmQuerySortBy on QueryBuilder<Farm, Farm, QSortBy> {
  QueryBuilder<Farm, Farm, QAfterSortBy> sortByApprovalStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'approvalStatus', Sort.asc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> sortByApprovalStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'approvalStatus', Sort.desc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> sortByFarmerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'farmerId', Sort.asc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> sortByFarmerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'farmerId', Sort.desc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> sortByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> sortByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> sortByLocation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'location', Sort.asc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> sortByLocationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'location', Sort.desc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> sortByRegisteredAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'registeredAt', Sort.asc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> sortByRegisteredAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'registeredAt', Sort.desc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> sortByReviewNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewNotes', Sort.asc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> sortByReviewNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewNotes', Sort.desc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> sortByReviewedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewedAt', Sort.asc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> sortByReviewedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewedAt', Sort.desc);
    });
  }
}

extension FarmQuerySortThenBy on QueryBuilder<Farm, Farm, QSortThenBy> {
  QueryBuilder<Farm, Farm, QAfterSortBy> thenByApprovalStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'approvalStatus', Sort.asc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> thenByApprovalStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'approvalStatus', Sort.desc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> thenByFarmerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'farmerId', Sort.asc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> thenByFarmerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'farmerId', Sort.desc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> thenByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.asc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> thenByIsActiveDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isActive', Sort.desc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> thenByLocation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'location', Sort.asc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> thenByLocationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'location', Sort.desc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> thenByRegisteredAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'registeredAt', Sort.asc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> thenByRegisteredAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'registeredAt', Sort.desc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> thenByReviewNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewNotes', Sort.asc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> thenByReviewNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewNotes', Sort.desc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> thenByReviewedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewedAt', Sort.asc);
    });
  }

  QueryBuilder<Farm, Farm, QAfterSortBy> thenByReviewedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewedAt', Sort.desc);
    });
  }
}

extension FarmQueryWhereDistinct on QueryBuilder<Farm, Farm, QDistinct> {
  QueryBuilder<Farm, Farm, QDistinct> distinctByApprovalStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'approvalStatus');
    });
  }

  QueryBuilder<Farm, Farm, QDistinct> distinctByCrops() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'crops');
    });
  }

  QueryBuilder<Farm, Farm, QDistinct> distinctByFarmerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'farmerId');
    });
  }

  QueryBuilder<Farm, Farm, QDistinct> distinctByIsActive() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isActive');
    });
  }

  QueryBuilder<Farm, Farm, QDistinct> distinctByLocation(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'location', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Farm, Farm, QDistinct> distinctByName(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Farm, Farm, QDistinct> distinctByRegisteredAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'registeredAt');
    });
  }

  QueryBuilder<Farm, Farm, QDistinct> distinctByReviewNotes(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'reviewNotes', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Farm, Farm, QDistinct> distinctByReviewedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'reviewedAt');
    });
  }
}

extension FarmQueryProperty on QueryBuilder<Farm, Farm, QQueryProperty> {
  QueryBuilder<Farm, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Farm, ApprovalStatus, QQueryOperations>
      approvalStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'approvalStatus');
    });
  }

  QueryBuilder<Farm, List<CropType>, QQueryOperations> cropsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'crops');
    });
  }

  QueryBuilder<Farm, int, QQueryOperations> farmerIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'farmerId');
    });
  }

  QueryBuilder<Farm, bool, QQueryOperations> isActiveProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isActive');
    });
  }

  QueryBuilder<Farm, String?, QQueryOperations> locationProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'location');
    });
  }

  QueryBuilder<Farm, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<Farm, DateTime, QQueryOperations> registeredAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'registeredAt');
    });
  }

  QueryBuilder<Farm, String?, QQueryOperations> reviewNotesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'reviewNotes');
    });
  }

  QueryBuilder<Farm, DateTime?, QQueryOperations> reviewedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'reviewedAt');
    });
  }
}
