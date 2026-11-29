// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_video_clip.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetLocalVideoClipCollection on Isar {
  IsarCollection<LocalVideoClip> get localVideoClips => this.collection();
}

const LocalVideoClipSchema = CollectionSchema(
  name: r'LocalVideoClip',
  id: 2535379183786765942,
  properties: {
    r'bodyRegions': PropertySchema(
      id: 0,
      name: r'bodyRegions',
      type: IsarType.stringList,
    ),
    r'clipId': PropertySchema(id: 1, name: r'clipId', type: IsarType.string),
    r'createdAt': PropertySchema(
      id: 2,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'creatorId': PropertySchema(
      id: 3,
      name: r'creatorId',
      type: IsarType.string,
    ),
    r'creatorName': PropertySchema(
      id: 4,
      name: r'creatorName',
      type: IsarType.string,
    ),
    r'description': PropertySchema(
      id: 5,
      name: r'description',
      type: IsarType.string,
    ),
    r'durationSeconds': PropertySchema(
      id: 6,
      name: r'durationSeconds',
      type: IsarType.long,
    ),
    r'environment': PropertySchema(
      id: 7,
      name: r'environment',
      type: IsarType.string,
    ),
    r'isDownloaded': PropertySchema(
      id: 8,
      name: r'isDownloaded',
      type: IsarType.bool,
    ),
    r'rythm': PropertySchema(id: 9, name: r'rythm', type: IsarType.string),
    r'thumbnailPath': PropertySchema(
      id: 10,
      name: r'thumbnailPath',
      type: IsarType.string,
    ),
    r'title': PropertySchema(id: 11, name: r'title', type: IsarType.string),
    r'updatedAt': PropertySchema(
      id: 12,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
    r'videoPath': PropertySchema(
      id: 13,
      name: r'videoPath',
      type: IsarType.string,
    ),
    r'videoType': PropertySchema(
      id: 14,
      name: r'videoType',
      type: IsarType.string,
    ),
    r'visibility': PropertySchema(
      id: 15,
      name: r'visibility',
      type: IsarType.string,
    ),
  },

  estimateSize: _localVideoClipEstimateSize,
  serialize: _localVideoClipSerialize,
  deserialize: _localVideoClipDeserialize,
  deserializeProp: _localVideoClipDeserializeProp,
  idName: r'id',
  indexes: {
    r'clipId': IndexSchema(
      id: 6827096229217293612,
      name: r'clipId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'clipId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _localVideoClipGetId,
  getLinks: _localVideoClipGetLinks,
  attach: _localVideoClipAttach,
  version: '3.3.2',
);

int _localVideoClipEstimateSize(
  LocalVideoClip object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.bodyRegions.length * 3;
  {
    for (var i = 0; i < object.bodyRegions.length; i++) {
      final value = object.bodyRegions[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.clipId.length * 3;
  bytesCount += 3 + object.creatorId.length * 3;
  bytesCount += 3 + object.creatorName.length * 3;
  bytesCount += 3 + object.description.length * 3;
  bytesCount += 3 + object.environment.length * 3;
  bytesCount += 3 + object.rythm.length * 3;
  {
    final value = object.thumbnailPath;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.title.length * 3;
  bytesCount += 3 + object.videoPath.length * 3;
  bytesCount += 3 + object.videoType.length * 3;
  bytesCount += 3 + object.visibility.length * 3;
  return bytesCount;
}

void _localVideoClipSerialize(
  LocalVideoClip object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeStringList(offsets[0], object.bodyRegions);
  writer.writeString(offsets[1], object.clipId);
  writer.writeDateTime(offsets[2], object.createdAt);
  writer.writeString(offsets[3], object.creatorId);
  writer.writeString(offsets[4], object.creatorName);
  writer.writeString(offsets[5], object.description);
  writer.writeLong(offsets[6], object.durationSeconds);
  writer.writeString(offsets[7], object.environment);
  writer.writeBool(offsets[8], object.isDownloaded);
  writer.writeString(offsets[9], object.rythm);
  writer.writeString(offsets[10], object.thumbnailPath);
  writer.writeString(offsets[11], object.title);
  writer.writeDateTime(offsets[12], object.updatedAt);
  writer.writeString(offsets[13], object.videoPath);
  writer.writeString(offsets[14], object.videoType);
  writer.writeString(offsets[15], object.visibility);
}

LocalVideoClip _localVideoClipDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = LocalVideoClip();
  object.bodyRegions = reader.readStringList(offsets[0]) ?? [];
  object.clipId = reader.readString(offsets[1]);
  object.createdAt = reader.readDateTime(offsets[2]);
  object.creatorId = reader.readString(offsets[3]);
  object.creatorName = reader.readString(offsets[4]);
  object.description = reader.readString(offsets[5]);
  object.durationSeconds = reader.readLong(offsets[6]);
  object.environment = reader.readString(offsets[7]);
  object.id = id;
  object.isDownloaded = reader.readBool(offsets[8]);
  object.rythm = reader.readString(offsets[9]);
  object.thumbnailPath = reader.readStringOrNull(offsets[10]);
  object.title = reader.readString(offsets[11]);
  object.updatedAt = reader.readDateTime(offsets[12]);
  object.videoPath = reader.readString(offsets[13]);
  object.videoType = reader.readString(offsets[14]);
  object.visibility = reader.readString(offsets[15]);
  return object;
}

P _localVideoClipDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringList(offset) ?? []) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readDateTime(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readBool(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readStringOrNull(offset)) as P;
    case 11:
      return (reader.readString(offset)) as P;
    case 12:
      return (reader.readDateTime(offset)) as P;
    case 13:
      return (reader.readString(offset)) as P;
    case 14:
      return (reader.readString(offset)) as P;
    case 15:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _localVideoClipGetId(LocalVideoClip object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _localVideoClipGetLinks(LocalVideoClip object) {
  return [];
}

void _localVideoClipAttach(
  IsarCollection<dynamic> col,
  Id id,
  LocalVideoClip object,
) {
  object.id = id;
}

extension LocalVideoClipByIndex on IsarCollection<LocalVideoClip> {
  Future<LocalVideoClip?> getByClipId(String clipId) {
    return getByIndex(r'clipId', [clipId]);
  }

  LocalVideoClip? getByClipIdSync(String clipId) {
    return getByIndexSync(r'clipId', [clipId]);
  }

  Future<bool> deleteByClipId(String clipId) {
    return deleteByIndex(r'clipId', [clipId]);
  }

  bool deleteByClipIdSync(String clipId) {
    return deleteByIndexSync(r'clipId', [clipId]);
  }

  Future<List<LocalVideoClip?>> getAllByClipId(List<String> clipIdValues) {
    final values = clipIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'clipId', values);
  }

  List<LocalVideoClip?> getAllByClipIdSync(List<String> clipIdValues) {
    final values = clipIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'clipId', values);
  }

  Future<int> deleteAllByClipId(List<String> clipIdValues) {
    final values = clipIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'clipId', values);
  }

  int deleteAllByClipIdSync(List<String> clipIdValues) {
    final values = clipIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'clipId', values);
  }

  Future<Id> putByClipId(LocalVideoClip object) {
    return putByIndex(r'clipId', object);
  }

  Id putByClipIdSync(LocalVideoClip object, {bool saveLinks = true}) {
    return putByIndexSync(r'clipId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByClipId(List<LocalVideoClip> objects) {
    return putAllByIndex(r'clipId', objects);
  }

  List<Id> putAllByClipIdSync(
    List<LocalVideoClip> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'clipId', objects, saveLinks: saveLinks);
  }
}

extension LocalVideoClipQueryWhereSort
    on QueryBuilder<LocalVideoClip, LocalVideoClip, QWhere> {
  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension LocalVideoClipQueryWhere
    on QueryBuilder<LocalVideoClip, LocalVideoClip, QWhereClause> {
  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterWhereClause> idNotEqualTo(
    Id id,
  ) {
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

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterWhereClause> clipIdEqualTo(
    String clipId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'clipId', value: [clipId]),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterWhereClause>
  clipIdNotEqualTo(String clipId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'clipId',
                lower: [],
                upper: [clipId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'clipId',
                lower: [clipId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'clipId',
                lower: [clipId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'clipId',
                lower: [],
                upper: [clipId],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension LocalVideoClipQueryFilter
    on QueryBuilder<LocalVideoClip, LocalVideoClip, QFilterCondition> {
  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  bodyRegionsElementEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'bodyRegions',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  bodyRegionsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'bodyRegions',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  bodyRegionsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'bodyRegions',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  bodyRegionsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'bodyRegions',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  bodyRegionsElementStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'bodyRegions',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  bodyRegionsElementEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'bodyRegions',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  bodyRegionsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'bodyRegions',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  bodyRegionsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'bodyRegions',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  bodyRegionsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'bodyRegions', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  bodyRegionsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'bodyRegions', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  bodyRegionsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'bodyRegions', length, true, length, true);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  bodyRegionsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'bodyRegions', 0, true, 0, true);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  bodyRegionsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'bodyRegions', 0, false, 999999, true);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  bodyRegionsLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'bodyRegions', 0, true, length, include);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  bodyRegionsLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'bodyRegions', length, include, 999999, true);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  bodyRegionsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'bodyRegions',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  clipIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'clipId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  clipIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'clipId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  clipIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'clipId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  clipIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'clipId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  clipIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'clipId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  clipIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'clipId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  clipIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'clipId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  clipIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'clipId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  clipIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'clipId', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  clipIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'clipId', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  createdAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  createdAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'createdAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'creatorId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'creatorId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'creatorId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'creatorId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'creatorId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'creatorId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'creatorId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'creatorId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'creatorId', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'creatorId', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorNameEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'creatorName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'creatorName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'creatorName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'creatorName',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorNameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'creatorName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorNameEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'creatorName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'creatorName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'creatorName',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'creatorName', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  creatorNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'creatorName', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  descriptionEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'description',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  descriptionGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'description',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  descriptionLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'description',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  descriptionBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'description',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  descriptionStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'description',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  descriptionEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'description',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  descriptionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'description',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  descriptionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'description',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  descriptionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'description', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  descriptionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'description', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  durationSecondsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'durationSeconds', value: value),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  durationSecondsGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'durationSeconds',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  durationSecondsLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'durationSeconds',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  durationSecondsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'durationSeconds',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  environmentEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'environment',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  environmentGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'environment',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  environmentLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'environment',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  environmentBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'environment',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  environmentStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'environment',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  environmentEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'environment',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  environmentContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'environment',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  environmentMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'environment',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  environmentIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'environment', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  environmentIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'environment', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  isDownloadedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isDownloaded', value: value),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  rythmEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'rythm',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  rythmGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'rythm',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  rythmLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'rythm',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  rythmBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'rythm',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  rythmStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'rythm',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  rythmEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'rythm',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  rythmContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'rythm',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  rythmMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'rythm',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  rythmIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'rythm', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  rythmIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'rythm', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  thumbnailPathIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'thumbnailPath'),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  thumbnailPathIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'thumbnailPath'),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  thumbnailPathEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'thumbnailPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  thumbnailPathGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'thumbnailPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  thumbnailPathLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'thumbnailPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  thumbnailPathBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'thumbnailPath',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  thumbnailPathStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'thumbnailPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  thumbnailPathEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'thumbnailPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  thumbnailPathContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'thumbnailPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  thumbnailPathMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'thumbnailPath',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  thumbnailPathIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'thumbnailPath', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  thumbnailPathIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'thumbnailPath', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  titleEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  titleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  titleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  titleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'title',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  titleStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  titleEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  titleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  titleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'title',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  titleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'title', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  titleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'title', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  updatedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  updatedAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'updatedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoPathEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'videoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoPathGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'videoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoPathLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'videoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoPathBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'videoPath',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoPathStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'videoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoPathEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'videoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoPathContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'videoPath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoPathMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'videoPath',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoPathIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'videoPath', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoPathIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'videoPath', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoTypeEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'videoType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoTypeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'videoType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoTypeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'videoType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoTypeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'videoType',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoTypeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'videoType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoTypeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'videoType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'videoType',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoTypeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'videoType',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'videoType', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  videoTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'videoType', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  visibilityEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'visibility',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  visibilityGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'visibility',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  visibilityLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'visibility',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  visibilityBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'visibility',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  visibilityStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'visibility',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  visibilityEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'visibility',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  visibilityContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'visibility',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  visibilityMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'visibility',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  visibilityIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'visibility', value: ''),
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterFilterCondition>
  visibilityIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'visibility', value: ''),
      );
    });
  }
}

extension LocalVideoClipQueryObject
    on QueryBuilder<LocalVideoClip, LocalVideoClip, QFilterCondition> {}

extension LocalVideoClipQueryLinks
    on QueryBuilder<LocalVideoClip, LocalVideoClip, QFilterCondition> {}

extension LocalVideoClipQuerySortBy
    on QueryBuilder<LocalVideoClip, LocalVideoClip, QSortBy> {
  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> sortByClipId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'clipId', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByClipIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'clipId', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> sortByCreatorId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'creatorId', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByCreatorIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'creatorId', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByCreatorName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'creatorName', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByCreatorNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'creatorName', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByDurationSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationSeconds', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByDurationSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationSeconds', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByEnvironment() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'environment', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByEnvironmentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'environment', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByIsDownloaded() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isDownloaded', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByIsDownloadedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isDownloaded', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> sortByRythm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rythm', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> sortByRythmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rythm', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByThumbnailPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'thumbnailPath', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByThumbnailPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'thumbnailPath', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> sortByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> sortByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> sortByVideoPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'videoPath', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByVideoPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'videoPath', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> sortByVideoType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'videoType', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByVideoTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'videoType', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByVisibility() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'visibility', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  sortByVisibilityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'visibility', Sort.desc);
    });
  }
}

extension LocalVideoClipQuerySortThenBy
    on QueryBuilder<LocalVideoClip, LocalVideoClip, QSortThenBy> {
  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> thenByClipId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'clipId', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByClipIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'clipId', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> thenByCreatorId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'creatorId', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByCreatorIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'creatorId', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByCreatorName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'creatorName', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByCreatorNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'creatorName', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByDurationSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationSeconds', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByDurationSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationSeconds', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByEnvironment() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'environment', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByEnvironmentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'environment', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByIsDownloaded() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isDownloaded', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByIsDownloadedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isDownloaded', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> thenByRythm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rythm', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> thenByRythmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rythm', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByThumbnailPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'thumbnailPath', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByThumbnailPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'thumbnailPath', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> thenByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> thenByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> thenByVideoPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'videoPath', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByVideoPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'videoPath', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy> thenByVideoType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'videoType', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByVideoTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'videoType', Sort.desc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByVisibility() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'visibility', Sort.asc);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QAfterSortBy>
  thenByVisibilityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'visibility', Sort.desc);
    });
  }
}

extension LocalVideoClipQueryWhereDistinct
    on QueryBuilder<LocalVideoClip, LocalVideoClip, QDistinct> {
  QueryBuilder<LocalVideoClip, LocalVideoClip, QDistinct>
  distinctByBodyRegions() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'bodyRegions');
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QDistinct> distinctByClipId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'clipId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QDistinct>
  distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QDistinct> distinctByCreatorId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'creatorId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QDistinct>
  distinctByCreatorName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'creatorName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QDistinct>
  distinctByDescription({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'description', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QDistinct>
  distinctByDurationSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'durationSeconds');
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QDistinct>
  distinctByEnvironment({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'environment', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QDistinct>
  distinctByIsDownloaded() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isDownloaded');
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QDistinct> distinctByRythm({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rythm', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QDistinct>
  distinctByThumbnailPath({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'thumbnailPath',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QDistinct> distinctByTitle({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'title', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QDistinct>
  distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QDistinct> distinctByVideoPath({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'videoPath', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QDistinct> distinctByVideoType({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'videoType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<LocalVideoClip, LocalVideoClip, QDistinct> distinctByVisibility({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'visibility', caseSensitive: caseSensitive);
    });
  }
}

extension LocalVideoClipQueryProperty
    on QueryBuilder<LocalVideoClip, LocalVideoClip, QQueryProperty> {
  QueryBuilder<LocalVideoClip, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<LocalVideoClip, List<String>, QQueryOperations>
  bodyRegionsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'bodyRegions');
    });
  }

  QueryBuilder<LocalVideoClip, String, QQueryOperations> clipIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'clipId');
    });
  }

  QueryBuilder<LocalVideoClip, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<LocalVideoClip, String, QQueryOperations> creatorIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'creatorId');
    });
  }

  QueryBuilder<LocalVideoClip, String, QQueryOperations> creatorNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'creatorName');
    });
  }

  QueryBuilder<LocalVideoClip, String, QQueryOperations> descriptionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'description');
    });
  }

  QueryBuilder<LocalVideoClip, int, QQueryOperations>
  durationSecondsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'durationSeconds');
    });
  }

  QueryBuilder<LocalVideoClip, String, QQueryOperations> environmentProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'environment');
    });
  }

  QueryBuilder<LocalVideoClip, bool, QQueryOperations> isDownloadedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isDownloaded');
    });
  }

  QueryBuilder<LocalVideoClip, String, QQueryOperations> rythmProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rythm');
    });
  }

  QueryBuilder<LocalVideoClip, String?, QQueryOperations>
  thumbnailPathProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'thumbnailPath');
    });
  }

  QueryBuilder<LocalVideoClip, String, QQueryOperations> titleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'title');
    });
  }

  QueryBuilder<LocalVideoClip, DateTime, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<LocalVideoClip, String, QQueryOperations> videoPathProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'videoPath');
    });
  }

  QueryBuilder<LocalVideoClip, String, QQueryOperations> videoTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'videoType');
    });
  }

  QueryBuilder<LocalVideoClip, String, QQueryOperations> visibilityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'visibility');
    });
  }
}
