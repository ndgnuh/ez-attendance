// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $CourseTable extends Course with TableInfo<$CourseTable, CourseData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CourseTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _searchKeyMeta = const VerificationMeta(
    'searchKey',
  );
  @override
  late final GeneratedColumn<String> searchKey = GeneratedColumn<String>(
    'search_key',
    aliasedName,
    false,
    generatedAs: GeneratedAs(
      FunctionCallExpression("createSearchKey", [name, id]),
      true,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, searchKey];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'course';
  @override
  VerificationContext validateIntegrity(
    Insertable<CourseData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('search_key')) {
      context.handle(
        _searchKeyMeta,
        searchKey.isAcceptableOrUnknown(data['search_key']!, _searchKeyMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CourseData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CourseData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      searchKey:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}search_key'],
          )!,
    );
  }

  @override
  $CourseTable createAlias(String alias) {
    return $CourseTable(attachedDatabase, alias);
  }
}

class CourseData extends DataClass implements Insertable<CourseData> {
  final String id;
  final String name;

  /// generated search key
  final String searchKey;
  const CourseData({
    required this.id,
    required this.name,
    required this.searchKey,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  CourseCompanion toCompanion(bool nullToAbsent) {
    return CourseCompanion(id: Value(id), name: Value(name));
  }

  factory CourseData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CourseData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      searchKey: serializer.fromJson<String>(json['searchKey']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'searchKey': serializer.toJson<String>(searchKey),
    };
  }

  CourseData copyWith({String? id, String? name, String? searchKey}) =>
      CourseData(
        id: id ?? this.id,
        name: name ?? this.name,
        searchKey: searchKey ?? this.searchKey,
      );
  @override
  String toString() {
    return (StringBuffer('CourseData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('searchKey: $searchKey')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, searchKey);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CourseData &&
          other.id == this.id &&
          other.name == this.name &&
          other.searchKey == this.searchKey);
}

class CourseCompanion extends UpdateCompanion<CourseData> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> rowid;
  const CourseCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CourseCompanion.insert({
    required String id,
    required String name,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name);
  static Insertable<CourseData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CourseCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? rowid,
  }) {
    return CourseCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CourseCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PeriodTable extends Period with TableInfo<$PeriodTable, PeriodData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PeriodTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startHourMeta = const VerificationMeta(
    'startHour',
  );
  @override
  late final GeneratedColumn<int> startHour = GeneratedColumn<int>(
    'start_hour',
    aliasedName,
    false,
    check: () => ComparableExpr(startHour).isBetweenValues(0, 23),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startMinuteMeta = const VerificationMeta(
    'startMinute',
  );
  @override
  late final GeneratedColumn<int> startMinute = GeneratedColumn<int>(
    'start_minute',
    aliasedName,
    false,
    check: () => ComparableExpr(startMinute).isBetweenValues(0, 59),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endHourMeta = const VerificationMeta(
    'endHour',
  );
  @override
  late final GeneratedColumn<int> endHour = GeneratedColumn<int>(
    'end_hour',
    aliasedName,
    false,
    check: () => ComparableExpr(endHour).isBetweenValues(0, 23),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endMinuteMeta = const VerificationMeta(
    'endMinute',
  );
  @override
  late final GeneratedColumn<int> endMinute = GeneratedColumn<int>(
    'end_minute',
    aliasedName,
    false,
    check: () => ComparableExpr(endMinute).isBetweenValues(0, 59),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startHour,
    startMinute,
    endHour,
    endMinute,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'period';
  @override
  VerificationContext validateIntegrity(
    Insertable<PeriodData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('start_hour')) {
      context.handle(
        _startHourMeta,
        startHour.isAcceptableOrUnknown(data['start_hour']!, _startHourMeta),
      );
    } else if (isInserting) {
      context.missing(_startHourMeta);
    }
    if (data.containsKey('start_minute')) {
      context.handle(
        _startMinuteMeta,
        startMinute.isAcceptableOrUnknown(
          data['start_minute']!,
          _startMinuteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startMinuteMeta);
    }
    if (data.containsKey('end_hour')) {
      context.handle(
        _endHourMeta,
        endHour.isAcceptableOrUnknown(data['end_hour']!, _endHourMeta),
      );
    } else if (isInserting) {
      context.missing(_endHourMeta);
    }
    if (data.containsKey('end_minute')) {
      context.handle(
        _endMinuteMeta,
        endMinute.isAcceptableOrUnknown(data['end_minute']!, _endMinuteMeta),
      );
    } else if (isInserting) {
      context.missing(_endMinuteMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PeriodData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PeriodData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      startHour:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}start_hour'],
          )!,
      startMinute:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}start_minute'],
          )!,
      endHour:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}end_hour'],
          )!,
      endMinute:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}end_minute'],
          )!,
    );
  }

  @override
  $PeriodTable createAlias(String alias) {
    return $PeriodTable(attachedDatabase, alias);
  }
}

class PeriodData extends DataClass implements Insertable<PeriodData> {
  final int id;
  final int startHour;
  final int startMinute;
  final int endHour;
  final int endMinute;
  const PeriodData({
    required this.id,
    required this.startHour,
    required this.startMinute,
    required this.endHour,
    required this.endMinute,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['start_hour'] = Variable<int>(startHour);
    map['start_minute'] = Variable<int>(startMinute);
    map['end_hour'] = Variable<int>(endHour);
    map['end_minute'] = Variable<int>(endMinute);
    return map;
  }

  PeriodCompanion toCompanion(bool nullToAbsent) {
    return PeriodCompanion(
      id: Value(id),
      startHour: Value(startHour),
      startMinute: Value(startMinute),
      endHour: Value(endHour),
      endMinute: Value(endMinute),
    );
  }

  factory PeriodData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PeriodData(
      id: serializer.fromJson<int>(json['id']),
      startHour: serializer.fromJson<int>(json['startHour']),
      startMinute: serializer.fromJson<int>(json['startMinute']),
      endHour: serializer.fromJson<int>(json['endHour']),
      endMinute: serializer.fromJson<int>(json['endMinute']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startHour': serializer.toJson<int>(startHour),
      'startMinute': serializer.toJson<int>(startMinute),
      'endHour': serializer.toJson<int>(endHour),
      'endMinute': serializer.toJson<int>(endMinute),
    };
  }

  PeriodData copyWith({
    int? id,
    int? startHour,
    int? startMinute,
    int? endHour,
    int? endMinute,
  }) => PeriodData(
    id: id ?? this.id,
    startHour: startHour ?? this.startHour,
    startMinute: startMinute ?? this.startMinute,
    endHour: endHour ?? this.endHour,
    endMinute: endMinute ?? this.endMinute,
  );
  PeriodData copyWithCompanion(PeriodCompanion data) {
    return PeriodData(
      id: data.id.present ? data.id.value : this.id,
      startHour: data.startHour.present ? data.startHour.value : this.startHour,
      startMinute:
          data.startMinute.present ? data.startMinute.value : this.startMinute,
      endHour: data.endHour.present ? data.endHour.value : this.endHour,
      endMinute: data.endMinute.present ? data.endMinute.value : this.endMinute,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PeriodData(')
          ..write('id: $id, ')
          ..write('startHour: $startHour, ')
          ..write('startMinute: $startMinute, ')
          ..write('endHour: $endHour, ')
          ..write('endMinute: $endMinute')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, startHour, startMinute, endHour, endMinute);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PeriodData &&
          other.id == this.id &&
          other.startHour == this.startHour &&
          other.startMinute == this.startMinute &&
          other.endHour == this.endHour &&
          other.endMinute == this.endMinute);
}

class PeriodCompanion extends UpdateCompanion<PeriodData> {
  final Value<int> id;
  final Value<int> startHour;
  final Value<int> startMinute;
  final Value<int> endHour;
  final Value<int> endMinute;
  const PeriodCompanion({
    this.id = const Value.absent(),
    this.startHour = const Value.absent(),
    this.startMinute = const Value.absent(),
    this.endHour = const Value.absent(),
    this.endMinute = const Value.absent(),
  });
  PeriodCompanion.insert({
    this.id = const Value.absent(),
    required int startHour,
    required int startMinute,
    required int endHour,
    required int endMinute,
  }) : startHour = Value(startHour),
       startMinute = Value(startMinute),
       endHour = Value(endHour),
       endMinute = Value(endMinute);
  static Insertable<PeriodData> custom({
    Expression<int>? id,
    Expression<int>? startHour,
    Expression<int>? startMinute,
    Expression<int>? endHour,
    Expression<int>? endMinute,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startHour != null) 'start_hour': startHour,
      if (startMinute != null) 'start_minute': startMinute,
      if (endHour != null) 'end_hour': endHour,
      if (endMinute != null) 'end_minute': endMinute,
    });
  }

  PeriodCompanion copyWith({
    Value<int>? id,
    Value<int>? startHour,
    Value<int>? startMinute,
    Value<int>? endHour,
    Value<int>? endMinute,
  }) {
    return PeriodCompanion(
      id: id ?? this.id,
      startHour: startHour ?? this.startHour,
      startMinute: startMinute ?? this.startMinute,
      endHour: endHour ?? this.endHour,
      endMinute: endMinute ?? this.endMinute,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startHour.present) {
      map['start_hour'] = Variable<int>(startHour.value);
    }
    if (startMinute.present) {
      map['start_minute'] = Variable<int>(startMinute.value);
    }
    if (endHour.present) {
      map['end_hour'] = Variable<int>(endHour.value);
    }
    if (endMinute.present) {
      map['end_minute'] = Variable<int>(endMinute.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PeriodCompanion(')
          ..write('id: $id, ')
          ..write('startHour: $startHour, ')
          ..write('startMinute: $startMinute, ')
          ..write('endHour: $endHour, ')
          ..write('endMinute: $endMinute')
          ..write(')'))
        .toString();
  }
}

class $SemesterTable extends Semester
    with TableInfo<$SemesterTable, SemesterData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SemesterTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'semester';
  @override
  VerificationContext validateIntegrity(
    Insertable<SemesterData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SemesterData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SemesterData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
    );
  }

  @override
  $SemesterTable createAlias(String alias) {
    return $SemesterTable(attachedDatabase, alias);
  }
}

class SemesterData extends DataClass implements Insertable<SemesterData> {
  final int id;
  final String name;
  const SemesterData({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  SemesterCompanion toCompanion(bool nullToAbsent) {
    return SemesterCompanion(id: Value(id), name: Value(name));
  }

  factory SemesterData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SemesterData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  SemesterData copyWith({int? id, String? name}) =>
      SemesterData(id: id ?? this.id, name: name ?? this.name);
  SemesterData copyWithCompanion(SemesterCompanion data) {
    return SemesterData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SemesterData(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SemesterData && other.id == this.id && other.name == this.name);
}

class SemesterCompanion extends UpdateCompanion<SemesterData> {
  final Value<int> id;
  final Value<String> name;
  const SemesterCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  SemesterCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<SemesterData> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  SemesterCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return SemesterCompanion(id: id ?? this.id, name: name ?? this.name);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SemesterCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $CourseClassTable extends CourseClass
    with TableInfo<$CourseClassTable, CourseClassData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CourseClassTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _classCodeMeta = const VerificationMeta(
    'classCode',
  );
  @override
  late final GeneratedColumn<String> classCode = GeneratedColumn<String>(
    'class_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DayOfWeek?, int> dayOfWeek =
      GeneratedColumn<int>(
        'day_of_week',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<DayOfWeek?>($CourseClassTable.$converterdayOfWeekn);
  static const VerificationMeta _fromPeriodMeta = const VerificationMeta(
    'fromPeriod',
  );
  @override
  late final GeneratedColumn<int> fromPeriod = GeneratedColumn<int>(
    'from_period',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES period (id)',
    ),
  );
  static const VerificationMeta _toPeriodMeta = const VerificationMeta(
    'toPeriod',
  );
  @override
  late final GeneratedColumn<int> toPeriod = GeneratedColumn<int>(
    'to_period',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES period (id)',
    ),
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _courseIdMeta = const VerificationMeta(
    'courseId',
  );
  @override
  late final GeneratedColumn<String> courseId = GeneratedColumn<String>(
    'course_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES course (id) ON UPDATE CASCADE ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _semesterIdMeta = const VerificationMeta(
    'semesterId',
  );
  @override
  late final GeneratedColumn<int> semesterId = GeneratedColumn<int>(
    'semester_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES semester (id) ON UPDATE CASCADE ON DELETE RESTRICT',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    classCode,
    dayOfWeek,
    fromPeriod,
    toPeriod,
    location,
    courseId,
    semesterId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'course_class';
  @override
  VerificationContext validateIntegrity(
    Insertable<CourseClassData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('class_code')) {
      context.handle(
        _classCodeMeta,
        classCode.isAcceptableOrUnknown(data['class_code']!, _classCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_classCodeMeta);
    }
    if (data.containsKey('from_period')) {
      context.handle(
        _fromPeriodMeta,
        fromPeriod.isAcceptableOrUnknown(data['from_period']!, _fromPeriodMeta),
      );
    }
    if (data.containsKey('to_period')) {
      context.handle(
        _toPeriodMeta,
        toPeriod.isAcceptableOrUnknown(data['to_period']!, _toPeriodMeta),
      );
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    }
    if (data.containsKey('course_id')) {
      context.handle(
        _courseIdMeta,
        courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_courseIdMeta);
    }
    if (data.containsKey('semester_id')) {
      context.handle(
        _semesterIdMeta,
        semesterId.isAcceptableOrUnknown(data['semester_id']!, _semesterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_semesterIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CourseClassData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CourseClassData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      classCode:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}class_code'],
          )!,
      dayOfWeek: $CourseClassTable.$converterdayOfWeekn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}day_of_week'],
        ),
      ),
      fromPeriod: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}from_period'],
      ),
      toPeriod: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}to_period'],
      ),
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      ),
      courseId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}course_id'],
          )!,
      semesterId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}semester_id'],
          )!,
    );
  }

  @override
  $CourseClassTable createAlias(String alias) {
    return $CourseClassTable(attachedDatabase, alias);
  }

  static TypeConverter<DayOfWeek, int> $converterdayOfWeek =
      DayOfWeekConverter.instance;
  static TypeConverter<DayOfWeek?, int?> $converterdayOfWeekn =
      NullAwareTypeConverter.wrap($converterdayOfWeek);
}

class CourseClassData extends DataClass implements Insertable<CourseClassData> {
  final int id;
  final String classCode;
  final DayOfWeek? dayOfWeek;
  final int? fromPeriod;
  final int? toPeriod;
  final String? location;
  final String courseId;
  final int semesterId;
  const CourseClassData({
    required this.id,
    required this.classCode,
    this.dayOfWeek,
    this.fromPeriod,
    this.toPeriod,
    this.location,
    required this.courseId,
    required this.semesterId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['class_code'] = Variable<String>(classCode);
    if (!nullToAbsent || dayOfWeek != null) {
      map['day_of_week'] = Variable<int>(
        $CourseClassTable.$converterdayOfWeekn.toSql(dayOfWeek),
      );
    }
    if (!nullToAbsent || fromPeriod != null) {
      map['from_period'] = Variable<int>(fromPeriod);
    }
    if (!nullToAbsent || toPeriod != null) {
      map['to_period'] = Variable<int>(toPeriod);
    }
    if (!nullToAbsent || location != null) {
      map['location'] = Variable<String>(location);
    }
    map['course_id'] = Variable<String>(courseId);
    map['semester_id'] = Variable<int>(semesterId);
    return map;
  }

  CourseClassCompanion toCompanion(bool nullToAbsent) {
    return CourseClassCompanion(
      id: Value(id),
      classCode: Value(classCode),
      dayOfWeek:
          dayOfWeek == null && nullToAbsent
              ? const Value.absent()
              : Value(dayOfWeek),
      fromPeriod:
          fromPeriod == null && nullToAbsent
              ? const Value.absent()
              : Value(fromPeriod),
      toPeriod:
          toPeriod == null && nullToAbsent
              ? const Value.absent()
              : Value(toPeriod),
      location:
          location == null && nullToAbsent
              ? const Value.absent()
              : Value(location),
      courseId: Value(courseId),
      semesterId: Value(semesterId),
    );
  }

  factory CourseClassData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CourseClassData(
      id: serializer.fromJson<int>(json['id']),
      classCode: serializer.fromJson<String>(json['classCode']),
      dayOfWeek: serializer.fromJson<DayOfWeek?>(json['dayOfWeek']),
      fromPeriod: serializer.fromJson<int?>(json['fromPeriod']),
      toPeriod: serializer.fromJson<int?>(json['toPeriod']),
      location: serializer.fromJson<String?>(json['location']),
      courseId: serializer.fromJson<String>(json['courseId']),
      semesterId: serializer.fromJson<int>(json['semesterId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'classCode': serializer.toJson<String>(classCode),
      'dayOfWeek': serializer.toJson<DayOfWeek?>(dayOfWeek),
      'fromPeriod': serializer.toJson<int?>(fromPeriod),
      'toPeriod': serializer.toJson<int?>(toPeriod),
      'location': serializer.toJson<String?>(location),
      'courseId': serializer.toJson<String>(courseId),
      'semesterId': serializer.toJson<int>(semesterId),
    };
  }

  CourseClassData copyWith({
    int? id,
    String? classCode,
    Value<DayOfWeek?> dayOfWeek = const Value.absent(),
    Value<int?> fromPeriod = const Value.absent(),
    Value<int?> toPeriod = const Value.absent(),
    Value<String?> location = const Value.absent(),
    String? courseId,
    int? semesterId,
  }) => CourseClassData(
    id: id ?? this.id,
    classCode: classCode ?? this.classCode,
    dayOfWeek: dayOfWeek.present ? dayOfWeek.value : this.dayOfWeek,
    fromPeriod: fromPeriod.present ? fromPeriod.value : this.fromPeriod,
    toPeriod: toPeriod.present ? toPeriod.value : this.toPeriod,
    location: location.present ? location.value : this.location,
    courseId: courseId ?? this.courseId,
    semesterId: semesterId ?? this.semesterId,
  );
  CourseClassData copyWithCompanion(CourseClassCompanion data) {
    return CourseClassData(
      id: data.id.present ? data.id.value : this.id,
      classCode: data.classCode.present ? data.classCode.value : this.classCode,
      dayOfWeek: data.dayOfWeek.present ? data.dayOfWeek.value : this.dayOfWeek,
      fromPeriod:
          data.fromPeriod.present ? data.fromPeriod.value : this.fromPeriod,
      toPeriod: data.toPeriod.present ? data.toPeriod.value : this.toPeriod,
      location: data.location.present ? data.location.value : this.location,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      semesterId:
          data.semesterId.present ? data.semesterId.value : this.semesterId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CourseClassData(')
          ..write('id: $id, ')
          ..write('classCode: $classCode, ')
          ..write('dayOfWeek: $dayOfWeek, ')
          ..write('fromPeriod: $fromPeriod, ')
          ..write('toPeriod: $toPeriod, ')
          ..write('location: $location, ')
          ..write('courseId: $courseId, ')
          ..write('semesterId: $semesterId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    classCode,
    dayOfWeek,
    fromPeriod,
    toPeriod,
    location,
    courseId,
    semesterId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CourseClassData &&
          other.id == this.id &&
          other.classCode == this.classCode &&
          other.dayOfWeek == this.dayOfWeek &&
          other.fromPeriod == this.fromPeriod &&
          other.toPeriod == this.toPeriod &&
          other.location == this.location &&
          other.courseId == this.courseId &&
          other.semesterId == this.semesterId);
}

class CourseClassCompanion extends UpdateCompanion<CourseClassData> {
  final Value<int> id;
  final Value<String> classCode;
  final Value<DayOfWeek?> dayOfWeek;
  final Value<int?> fromPeriod;
  final Value<int?> toPeriod;
  final Value<String?> location;
  final Value<String> courseId;
  final Value<int> semesterId;
  const CourseClassCompanion({
    this.id = const Value.absent(),
    this.classCode = const Value.absent(),
    this.dayOfWeek = const Value.absent(),
    this.fromPeriod = const Value.absent(),
    this.toPeriod = const Value.absent(),
    this.location = const Value.absent(),
    this.courseId = const Value.absent(),
    this.semesterId = const Value.absent(),
  });
  CourseClassCompanion.insert({
    this.id = const Value.absent(),
    required String classCode,
    this.dayOfWeek = const Value.absent(),
    this.fromPeriod = const Value.absent(),
    this.toPeriod = const Value.absent(),
    this.location = const Value.absent(),
    required String courseId,
    required int semesterId,
  }) : classCode = Value(classCode),
       courseId = Value(courseId),
       semesterId = Value(semesterId);
  static Insertable<CourseClassData> custom({
    Expression<int>? id,
    Expression<String>? classCode,
    Expression<int>? dayOfWeek,
    Expression<int>? fromPeriod,
    Expression<int>? toPeriod,
    Expression<String>? location,
    Expression<String>? courseId,
    Expression<int>? semesterId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (classCode != null) 'class_code': classCode,
      if (dayOfWeek != null) 'day_of_week': dayOfWeek,
      if (fromPeriod != null) 'from_period': fromPeriod,
      if (toPeriod != null) 'to_period': toPeriod,
      if (location != null) 'location': location,
      if (courseId != null) 'course_id': courseId,
      if (semesterId != null) 'semester_id': semesterId,
    });
  }

  CourseClassCompanion copyWith({
    Value<int>? id,
    Value<String>? classCode,
    Value<DayOfWeek?>? dayOfWeek,
    Value<int?>? fromPeriod,
    Value<int?>? toPeriod,
    Value<String?>? location,
    Value<String>? courseId,
    Value<int>? semesterId,
  }) {
    return CourseClassCompanion(
      id: id ?? this.id,
      classCode: classCode ?? this.classCode,
      dayOfWeek: dayOfWeek ?? this.dayOfWeek,
      fromPeriod: fromPeriod ?? this.fromPeriod,
      toPeriod: toPeriod ?? this.toPeriod,
      location: location ?? this.location,
      courseId: courseId ?? this.courseId,
      semesterId: semesterId ?? this.semesterId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (classCode.present) {
      map['class_code'] = Variable<String>(classCode.value);
    }
    if (dayOfWeek.present) {
      map['day_of_week'] = Variable<int>(
        $CourseClassTable.$converterdayOfWeekn.toSql(dayOfWeek.value),
      );
    }
    if (fromPeriod.present) {
      map['from_period'] = Variable<int>(fromPeriod.value);
    }
    if (toPeriod.present) {
      map['to_period'] = Variable<int>(toPeriod.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<String>(courseId.value);
    }
    if (semesterId.present) {
      map['semester_id'] = Variable<int>(semesterId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CourseClassCompanion(')
          ..write('id: $id, ')
          ..write('classCode: $classCode, ')
          ..write('dayOfWeek: $dayOfWeek, ')
          ..write('fromPeriod: $fromPeriod, ')
          ..write('toPeriod: $toPeriod, ')
          ..write('location: $location, ')
          ..write('courseId: $courseId, ')
          ..write('semesterId: $semesterId')
          ..write(')'))
        .toString();
  }
}

class $SessionTable extends Session with TableInfo<$SessionTable, SessionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _courseClassIdMeta = const VerificationMeta(
    'courseClassId',
  );
  @override
  late final GeneratedColumn<int> courseClassId = GeneratedColumn<int>(
    'course_class_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES course_class (id) ON UPDATE CASCADE ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _startTimeMeta = const VerificationMeta(
    'startTime',
  );
  @override
  late final GeneratedColumn<DateTime> startTime = GeneratedColumn<DateTime>(
    'start_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endTimeMeta = const VerificationMeta(
    'endTime',
  );
  @override
  late final GeneratedColumn<DateTime> endTime = GeneratedColumn<DateTime>(
    'end_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ignoreAttendanceMeta = const VerificationMeta(
    'ignoreAttendance',
  );
  @override
  late final GeneratedColumn<bool> ignoreAttendance = GeneratedColumn<bool>(
    'ignore_attendance',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ignore_attendance" IN (0, 1))',
    ),
    clientDefault: () => false,
  );
  static const VerificationMeta _isHomeworkMeta = const VerificationMeta(
    'isHomework',
  );
  @override
  late final GeneratedColumn<bool> isHomework = GeneratedColumn<bool>(
    'is_homework',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_homework" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
    clientDefault: () => false,
  );
  static const VerificationMeta _progressNoteMeta = const VerificationMeta(
    'progressNote',
  );
  @override
  late final GeneratedColumn<String> progressNote = GeneratedColumn<String>(
    'progress_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(""),
    clientDefault: () => "",
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    courseClassId,
    startTime,
    endTime,
    ignoreAttendance,
    isHomework,
    progressNote,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'session';
  @override
  VerificationContext validateIntegrity(
    Insertable<SessionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('course_class_id')) {
      context.handle(
        _courseClassIdMeta,
        courseClassId.isAcceptableOrUnknown(
          data['course_class_id']!,
          _courseClassIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_courseClassIdMeta);
    }
    if (data.containsKey('start_time')) {
      context.handle(
        _startTimeMeta,
        startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(
        _endTimeMeta,
        endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_endTimeMeta);
    }
    if (data.containsKey('ignore_attendance')) {
      context.handle(
        _ignoreAttendanceMeta,
        ignoreAttendance.isAcceptableOrUnknown(
          data['ignore_attendance']!,
          _ignoreAttendanceMeta,
        ),
      );
    }
    if (data.containsKey('is_homework')) {
      context.handle(
        _isHomeworkMeta,
        isHomework.isAcceptableOrUnknown(data['is_homework']!, _isHomeworkMeta),
      );
    }
    if (data.containsKey('progress_note')) {
      context.handle(
        _progressNoteMeta,
        progressNote.isAcceptableOrUnknown(
          data['progress_note']!,
          _progressNoteMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SessionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      courseClassId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}course_class_id'],
          )!,
      startTime:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}start_time'],
          )!,
      endTime:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}end_time'],
          )!,
      ignoreAttendance:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}ignore_attendance'],
          )!,
      isHomework:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_homework'],
          )!,
      progressNote:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}progress_note'],
          )!,
    );
  }

  @override
  $SessionTable createAlias(String alias) {
    return $SessionTable(attachedDatabase, alias);
  }
}

class SessionData extends DataClass implements Insertable<SessionData> {
  final int id;
  final int courseClassId;
  final DateTime startTime;
  final DateTime endTime;
  final bool ignoreAttendance;
  final bool isHomework;
  final String progressNote;
  const SessionData({
    required this.id,
    required this.courseClassId,
    required this.startTime,
    required this.endTime,
    required this.ignoreAttendance,
    required this.isHomework,
    required this.progressNote,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['course_class_id'] = Variable<int>(courseClassId);
    map['start_time'] = Variable<DateTime>(startTime);
    map['end_time'] = Variable<DateTime>(endTime);
    map['ignore_attendance'] = Variable<bool>(ignoreAttendance);
    map['is_homework'] = Variable<bool>(isHomework);
    map['progress_note'] = Variable<String>(progressNote);
    return map;
  }

  SessionCompanion toCompanion(bool nullToAbsent) {
    return SessionCompanion(
      id: Value(id),
      courseClassId: Value(courseClassId),
      startTime: Value(startTime),
      endTime: Value(endTime),
      ignoreAttendance: Value(ignoreAttendance),
      isHomework: Value(isHomework),
      progressNote: Value(progressNote),
    );
  }

  factory SessionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionData(
      id: serializer.fromJson<int>(json['id']),
      courseClassId: serializer.fromJson<int>(json['courseClassId']),
      startTime: serializer.fromJson<DateTime>(json['startTime']),
      endTime: serializer.fromJson<DateTime>(json['endTime']),
      ignoreAttendance: serializer.fromJson<bool>(json['ignoreAttendance']),
      isHomework: serializer.fromJson<bool>(json['isHomework']),
      progressNote: serializer.fromJson<String>(json['progressNote']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'courseClassId': serializer.toJson<int>(courseClassId),
      'startTime': serializer.toJson<DateTime>(startTime),
      'endTime': serializer.toJson<DateTime>(endTime),
      'ignoreAttendance': serializer.toJson<bool>(ignoreAttendance),
      'isHomework': serializer.toJson<bool>(isHomework),
      'progressNote': serializer.toJson<String>(progressNote),
    };
  }

  SessionData copyWith({
    int? id,
    int? courseClassId,
    DateTime? startTime,
    DateTime? endTime,
    bool? ignoreAttendance,
    bool? isHomework,
    String? progressNote,
  }) => SessionData(
    id: id ?? this.id,
    courseClassId: courseClassId ?? this.courseClassId,
    startTime: startTime ?? this.startTime,
    endTime: endTime ?? this.endTime,
    ignoreAttendance: ignoreAttendance ?? this.ignoreAttendance,
    isHomework: isHomework ?? this.isHomework,
    progressNote: progressNote ?? this.progressNote,
  );
  SessionData copyWithCompanion(SessionCompanion data) {
    return SessionData(
      id: data.id.present ? data.id.value : this.id,
      courseClassId:
          data.courseClassId.present
              ? data.courseClassId.value
              : this.courseClassId,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      ignoreAttendance:
          data.ignoreAttendance.present
              ? data.ignoreAttendance.value
              : this.ignoreAttendance,
      isHomework:
          data.isHomework.present ? data.isHomework.value : this.isHomework,
      progressNote:
          data.progressNote.present
              ? data.progressNote.value
              : this.progressNote,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionData(')
          ..write('id: $id, ')
          ..write('courseClassId: $courseClassId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('ignoreAttendance: $ignoreAttendance, ')
          ..write('isHomework: $isHomework, ')
          ..write('progressNote: $progressNote')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    courseClassId,
    startTime,
    endTime,
    ignoreAttendance,
    isHomework,
    progressNote,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionData &&
          other.id == this.id &&
          other.courseClassId == this.courseClassId &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.ignoreAttendance == this.ignoreAttendance &&
          other.isHomework == this.isHomework &&
          other.progressNote == this.progressNote);
}

class SessionCompanion extends UpdateCompanion<SessionData> {
  final Value<int> id;
  final Value<int> courseClassId;
  final Value<DateTime> startTime;
  final Value<DateTime> endTime;
  final Value<bool> ignoreAttendance;
  final Value<bool> isHomework;
  final Value<String> progressNote;
  const SessionCompanion({
    this.id = const Value.absent(),
    this.courseClassId = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.ignoreAttendance = const Value.absent(),
    this.isHomework = const Value.absent(),
    this.progressNote = const Value.absent(),
  });
  SessionCompanion.insert({
    this.id = const Value.absent(),
    required int courseClassId,
    required DateTime startTime,
    required DateTime endTime,
    this.ignoreAttendance = const Value.absent(),
    this.isHomework = const Value.absent(),
    this.progressNote = const Value.absent(),
  }) : courseClassId = Value(courseClassId),
       startTime = Value(startTime),
       endTime = Value(endTime);
  static Insertable<SessionData> custom({
    Expression<int>? id,
    Expression<int>? courseClassId,
    Expression<DateTime>? startTime,
    Expression<DateTime>? endTime,
    Expression<bool>? ignoreAttendance,
    Expression<bool>? isHomework,
    Expression<String>? progressNote,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (courseClassId != null) 'course_class_id': courseClassId,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (ignoreAttendance != null) 'ignore_attendance': ignoreAttendance,
      if (isHomework != null) 'is_homework': isHomework,
      if (progressNote != null) 'progress_note': progressNote,
    });
  }

  SessionCompanion copyWith({
    Value<int>? id,
    Value<int>? courseClassId,
    Value<DateTime>? startTime,
    Value<DateTime>? endTime,
    Value<bool>? ignoreAttendance,
    Value<bool>? isHomework,
    Value<String>? progressNote,
  }) {
    return SessionCompanion(
      id: id ?? this.id,
      courseClassId: courseClassId ?? this.courseClassId,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      ignoreAttendance: ignoreAttendance ?? this.ignoreAttendance,
      isHomework: isHomework ?? this.isHomework,
      progressNote: progressNote ?? this.progressNote,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (courseClassId.present) {
      map['course_class_id'] = Variable<int>(courseClassId.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<DateTime>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<DateTime>(endTime.value);
    }
    if (ignoreAttendance.present) {
      map['ignore_attendance'] = Variable<bool>(ignoreAttendance.value);
    }
    if (isHomework.present) {
      map['is_homework'] = Variable<bool>(isHomework.value);
    }
    if (progressNote.present) {
      map['progress_note'] = Variable<String>(progressNote.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionCompanion(')
          ..write('id: $id, ')
          ..write('courseClassId: $courseClassId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('ignoreAttendance: $ignoreAttendance, ')
          ..write('isHomework: $isHomework, ')
          ..write('progressNote: $progressNote')
          ..write(')'))
        .toString();
  }
}

class $StudentTable extends Student with TableInfo<$StudentTable, StudentData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortKeyMeta = const VerificationMeta(
    'sortKey',
  );
  @override
  late final GeneratedColumn<String> sortKey = GeneratedColumn<String>(
    'sort_key',
    aliasedName,
    false,
    generatedAs: GeneratedAs(
      FunctionCallExpression("getFirstName", [name]),
      true,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _searchKeyMeta = const VerificationMeta(
    'searchKey',
  );
  @override
  late final GeneratedColumn<String> searchKey = GeneratedColumn<String>(
    'search_key',
    aliasedName,
    false,
    generatedAs: GeneratedAs(
      FunctionCallExpression("createSearchKey", [name, id]),
      true,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, email, name, sortKey, searchKey];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'student';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudentData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sort_key')) {
      context.handle(
        _sortKeyMeta,
        sortKey.isAcceptableOrUnknown(data['sort_key']!, _sortKeyMeta),
      );
    }
    if (data.containsKey('search_key')) {
      context.handle(
        _searchKeyMeta,
        searchKey.isAcceptableOrUnknown(data['search_key']!, _searchKeyMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudentData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}id'],
          )!,
      email:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}email'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      sortKey:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sort_key'],
          )!,
      searchKey:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}search_key'],
          )!,
    );
  }

  @override
  $StudentTable createAlias(String alias) {
    return $StudentTable(attachedDatabase, alias);
  }
}

class StudentData extends DataClass implements Insertable<StudentData> {
  final String id;
  final String email;
  final String name;
  final String sortKey;
  final String searchKey;
  const StudentData({
    required this.id,
    required this.email,
    required this.name,
    required this.sortKey,
    required this.searchKey,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['email'] = Variable<String>(email);
    map['name'] = Variable<String>(name);
    return map;
  }

  StudentCompanion toCompanion(bool nullToAbsent) {
    return StudentCompanion(
      id: Value(id),
      email: Value(email),
      name: Value(name),
    );
  }

  factory StudentData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentData(
      id: serializer.fromJson<String>(json['id']),
      email: serializer.fromJson<String>(json['email']),
      name: serializer.fromJson<String>(json['name']),
      sortKey: serializer.fromJson<String>(json['sortKey']),
      searchKey: serializer.fromJson<String>(json['searchKey']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'email': serializer.toJson<String>(email),
      'name': serializer.toJson<String>(name),
      'sortKey': serializer.toJson<String>(sortKey),
      'searchKey': serializer.toJson<String>(searchKey),
    };
  }

  StudentData copyWith({
    String? id,
    String? email,
    String? name,
    String? sortKey,
    String? searchKey,
  }) => StudentData(
    id: id ?? this.id,
    email: email ?? this.email,
    name: name ?? this.name,
    sortKey: sortKey ?? this.sortKey,
    searchKey: searchKey ?? this.searchKey,
  );
  @override
  String toString() {
    return (StringBuffer('StudentData(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('name: $name, ')
          ..write('sortKey: $sortKey, ')
          ..write('searchKey: $searchKey')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, email, name, sortKey, searchKey);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentData &&
          other.id == this.id &&
          other.email == this.email &&
          other.name == this.name &&
          other.sortKey == this.sortKey &&
          other.searchKey == this.searchKey);
}

class StudentCompanion extends UpdateCompanion<StudentData> {
  final Value<String> id;
  final Value<String> email;
  final Value<String> name;
  final Value<int> rowid;
  const StudentCompanion({
    this.id = const Value.absent(),
    this.email = const Value.absent(),
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StudentCompanion.insert({
    required String id,
    required String email,
    required String name,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       email = Value(email),
       name = Value(name);
  static Insertable<StudentData> custom({
    Expression<String>? id,
    Expression<String>? email,
    Expression<String>? name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (email != null) 'email': email,
      if (name != null) 'name': name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StudentCompanion copyWith({
    Value<String>? id,
    Value<String>? email,
    Value<String>? name,
    Value<int>? rowid,
  }) {
    return StudentCompanion(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentCompanion(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('name: $name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AttendanceTable extends Attendance
    with TableInfo<$AttendanceTable, AttendanceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttendanceTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<AttendanceStatus, String>
  attendanceStatus = GeneratedColumn<String>(
    'attendance_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<AttendanceStatus>(
    $AttendanceTable.$converterattendanceStatus,
  );
  static const VerificationMeta _numContributionsMeta = const VerificationMeta(
    'numContributions',
  );
  @override
  late final GeneratedColumn<int> numContributions = GeneratedColumn<int>(
    'num_contributions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<int> sessionId = GeneratedColumn<int>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES session (id) ON UPDATE CASCADE ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<String> studentId = GeneratedColumn<String>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES student (id) ON UPDATE CASCADE ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    attendanceStatus,
    numContributions,
    sessionId,
    studentId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attendance';
  @override
  VerificationContext validateIntegrity(
    Insertable<AttendanceData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('num_contributions')) {
      context.handle(
        _numContributionsMeta,
        numContributions.isAcceptableOrUnknown(
          data['num_contributions']!,
          _numContributionsMeta,
        ),
      );
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sessionId, studentId};
  @override
  AttendanceData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttendanceData(
      attendanceStatus: $AttendanceTable.$converterattendanceStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}attendance_status'],
        )!,
      ),
      numContributions:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}num_contributions'],
          )!,
      sessionId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}session_id'],
          )!,
      studentId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}student_id'],
          )!,
    );
  }

  @override
  $AttendanceTable createAlias(String alias) {
    return $AttendanceTable(attachedDatabase, alias);
  }

  static TypeConverter<AttendanceStatus, String> $converterattendanceStatus =
      const AttendanceConverter();
}

class AttendanceData extends DataClass implements Insertable<AttendanceData> {
  final AttendanceStatus attendanceStatus;
  final int numContributions;
  final int sessionId;
  final String studentId;
  const AttendanceData({
    required this.attendanceStatus,
    required this.numContributions,
    required this.sessionId,
    required this.studentId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['attendance_status'] = Variable<String>(
        $AttendanceTable.$converterattendanceStatus.toSql(attendanceStatus),
      );
    }
    map['num_contributions'] = Variable<int>(numContributions);
    map['session_id'] = Variable<int>(sessionId);
    map['student_id'] = Variable<String>(studentId);
    return map;
  }

  AttendanceCompanion toCompanion(bool nullToAbsent) {
    return AttendanceCompanion(
      attendanceStatus: Value(attendanceStatus),
      numContributions: Value(numContributions),
      sessionId: Value(sessionId),
      studentId: Value(studentId),
    );
  }

  factory AttendanceData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttendanceData(
      attendanceStatus: serializer.fromJson<AttendanceStatus>(
        json['attendanceStatus'],
      ),
      numContributions: serializer.fromJson<int>(json['numContributions']),
      sessionId: serializer.fromJson<int>(json['sessionId']),
      studentId: serializer.fromJson<String>(json['studentId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'attendanceStatus': serializer.toJson<AttendanceStatus>(attendanceStatus),
      'numContributions': serializer.toJson<int>(numContributions),
      'sessionId': serializer.toJson<int>(sessionId),
      'studentId': serializer.toJson<String>(studentId),
    };
  }

  AttendanceData copyWith({
    AttendanceStatus? attendanceStatus,
    int? numContributions,
    int? sessionId,
    String? studentId,
  }) => AttendanceData(
    attendanceStatus: attendanceStatus ?? this.attendanceStatus,
    numContributions: numContributions ?? this.numContributions,
    sessionId: sessionId ?? this.sessionId,
    studentId: studentId ?? this.studentId,
  );
  AttendanceData copyWithCompanion(AttendanceCompanion data) {
    return AttendanceData(
      attendanceStatus:
          data.attendanceStatus.present
              ? data.attendanceStatus.value
              : this.attendanceStatus,
      numContributions:
          data.numContributions.present
              ? data.numContributions.value
              : this.numContributions,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceData(')
          ..write('attendanceStatus: $attendanceStatus, ')
          ..write('numContributions: $numContributions, ')
          ..write('sessionId: $sessionId, ')
          ..write('studentId: $studentId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(attendanceStatus, numContributions, sessionId, studentId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttendanceData &&
          other.attendanceStatus == this.attendanceStatus &&
          other.numContributions == this.numContributions &&
          other.sessionId == this.sessionId &&
          other.studentId == this.studentId);
}

class AttendanceCompanion extends UpdateCompanion<AttendanceData> {
  final Value<AttendanceStatus> attendanceStatus;
  final Value<int> numContributions;
  final Value<int> sessionId;
  final Value<String> studentId;
  final Value<int> rowid;
  const AttendanceCompanion({
    this.attendanceStatus = const Value.absent(),
    this.numContributions = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.studentId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttendanceCompanion.insert({
    required AttendanceStatus attendanceStatus,
    this.numContributions = const Value.absent(),
    required int sessionId,
    required String studentId,
    this.rowid = const Value.absent(),
  }) : attendanceStatus = Value(attendanceStatus),
       sessionId = Value(sessionId),
       studentId = Value(studentId);
  static Insertable<AttendanceData> custom({
    Expression<String>? attendanceStatus,
    Expression<int>? numContributions,
    Expression<int>? sessionId,
    Expression<String>? studentId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (attendanceStatus != null) 'attendance_status': attendanceStatus,
      if (numContributions != null) 'num_contributions': numContributions,
      if (sessionId != null) 'session_id': sessionId,
      if (studentId != null) 'student_id': studentId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttendanceCompanion copyWith({
    Value<AttendanceStatus>? attendanceStatus,
    Value<int>? numContributions,
    Value<int>? sessionId,
    Value<String>? studentId,
    Value<int>? rowid,
  }) {
    return AttendanceCompanion(
      attendanceStatus: attendanceStatus ?? this.attendanceStatus,
      numContributions: numContributions ?? this.numContributions,
      sessionId: sessionId ?? this.sessionId,
      studentId: studentId ?? this.studentId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (attendanceStatus.present) {
      map['attendance_status'] = Variable<String>(
        $AttendanceTable.$converterattendanceStatus.toSql(
          attendanceStatus.value,
        ),
      );
    }
    if (numContributions.present) {
      map['num_contributions'] = Variable<int>(numContributions.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<int>(sessionId.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceCompanion(')
          ..write('attendanceStatus: $attendanceStatus, ')
          ..write('numContributions: $numContributions, ')
          ..write('sessionId: $sessionId, ')
          ..write('studentId: $studentId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RegistrationTable extends Registration
    with TableInfo<$RegistrationTable, RegistrationData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RegistrationTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _courseClassIdMeta = const VerificationMeta(
    'courseClassId',
  );
  @override
  late final GeneratedColumn<int> courseClassId = GeneratedColumn<int>(
    'course_class_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES course_class (id) ON UPDATE CASCADE ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<String> studentId = GeneratedColumn<String>(
    'student_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES student (id) ON UPDATE CASCADE ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [courseClassId, studentId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'registration';
  @override
  VerificationContext validateIntegrity(
    Insertable<RegistrationData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('course_class_id')) {
      context.handle(
        _courseClassIdMeta,
        courseClassId.isAcceptableOrUnknown(
          data['course_class_id']!,
          _courseClassIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_courseClassIdMeta);
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {courseClassId, studentId};
  @override
  RegistrationData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RegistrationData(
      courseClassId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}course_class_id'],
          )!,
      studentId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}student_id'],
          )!,
    );
  }

  @override
  $RegistrationTable createAlias(String alias) {
    return $RegistrationTable(attachedDatabase, alias);
  }
}

class RegistrationData extends DataClass
    implements Insertable<RegistrationData> {
  final int courseClassId;
  final String studentId;
  const RegistrationData({
    required this.courseClassId,
    required this.studentId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['course_class_id'] = Variable<int>(courseClassId);
    map['student_id'] = Variable<String>(studentId);
    return map;
  }

  RegistrationCompanion toCompanion(bool nullToAbsent) {
    return RegistrationCompanion(
      courseClassId: Value(courseClassId),
      studentId: Value(studentId),
    );
  }

  factory RegistrationData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RegistrationData(
      courseClassId: serializer.fromJson<int>(json['courseClassId']),
      studentId: serializer.fromJson<String>(json['studentId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'courseClassId': serializer.toJson<int>(courseClassId),
      'studentId': serializer.toJson<String>(studentId),
    };
  }

  RegistrationData copyWith({int? courseClassId, String? studentId}) =>
      RegistrationData(
        courseClassId: courseClassId ?? this.courseClassId,
        studentId: studentId ?? this.studentId,
      );
  RegistrationData copyWithCompanion(RegistrationCompanion data) {
    return RegistrationData(
      courseClassId:
          data.courseClassId.present
              ? data.courseClassId.value
              : this.courseClassId,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RegistrationData(')
          ..write('courseClassId: $courseClassId, ')
          ..write('studentId: $studentId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(courseClassId, studentId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RegistrationData &&
          other.courseClassId == this.courseClassId &&
          other.studentId == this.studentId);
}

class RegistrationCompanion extends UpdateCompanion<RegistrationData> {
  final Value<int> courseClassId;
  final Value<String> studentId;
  final Value<int> rowid;
  const RegistrationCompanion({
    this.courseClassId = const Value.absent(),
    this.studentId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RegistrationCompanion.insert({
    required int courseClassId,
    required String studentId,
    this.rowid = const Value.absent(),
  }) : courseClassId = Value(courseClassId),
       studentId = Value(studentId);
  static Insertable<RegistrationData> custom({
    Expression<int>? courseClassId,
    Expression<String>? studentId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (courseClassId != null) 'course_class_id': courseClassId,
      if (studentId != null) 'student_id': studentId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RegistrationCompanion copyWith({
    Value<int>? courseClassId,
    Value<String>? studentId,
    Value<int>? rowid,
  }) {
    return RegistrationCompanion(
      courseClassId: courseClassId ?? this.courseClassId,
      studentId: studentId ?? this.studentId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (courseClassId.present) {
      map['course_class_id'] = Variable<int>(courseClassId.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RegistrationCompanion(')
          ..write('courseClassId: $courseClassId, ')
          ..write('studentId: $studentId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CourseTable course = $CourseTable(this);
  late final $PeriodTable period = $PeriodTable(this);
  late final $SemesterTable semester = $SemesterTable(this);
  late final $CourseClassTable courseClass = $CourseClassTable(this);
  late final $SessionTable session = $SessionTable(this);
  late final $StudentTable student = $StudentTable(this);
  late final $AttendanceTable attendance = $AttendanceTable(this);
  late final $RegistrationTable registration = $RegistrationTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    course,
    period,
    semester,
    courseClass,
    session,
    student,
    attendance,
    registration,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'course',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [TableUpdate('course_class', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'semester',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [TableUpdate('course_class', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'course_class',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('session', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'course_class',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [TableUpdate('session', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'session',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('attendance', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'session',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [TableUpdate('attendance', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'student',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('attendance', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'student',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [TableUpdate('attendance', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'course_class',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('registration', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'course_class',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [TableUpdate('registration', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'student',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('registration', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'student',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [TableUpdate('registration', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$CourseTableCreateCompanionBuilder =
    CourseCompanion Function({
      required String id,
      required String name,
      Value<int> rowid,
    });
typedef $$CourseTableUpdateCompanionBuilder =
    CourseCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> rowid,
    });

final class $$CourseTableReferences
    extends BaseReferences<_$AppDatabase, $CourseTable, CourseData> {
  $$CourseTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CourseClassTable, List<CourseClassData>>
  _courseClassRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.courseClass,
    aliasName: 'course__id__course_class__course_id',
  );

  $$CourseClassTableProcessedTableManager get courseClassRefs {
    final manager = $$CourseClassTableTableManager(
      $_db,
      $_db.courseClass,
    ).filter((f) => f.courseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_courseClassRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CourseTableFilterComposer
    extends Composer<_$AppDatabase, $CourseTable> {
  $$CourseTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchKey => $composableBuilder(
    column: $table.searchKey,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> courseClassRefs(
    Expression<bool> Function($$CourseClassTableFilterComposer f) f,
  ) {
    final $$CourseClassTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseClass,
      getReferencedColumn: (t) => t.courseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseClassTableFilterComposer(
            $db: $db,
            $table: $db.courseClass,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CourseTableOrderingComposer
    extends Composer<_$AppDatabase, $CourseTable> {
  $$CourseTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchKey => $composableBuilder(
    column: $table.searchKey,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CourseTableAnnotationComposer
    extends Composer<_$AppDatabase, $CourseTable> {
  $$CourseTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get searchKey =>
      $composableBuilder(column: $table.searchKey, builder: (column) => column);

  Expression<T> courseClassRefs<T extends Object>(
    Expression<T> Function($$CourseClassTableAnnotationComposer a) f,
  ) {
    final $$CourseClassTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseClass,
      getReferencedColumn: (t) => t.courseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseClassTableAnnotationComposer(
            $db: $db,
            $table: $db.courseClass,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CourseTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CourseTable,
          CourseData,
          $$CourseTableFilterComposer,
          $$CourseTableOrderingComposer,
          $$CourseTableAnnotationComposer,
          $$CourseTableCreateCompanionBuilder,
          $$CourseTableUpdateCompanionBuilder,
          (CourseData, $$CourseTableReferences),
          CourseData,
          PrefetchHooks Function({bool courseClassRefs})
        > {
  $$CourseTableTableManager(_$AppDatabase db, $CourseTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$CourseTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$CourseTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$CourseTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CourseCompanion(id: id, name: name, rowid: rowid),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<int> rowid = const Value.absent(),
              }) => CourseCompanion.insert(id: id, name: name, rowid: rowid),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$CourseTable, CourseData>(table),
                          $$CourseTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({courseClassRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (courseClassRefs) db.courseClass],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (courseClassRefs)
                    await $_getPrefetchedDataByColumns<
                      CourseData,
                      $CourseTable,
                      CourseClassData,
                      $CourseClassTable
                    >(
                      currentTable: table,
                      referencedTable: $$CourseTableReferences
                          ._courseClassRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$CourseTableReferences(
                                db,
                                table,
                                p0,
                              ).courseClassRefs,
                      currentColumn: 'id',
                      referencedColumn: 'course_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CourseTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CourseTable,
      CourseData,
      $$CourseTableFilterComposer,
      $$CourseTableOrderingComposer,
      $$CourseTableAnnotationComposer,
      $$CourseTableCreateCompanionBuilder,
      $$CourseTableUpdateCompanionBuilder,
      (CourseData, $$CourseTableReferences),
      CourseData,
      PrefetchHooks Function({bool courseClassRefs})
    >;
typedef $$PeriodTableCreateCompanionBuilder =
    PeriodCompanion Function({
      Value<int> id,
      required int startHour,
      required int startMinute,
      required int endHour,
      required int endMinute,
    });
typedef $$PeriodTableUpdateCompanionBuilder =
    PeriodCompanion Function({
      Value<int> id,
      Value<int> startHour,
      Value<int> startMinute,
      Value<int> endHour,
      Value<int> endMinute,
    });

class $$PeriodTableFilterComposer
    extends Composer<_$AppDatabase, $PeriodTable> {
  $$PeriodTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startHour => $composableBuilder(
    column: $table.startHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startMinute => $composableBuilder(
    column: $table.startMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endHour => $composableBuilder(
    column: $table.endHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endMinute => $composableBuilder(
    column: $table.endMinute,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PeriodTableOrderingComposer
    extends Composer<_$AppDatabase, $PeriodTable> {
  $$PeriodTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startHour => $composableBuilder(
    column: $table.startHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startMinute => $composableBuilder(
    column: $table.startMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endHour => $composableBuilder(
    column: $table.endHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endMinute => $composableBuilder(
    column: $table.endMinute,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PeriodTableAnnotationComposer
    extends Composer<_$AppDatabase, $PeriodTable> {
  $$PeriodTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get startHour =>
      $composableBuilder(column: $table.startHour, builder: (column) => column);

  GeneratedColumn<int> get startMinute => $composableBuilder(
    column: $table.startMinute,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endHour =>
      $composableBuilder(column: $table.endHour, builder: (column) => column);

  GeneratedColumn<int> get endMinute =>
      $composableBuilder(column: $table.endMinute, builder: (column) => column);
}

class $$PeriodTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PeriodTable,
          PeriodData,
          $$PeriodTableFilterComposer,
          $$PeriodTableOrderingComposer,
          $$PeriodTableAnnotationComposer,
          $$PeriodTableCreateCompanionBuilder,
          $$PeriodTableUpdateCompanionBuilder,
          (PeriodData, BaseReferences<_$AppDatabase, $PeriodTable, PeriodData>),
          PeriodData,
          PrefetchHooks Function()
        > {
  $$PeriodTableTableManager(_$AppDatabase db, $PeriodTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$PeriodTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$PeriodTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$PeriodTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> startHour = const Value.absent(),
                Value<int> startMinute = const Value.absent(),
                Value<int> endHour = const Value.absent(),
                Value<int> endMinute = const Value.absent(),
              }) => PeriodCompanion(
                id: id,
                startHour: startHour,
                startMinute: startMinute,
                endHour: endHour,
                endMinute: endMinute,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int startHour,
                required int startMinute,
                required int endHour,
                required int endMinute,
              }) => PeriodCompanion.insert(
                id: id,
                startHour: startHour,
                startMinute: startMinute,
                endHour: endHour,
                endMinute: endMinute,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$PeriodTable, PeriodData>(table),
                          BaseReferences<
                            _$AppDatabase,
                            $PeriodTable,
                            PeriodData
                          >(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PeriodTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PeriodTable,
      PeriodData,
      $$PeriodTableFilterComposer,
      $$PeriodTableOrderingComposer,
      $$PeriodTableAnnotationComposer,
      $$PeriodTableCreateCompanionBuilder,
      $$PeriodTableUpdateCompanionBuilder,
      (PeriodData, BaseReferences<_$AppDatabase, $PeriodTable, PeriodData>),
      PeriodData,
      PrefetchHooks Function()
    >;
typedef $$SemesterTableCreateCompanionBuilder =
    SemesterCompanion Function({Value<int> id, required String name});
typedef $$SemesterTableUpdateCompanionBuilder =
    SemesterCompanion Function({Value<int> id, Value<String> name});

final class $$SemesterTableReferences
    extends BaseReferences<_$AppDatabase, $SemesterTable, SemesterData> {
  $$SemesterTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CourseClassTable, List<CourseClassData>>
  _courseClassRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.courseClass,
    aliasName: 'semester__id__course_class__semester_id',
  );

  $$CourseClassTableProcessedTableManager get courseClassRefs {
    final manager = $$CourseClassTableTableManager(
      $_db,
      $_db.courseClass,
    ).filter((f) => f.semesterId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_courseClassRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SemesterTableFilterComposer
    extends Composer<_$AppDatabase, $SemesterTable> {
  $$SemesterTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> courseClassRefs(
    Expression<bool> Function($$CourseClassTableFilterComposer f) f,
  ) {
    final $$CourseClassTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseClass,
      getReferencedColumn: (t) => t.semesterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseClassTableFilterComposer(
            $db: $db,
            $table: $db.courseClass,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SemesterTableOrderingComposer
    extends Composer<_$AppDatabase, $SemesterTable> {
  $$SemesterTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SemesterTableAnnotationComposer
    extends Composer<_$AppDatabase, $SemesterTable> {
  $$SemesterTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  Expression<T> courseClassRefs<T extends Object>(
    Expression<T> Function($$CourseClassTableAnnotationComposer a) f,
  ) {
    final $$CourseClassTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseClass,
      getReferencedColumn: (t) => t.semesterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseClassTableAnnotationComposer(
            $db: $db,
            $table: $db.courseClass,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SemesterTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SemesterTable,
          SemesterData,
          $$SemesterTableFilterComposer,
          $$SemesterTableOrderingComposer,
          $$SemesterTableAnnotationComposer,
          $$SemesterTableCreateCompanionBuilder,
          $$SemesterTableUpdateCompanionBuilder,
          (SemesterData, $$SemesterTableReferences),
          SemesterData,
          PrefetchHooks Function({bool courseClassRefs})
        > {
  $$SemesterTableTableManager(_$AppDatabase db, $SemesterTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$SemesterTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$SemesterTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$SemesterTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
              }) => SemesterCompanion(id: id, name: name),
          createCompanionCallback:
              ({Value<int> id = const Value.absent(), required String name}) =>
                  SemesterCompanion.insert(id: id, name: name),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$SemesterTable, SemesterData>(table),
                          $$SemesterTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({courseClassRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (courseClassRefs) db.courseClass],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (courseClassRefs)
                    await $_getPrefetchedDataByColumns<
                      SemesterData,
                      $SemesterTable,
                      CourseClassData,
                      $CourseClassTable
                    >(
                      currentTable: table,
                      referencedTable: $$SemesterTableReferences
                          ._courseClassRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$SemesterTableReferences(
                                db,
                                table,
                                p0,
                              ).courseClassRefs,
                      currentColumn: 'id',
                      referencedColumn: 'semester_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SemesterTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SemesterTable,
      SemesterData,
      $$SemesterTableFilterComposer,
      $$SemesterTableOrderingComposer,
      $$SemesterTableAnnotationComposer,
      $$SemesterTableCreateCompanionBuilder,
      $$SemesterTableUpdateCompanionBuilder,
      (SemesterData, $$SemesterTableReferences),
      SemesterData,
      PrefetchHooks Function({bool courseClassRefs})
    >;
typedef $$CourseClassTableCreateCompanionBuilder =
    CourseClassCompanion Function({
      Value<int> id,
      required String classCode,
      Value<DayOfWeek?> dayOfWeek,
      Value<int?> fromPeriod,
      Value<int?> toPeriod,
      Value<String?> location,
      required String courseId,
      required int semesterId,
    });
typedef $$CourseClassTableUpdateCompanionBuilder =
    CourseClassCompanion Function({
      Value<int> id,
      Value<String> classCode,
      Value<DayOfWeek?> dayOfWeek,
      Value<int?> fromPeriod,
      Value<int?> toPeriod,
      Value<String?> location,
      Value<String> courseId,
      Value<int> semesterId,
    });

final class $$CourseClassTableReferences
    extends BaseReferences<_$AppDatabase, $CourseClassTable, CourseClassData> {
  $$CourseClassTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PeriodTable _fromPeriodTable(_$AppDatabase db) =>
      db.period.createAlias('course_class__from_period__period__id');

  $$PeriodTableProcessedTableManager? get fromPeriod {
    final $_column = $_itemColumn<int>('from_period');
    if ($_column == null) return null;
    final manager = $$PeriodTableTableManager(
      $_db,
      $_db.period,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_fromPeriodTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PeriodTable _toPeriodTable(_$AppDatabase db) =>
      db.period.createAlias('course_class__to_period__period__id');

  $$PeriodTableProcessedTableManager? get toPeriod {
    final $_column = $_itemColumn<int>('to_period');
    if ($_column == null) return null;
    final manager = $$PeriodTableTableManager(
      $_db,
      $_db.period,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_toPeriodTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CourseTable _courseIdTable(_$AppDatabase db) =>
      db.course.createAlias('course_class__course_id__course__id');

  $$CourseTableProcessedTableManager get courseId {
    final $_column = $_itemColumn<String>('course_id')!;

    final manager = $$CourseTableTableManager(
      $_db,
      $_db.course,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_courseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SemesterTable _semesterIdTable(_$AppDatabase db) =>
      db.semester.createAlias('course_class__semester_id__semester__id');

  $$SemesterTableProcessedTableManager get semesterId {
    final $_column = $_itemColumn<int>('semester_id')!;

    final manager = $$SemesterTableTableManager(
      $_db,
      $_db.semester,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_semesterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SessionTable, List<SessionData>>
  _sessionRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.session,
    aliasName: 'course_class__id__session__course_class_id',
  );

  $$SessionTableProcessedTableManager get sessionRefs {
    final manager = $$SessionTableTableManager(
      $_db,
      $_db.session,
    ).filter((f) => f.courseClassId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RegistrationTable, List<RegistrationData>>
  _registrationRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.registration,
    aliasName: 'course_class__id__registration__course_class_id',
  );

  $$RegistrationTableProcessedTableManager get registrationRefs {
    final manager = $$RegistrationTableTableManager(
      $_db,
      $_db.registration,
    ).filter((f) => f.courseClassId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_registrationRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CourseClassTableFilterComposer
    extends Composer<_$AppDatabase, $CourseClassTable> {
  $$CourseClassTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get classCode => $composableBuilder(
    column: $table.classCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DayOfWeek?, DayOfWeek, int> get dayOfWeek =>
      $composableBuilder(
        column: $table.dayOfWeek,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  $$PeriodTableFilterComposer get fromPeriod {
    final $$PeriodTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fromPeriod,
      referencedTable: $db.period,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PeriodTableFilterComposer(
            $db: $db,
            $table: $db.period,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PeriodTableFilterComposer get toPeriod {
    final $$PeriodTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.toPeriod,
      referencedTable: $db.period,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PeriodTableFilterComposer(
            $db: $db,
            $table: $db.period,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CourseTableFilterComposer get courseId {
    final $$CourseTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.course,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseTableFilterComposer(
            $db: $db,
            $table: $db.course,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SemesterTableFilterComposer get semesterId {
    final $$SemesterTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.semesterId,
      referencedTable: $db.semester,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SemesterTableFilterComposer(
            $db: $db,
            $table: $db.semester,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> sessionRefs(
    Expression<bool> Function($$SessionTableFilterComposer f) f,
  ) {
    final $$SessionTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.session,
      getReferencedColumn: (t) => t.courseClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionTableFilterComposer(
            $db: $db,
            $table: $db.session,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> registrationRefs(
    Expression<bool> Function($$RegistrationTableFilterComposer f) f,
  ) {
    final $$RegistrationTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.registration,
      getReferencedColumn: (t) => t.courseClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RegistrationTableFilterComposer(
            $db: $db,
            $table: $db.registration,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CourseClassTableOrderingComposer
    extends Composer<_$AppDatabase, $CourseClassTable> {
  $$CourseClassTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get classCode => $composableBuilder(
    column: $table.classCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayOfWeek => $composableBuilder(
    column: $table.dayOfWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  $$PeriodTableOrderingComposer get fromPeriod {
    final $$PeriodTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fromPeriod,
      referencedTable: $db.period,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PeriodTableOrderingComposer(
            $db: $db,
            $table: $db.period,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PeriodTableOrderingComposer get toPeriod {
    final $$PeriodTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.toPeriod,
      referencedTable: $db.period,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PeriodTableOrderingComposer(
            $db: $db,
            $table: $db.period,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CourseTableOrderingComposer get courseId {
    final $$CourseTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.course,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseTableOrderingComposer(
            $db: $db,
            $table: $db.course,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SemesterTableOrderingComposer get semesterId {
    final $$SemesterTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.semesterId,
      referencedTable: $db.semester,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SemesterTableOrderingComposer(
            $db: $db,
            $table: $db.semester,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CourseClassTableAnnotationComposer
    extends Composer<_$AppDatabase, $CourseClassTable> {
  $$CourseClassTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get classCode =>
      $composableBuilder(column: $table.classCode, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DayOfWeek?, int> get dayOfWeek =>
      $composableBuilder(column: $table.dayOfWeek, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  $$PeriodTableAnnotationComposer get fromPeriod {
    final $$PeriodTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fromPeriod,
      referencedTable: $db.period,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PeriodTableAnnotationComposer(
            $db: $db,
            $table: $db.period,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PeriodTableAnnotationComposer get toPeriod {
    final $$PeriodTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.toPeriod,
      referencedTable: $db.period,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PeriodTableAnnotationComposer(
            $db: $db,
            $table: $db.period,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CourseTableAnnotationComposer get courseId {
    final $$CourseTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.course,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseTableAnnotationComposer(
            $db: $db,
            $table: $db.course,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SemesterTableAnnotationComposer get semesterId {
    final $$SemesterTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.semesterId,
      referencedTable: $db.semester,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SemesterTableAnnotationComposer(
            $db: $db,
            $table: $db.semester,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> sessionRefs<T extends Object>(
    Expression<T> Function($$SessionTableAnnotationComposer a) f,
  ) {
    final $$SessionTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.session,
      getReferencedColumn: (t) => t.courseClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionTableAnnotationComposer(
            $db: $db,
            $table: $db.session,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> registrationRefs<T extends Object>(
    Expression<T> Function($$RegistrationTableAnnotationComposer a) f,
  ) {
    final $$RegistrationTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.registration,
      getReferencedColumn: (t) => t.courseClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RegistrationTableAnnotationComposer(
            $db: $db,
            $table: $db.registration,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CourseClassTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CourseClassTable,
          CourseClassData,
          $$CourseClassTableFilterComposer,
          $$CourseClassTableOrderingComposer,
          $$CourseClassTableAnnotationComposer,
          $$CourseClassTableCreateCompanionBuilder,
          $$CourseClassTableUpdateCompanionBuilder,
          (CourseClassData, $$CourseClassTableReferences),
          CourseClassData,
          PrefetchHooks Function({
            bool fromPeriod,
            bool toPeriod,
            bool courseId,
            bool semesterId,
            bool sessionRefs,
            bool registrationRefs,
          })
        > {
  $$CourseClassTableTableManager(_$AppDatabase db, $CourseClassTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$CourseClassTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$CourseClassTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () =>
                  $$CourseClassTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> classCode = const Value.absent(),
                Value<DayOfWeek?> dayOfWeek = const Value.absent(),
                Value<int?> fromPeriod = const Value.absent(),
                Value<int?> toPeriod = const Value.absent(),
                Value<String?> location = const Value.absent(),
                Value<String> courseId = const Value.absent(),
                Value<int> semesterId = const Value.absent(),
              }) => CourseClassCompanion(
                id: id,
                classCode: classCode,
                dayOfWeek: dayOfWeek,
                fromPeriod: fromPeriod,
                toPeriod: toPeriod,
                location: location,
                courseId: courseId,
                semesterId: semesterId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String classCode,
                Value<DayOfWeek?> dayOfWeek = const Value.absent(),
                Value<int?> fromPeriod = const Value.absent(),
                Value<int?> toPeriod = const Value.absent(),
                Value<String?> location = const Value.absent(),
                required String courseId,
                required int semesterId,
              }) => CourseClassCompanion.insert(
                id: id,
                classCode: classCode,
                dayOfWeek: dayOfWeek,
                fromPeriod: fromPeriod,
                toPeriod: toPeriod,
                location: location,
                courseId: courseId,
                semesterId: semesterId,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$CourseClassTable, CourseClassData>(
                            table,
                          ),
                          $$CourseClassTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            fromPeriod = false,
            toPeriod = false,
            courseId = false,
            semesterId = false,
            sessionRefs = false,
            registrationRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (sessionRefs) db.session,
                if (registrationRefs) db.registration,
              ],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (fromPeriod) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.fromPeriod,
                            referencedTable: $$CourseClassTableReferences
                                ._fromPeriodTable(db),
                            referencedColumn:
                                $$CourseClassTableReferences
                                    ._fromPeriodTable(db)
                                    .id,
                          )
                          as T;
                }
                if (toPeriod) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.toPeriod,
                            referencedTable: $$CourseClassTableReferences
                                ._toPeriodTable(db),
                            referencedColumn:
                                $$CourseClassTableReferences
                                    ._toPeriodTable(db)
                                    .id,
                          )
                          as T;
                }
                if (courseId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.courseId,
                            referencedTable: $$CourseClassTableReferences
                                ._courseIdTable(db),
                            referencedColumn:
                                $$CourseClassTableReferences
                                    ._courseIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (semesterId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.semesterId,
                            referencedTable: $$CourseClassTableReferences
                                ._semesterIdTable(db),
                            referencedColumn:
                                $$CourseClassTableReferences
                                    ._semesterIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (sessionRefs)
                    await $_getPrefetchedDataByColumns<
                      CourseClassData,
                      $CourseClassTable,
                      SessionData,
                      $SessionTable
                    >(
                      currentTable: table,
                      referencedTable: $$CourseClassTableReferences
                          ._sessionRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$CourseClassTableReferences(
                                db,
                                table,
                                p0,
                              ).sessionRefs,
                      currentColumn: 'id',
                      referencedColumn: 'course_class_id',
                      typedResults: items,
                    ),
                  if (registrationRefs)
                    await $_getPrefetchedDataByColumns<
                      CourseClassData,
                      $CourseClassTable,
                      RegistrationData,
                      $RegistrationTable
                    >(
                      currentTable: table,
                      referencedTable: $$CourseClassTableReferences
                          ._registrationRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$CourseClassTableReferences(
                                db,
                                table,
                                p0,
                              ).registrationRefs,
                      currentColumn: 'id',
                      referencedColumn: 'course_class_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CourseClassTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CourseClassTable,
      CourseClassData,
      $$CourseClassTableFilterComposer,
      $$CourseClassTableOrderingComposer,
      $$CourseClassTableAnnotationComposer,
      $$CourseClassTableCreateCompanionBuilder,
      $$CourseClassTableUpdateCompanionBuilder,
      (CourseClassData, $$CourseClassTableReferences),
      CourseClassData,
      PrefetchHooks Function({
        bool fromPeriod,
        bool toPeriod,
        bool courseId,
        bool semesterId,
        bool sessionRefs,
        bool registrationRefs,
      })
    >;
typedef $$SessionTableCreateCompanionBuilder =
    SessionCompanion Function({
      Value<int> id,
      required int courseClassId,
      required DateTime startTime,
      required DateTime endTime,
      Value<bool> ignoreAttendance,
      Value<bool> isHomework,
      Value<String> progressNote,
    });
typedef $$SessionTableUpdateCompanionBuilder =
    SessionCompanion Function({
      Value<int> id,
      Value<int> courseClassId,
      Value<DateTime> startTime,
      Value<DateTime> endTime,
      Value<bool> ignoreAttendance,
      Value<bool> isHomework,
      Value<String> progressNote,
    });

final class $$SessionTableReferences
    extends BaseReferences<_$AppDatabase, $SessionTable, SessionData> {
  $$SessionTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CourseClassTable _courseClassIdTable(_$AppDatabase db) =>
      db.courseClass.createAlias('session__course_class_id__course_class__id');

  $$CourseClassTableProcessedTableManager get courseClassId {
    final $_column = $_itemColumn<int>('course_class_id')!;

    final manager = $$CourseClassTableTableManager(
      $_db,
      $_db.courseClass,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_courseClassIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$AttendanceTable, List<AttendanceData>>
  _attendanceRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.attendance,
    aliasName: 'session__id__attendance__session_id',
  );

  $$AttendanceTableProcessedTableManager get attendanceRefs {
    final manager = $$AttendanceTableTableManager(
      $_db,
      $_db.attendance,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_attendanceRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SessionTableFilterComposer
    extends Composer<_$AppDatabase, $SessionTable> {
  $$SessionTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get ignoreAttendance => $composableBuilder(
    column: $table.ignoreAttendance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isHomework => $composableBuilder(
    column: $table.isHomework,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get progressNote => $composableBuilder(
    column: $table.progressNote,
    builder: (column) => ColumnFilters(column),
  );

  $$CourseClassTableFilterComposer get courseClassId {
    final $$CourseClassTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseClassId,
      referencedTable: $db.courseClass,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseClassTableFilterComposer(
            $db: $db,
            $table: $db.courseClass,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> attendanceRefs(
    Expression<bool> Function($$AttendanceTableFilterComposer f) f,
  ) {
    final $$AttendanceTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.attendance,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AttendanceTableFilterComposer(
            $db: $db,
            $table: $db.attendance,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionTable> {
  $$SessionTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get ignoreAttendance => $composableBuilder(
    column: $table.ignoreAttendance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isHomework => $composableBuilder(
    column: $table.isHomework,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get progressNote => $composableBuilder(
    column: $table.progressNote,
    builder: (column) => ColumnOrderings(column),
  );

  $$CourseClassTableOrderingComposer get courseClassId {
    final $$CourseClassTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseClassId,
      referencedTable: $db.courseClass,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseClassTableOrderingComposer(
            $db: $db,
            $table: $db.courseClass,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionTable> {
  $$SessionTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<DateTime> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<bool> get ignoreAttendance => $composableBuilder(
    column: $table.ignoreAttendance,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isHomework => $composableBuilder(
    column: $table.isHomework,
    builder: (column) => column,
  );

  GeneratedColumn<String> get progressNote => $composableBuilder(
    column: $table.progressNote,
    builder: (column) => column,
  );

  $$CourseClassTableAnnotationComposer get courseClassId {
    final $$CourseClassTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseClassId,
      referencedTable: $db.courseClass,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseClassTableAnnotationComposer(
            $db: $db,
            $table: $db.courseClass,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> attendanceRefs<T extends Object>(
    Expression<T> Function($$AttendanceTableAnnotationComposer a) f,
  ) {
    final $$AttendanceTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.attendance,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AttendanceTableAnnotationComposer(
            $db: $db,
            $table: $db.attendance,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionTable,
          SessionData,
          $$SessionTableFilterComposer,
          $$SessionTableOrderingComposer,
          $$SessionTableAnnotationComposer,
          $$SessionTableCreateCompanionBuilder,
          $$SessionTableUpdateCompanionBuilder,
          (SessionData, $$SessionTableReferences),
          SessionData,
          PrefetchHooks Function({bool courseClassId, bool attendanceRefs})
        > {
  $$SessionTableTableManager(_$AppDatabase db, $SessionTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$SessionTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$SessionTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$SessionTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> courseClassId = const Value.absent(),
                Value<DateTime> startTime = const Value.absent(),
                Value<DateTime> endTime = const Value.absent(),
                Value<bool> ignoreAttendance = const Value.absent(),
                Value<bool> isHomework = const Value.absent(),
                Value<String> progressNote = const Value.absent(),
              }) => SessionCompanion(
                id: id,
                courseClassId: courseClassId,
                startTime: startTime,
                endTime: endTime,
                ignoreAttendance: ignoreAttendance,
                isHomework: isHomework,
                progressNote: progressNote,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int courseClassId,
                required DateTime startTime,
                required DateTime endTime,
                Value<bool> ignoreAttendance = const Value.absent(),
                Value<bool> isHomework = const Value.absent(),
                Value<String> progressNote = const Value.absent(),
              }) => SessionCompanion.insert(
                id: id,
                courseClassId: courseClassId,
                startTime: startTime,
                endTime: endTime,
                ignoreAttendance: ignoreAttendance,
                isHomework: isHomework,
                progressNote: progressNote,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$SessionTable, SessionData>(table),
                          $$SessionTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            courseClassId = false,
            attendanceRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (attendanceRefs) db.attendance],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (courseClassId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.courseClassId,
                            referencedTable: $$SessionTableReferences
                                ._courseClassIdTable(db),
                            referencedColumn:
                                $$SessionTableReferences
                                    ._courseClassIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (attendanceRefs)
                    await $_getPrefetchedDataByColumns<
                      SessionData,
                      $SessionTable,
                      AttendanceData,
                      $AttendanceTable
                    >(
                      currentTable: table,
                      referencedTable: $$SessionTableReferences
                          ._attendanceRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$SessionTableReferences(
                                db,
                                table,
                                p0,
                              ).attendanceRefs,
                      currentColumn: 'id',
                      referencedColumn: 'session_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SessionTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionTable,
      SessionData,
      $$SessionTableFilterComposer,
      $$SessionTableOrderingComposer,
      $$SessionTableAnnotationComposer,
      $$SessionTableCreateCompanionBuilder,
      $$SessionTableUpdateCompanionBuilder,
      (SessionData, $$SessionTableReferences),
      SessionData,
      PrefetchHooks Function({bool courseClassId, bool attendanceRefs})
    >;
typedef $$StudentTableCreateCompanionBuilder =
    StudentCompanion Function({
      required String id,
      required String email,
      required String name,
      Value<int> rowid,
    });
typedef $$StudentTableUpdateCompanionBuilder =
    StudentCompanion Function({
      Value<String> id,
      Value<String> email,
      Value<String> name,
      Value<int> rowid,
    });

final class $$StudentTableReferences
    extends BaseReferences<_$AppDatabase, $StudentTable, StudentData> {
  $$StudentTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AttendanceTable, List<AttendanceData>>
  _attendanceRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.attendance,
    aliasName: 'student__id__attendance__student_id',
  );

  $$AttendanceTableProcessedTableManager get attendanceRefs {
    final manager = $$AttendanceTableTableManager(
      $_db,
      $_db.attendance,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_attendanceRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RegistrationTable, List<RegistrationData>>
  _registrationRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.registration,
    aliasName: 'student__id__registration__student_id',
  );

  $$RegistrationTableProcessedTableManager get registrationRefs {
    final manager = $$RegistrationTableTableManager(
      $_db,
      $_db.registration,
    ).filter((f) => f.studentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_registrationRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$StudentTableFilterComposer
    extends Composer<_$AppDatabase, $StudentTable> {
  $$StudentTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sortKey => $composableBuilder(
    column: $table.sortKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchKey => $composableBuilder(
    column: $table.searchKey,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> attendanceRefs(
    Expression<bool> Function($$AttendanceTableFilterComposer f) f,
  ) {
    final $$AttendanceTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.attendance,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AttendanceTableFilterComposer(
            $db: $db,
            $table: $db.attendance,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> registrationRefs(
    Expression<bool> Function($$RegistrationTableFilterComposer f) f,
  ) {
    final $$RegistrationTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.registration,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RegistrationTableFilterComposer(
            $db: $db,
            $table: $db.registration,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StudentTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentTable> {
  $$StudentTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sortKey => $composableBuilder(
    column: $table.sortKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchKey => $composableBuilder(
    column: $table.searchKey,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StudentTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentTable> {
  $$StudentTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get sortKey =>
      $composableBuilder(column: $table.sortKey, builder: (column) => column);

  GeneratedColumn<String> get searchKey =>
      $composableBuilder(column: $table.searchKey, builder: (column) => column);

  Expression<T> attendanceRefs<T extends Object>(
    Expression<T> Function($$AttendanceTableAnnotationComposer a) f,
  ) {
    final $$AttendanceTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.attendance,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AttendanceTableAnnotationComposer(
            $db: $db,
            $table: $db.attendance,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> registrationRefs<T extends Object>(
    Expression<T> Function($$RegistrationTableAnnotationComposer a) f,
  ) {
    final $$RegistrationTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.registration,
      getReferencedColumn: (t) => t.studentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RegistrationTableAnnotationComposer(
            $db: $db,
            $table: $db.registration,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StudentTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudentTable,
          StudentData,
          $$StudentTableFilterComposer,
          $$StudentTableOrderingComposer,
          $$StudentTableAnnotationComposer,
          $$StudentTableCreateCompanionBuilder,
          $$StudentTableUpdateCompanionBuilder,
          (StudentData, $$StudentTableReferences),
          StudentData,
          PrefetchHooks Function({bool attendanceRefs, bool registrationRefs})
        > {
  $$StudentTableTableManager(_$AppDatabase db, $StudentTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$StudentTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$StudentTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$StudentTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StudentCompanion(
                id: id,
                email: email,
                name: name,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String email,
                required String name,
                Value<int> rowid = const Value.absent(),
              }) => StudentCompanion.insert(
                id: id,
                email: email,
                name: name,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$StudentTable, StudentData>(table),
                          $$StudentTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            attendanceRefs = false,
            registrationRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (attendanceRefs) db.attendance,
                if (registrationRefs) db.registration,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (attendanceRefs)
                    await $_getPrefetchedDataByColumns<
                      StudentData,
                      $StudentTable,
                      AttendanceData,
                      $AttendanceTable
                    >(
                      currentTable: table,
                      referencedTable: $$StudentTableReferences
                          ._attendanceRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$StudentTableReferences(
                                db,
                                table,
                                p0,
                              ).attendanceRefs,
                      currentColumn: 'id',
                      referencedColumn: 'student_id',
                      typedResults: items,
                    ),
                  if (registrationRefs)
                    await $_getPrefetchedDataByColumns<
                      StudentData,
                      $StudentTable,
                      RegistrationData,
                      $RegistrationTable
                    >(
                      currentTable: table,
                      referencedTable: $$StudentTableReferences
                          ._registrationRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$StudentTableReferences(
                                db,
                                table,
                                p0,
                              ).registrationRefs,
                      currentColumn: 'id',
                      referencedColumn: 'student_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$StudentTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudentTable,
      StudentData,
      $$StudentTableFilterComposer,
      $$StudentTableOrderingComposer,
      $$StudentTableAnnotationComposer,
      $$StudentTableCreateCompanionBuilder,
      $$StudentTableUpdateCompanionBuilder,
      (StudentData, $$StudentTableReferences),
      StudentData,
      PrefetchHooks Function({bool attendanceRefs, bool registrationRefs})
    >;
typedef $$AttendanceTableCreateCompanionBuilder =
    AttendanceCompanion Function({
      required AttendanceStatus attendanceStatus,
      Value<int> numContributions,
      required int sessionId,
      required String studentId,
      Value<int> rowid,
    });
typedef $$AttendanceTableUpdateCompanionBuilder =
    AttendanceCompanion Function({
      Value<AttendanceStatus> attendanceStatus,
      Value<int> numContributions,
      Value<int> sessionId,
      Value<String> studentId,
      Value<int> rowid,
    });

final class $$AttendanceTableReferences
    extends BaseReferences<_$AppDatabase, $AttendanceTable, AttendanceData> {
  $$AttendanceTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SessionTable _sessionIdTable(_$AppDatabase db) =>
      db.session.createAlias('attendance__session_id__session__id');

  $$SessionTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<int>('session_id')!;

    final manager = $$SessionTableTableManager(
      $_db,
      $_db.session,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $StudentTable _studentIdTable(_$AppDatabase db) =>
      db.student.createAlias('attendance__student_id__student__id');

  $$StudentTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<String>('student_id')!;

    final manager = $$StudentTableTableManager(
      $_db,
      $_db.student,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AttendanceTableFilterComposer
    extends Composer<_$AppDatabase, $AttendanceTable> {
  $$AttendanceTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<AttendanceStatus, AttendanceStatus, String>
  get attendanceStatus => $composableBuilder(
    column: $table.attendanceStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get numContributions => $composableBuilder(
    column: $table.numContributions,
    builder: (column) => ColumnFilters(column),
  );

  $$SessionTableFilterComposer get sessionId {
    final $$SessionTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.session,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionTableFilterComposer(
            $db: $db,
            $table: $db.session,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StudentTableFilterComposer get studentId {
    final $$StudentTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.student,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentTableFilterComposer(
            $db: $db,
            $table: $db.student,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttendanceTableOrderingComposer
    extends Composer<_$AppDatabase, $AttendanceTable> {
  $$AttendanceTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get attendanceStatus => $composableBuilder(
    column: $table.attendanceStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numContributions => $composableBuilder(
    column: $table.numContributions,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessionTableOrderingComposer get sessionId {
    final $$SessionTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.session,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionTableOrderingComposer(
            $db: $db,
            $table: $db.session,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StudentTableOrderingComposer get studentId {
    final $$StudentTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.student,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentTableOrderingComposer(
            $db: $db,
            $table: $db.student,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttendanceTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttendanceTable> {
  $$AttendanceTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<AttendanceStatus, String>
  get attendanceStatus => $composableBuilder(
    column: $table.attendanceStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get numContributions => $composableBuilder(
    column: $table.numContributions,
    builder: (column) => column,
  );

  $$SessionTableAnnotationComposer get sessionId {
    final $$SessionTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.session,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionTableAnnotationComposer(
            $db: $db,
            $table: $db.session,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StudentTableAnnotationComposer get studentId {
    final $$StudentTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.student,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentTableAnnotationComposer(
            $db: $db,
            $table: $db.student,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttendanceTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AttendanceTable,
          AttendanceData,
          $$AttendanceTableFilterComposer,
          $$AttendanceTableOrderingComposer,
          $$AttendanceTableAnnotationComposer,
          $$AttendanceTableCreateCompanionBuilder,
          $$AttendanceTableUpdateCompanionBuilder,
          (AttendanceData, $$AttendanceTableReferences),
          AttendanceData,
          PrefetchHooks Function({bool sessionId, bool studentId})
        > {
  $$AttendanceTableTableManager(_$AppDatabase db, $AttendanceTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$AttendanceTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$AttendanceTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$AttendanceTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<AttendanceStatus> attendanceStatus = const Value.absent(),
                Value<int> numContributions = const Value.absent(),
                Value<int> sessionId = const Value.absent(),
                Value<String> studentId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttendanceCompanion(
                attendanceStatus: attendanceStatus,
                numContributions: numContributions,
                sessionId: sessionId,
                studentId: studentId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required AttendanceStatus attendanceStatus,
                Value<int> numContributions = const Value.absent(),
                required int sessionId,
                required String studentId,
                Value<int> rowid = const Value.absent(),
              }) => AttendanceCompanion.insert(
                attendanceStatus: attendanceStatus,
                numContributions: numContributions,
                sessionId: sessionId,
                studentId: studentId,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$AttendanceTable, AttendanceData>(table),
                          $$AttendanceTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({sessionId = false, studentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (sessionId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.sessionId,
                            referencedTable: $$AttendanceTableReferences
                                ._sessionIdTable(db),
                            referencedColumn:
                                $$AttendanceTableReferences
                                    ._sessionIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (studentId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.studentId,
                            referencedTable: $$AttendanceTableReferences
                                ._studentIdTable(db),
                            referencedColumn:
                                $$AttendanceTableReferences
                                    ._studentIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AttendanceTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AttendanceTable,
      AttendanceData,
      $$AttendanceTableFilterComposer,
      $$AttendanceTableOrderingComposer,
      $$AttendanceTableAnnotationComposer,
      $$AttendanceTableCreateCompanionBuilder,
      $$AttendanceTableUpdateCompanionBuilder,
      (AttendanceData, $$AttendanceTableReferences),
      AttendanceData,
      PrefetchHooks Function({bool sessionId, bool studentId})
    >;
typedef $$RegistrationTableCreateCompanionBuilder =
    RegistrationCompanion Function({
      required int courseClassId,
      required String studentId,
      Value<int> rowid,
    });
typedef $$RegistrationTableUpdateCompanionBuilder =
    RegistrationCompanion Function({
      Value<int> courseClassId,
      Value<String> studentId,
      Value<int> rowid,
    });

final class $$RegistrationTableReferences
    extends
        BaseReferences<_$AppDatabase, $RegistrationTable, RegistrationData> {
  $$RegistrationTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CourseClassTable _courseClassIdTable(_$AppDatabase db) => db
      .courseClass
      .createAlias('registration__course_class_id__course_class__id');

  $$CourseClassTableProcessedTableManager get courseClassId {
    final $_column = $_itemColumn<int>('course_class_id')!;

    final manager = $$CourseClassTableTableManager(
      $_db,
      $_db.courseClass,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_courseClassIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $StudentTable _studentIdTable(_$AppDatabase db) =>
      db.student.createAlias('registration__student_id__student__id');

  $$StudentTableProcessedTableManager get studentId {
    final $_column = $_itemColumn<String>('student_id')!;

    final manager = $$StudentTableTableManager(
      $_db,
      $_db.student,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_studentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RegistrationTableFilterComposer
    extends Composer<_$AppDatabase, $RegistrationTable> {
  $$RegistrationTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$CourseClassTableFilterComposer get courseClassId {
    final $$CourseClassTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseClassId,
      referencedTable: $db.courseClass,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseClassTableFilterComposer(
            $db: $db,
            $table: $db.courseClass,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StudentTableFilterComposer get studentId {
    final $$StudentTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.student,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentTableFilterComposer(
            $db: $db,
            $table: $db.student,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RegistrationTableOrderingComposer
    extends Composer<_$AppDatabase, $RegistrationTable> {
  $$RegistrationTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$CourseClassTableOrderingComposer get courseClassId {
    final $$CourseClassTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseClassId,
      referencedTable: $db.courseClass,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseClassTableOrderingComposer(
            $db: $db,
            $table: $db.courseClass,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StudentTableOrderingComposer get studentId {
    final $$StudentTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.student,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentTableOrderingComposer(
            $db: $db,
            $table: $db.student,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RegistrationTableAnnotationComposer
    extends Composer<_$AppDatabase, $RegistrationTable> {
  $$RegistrationTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$CourseClassTableAnnotationComposer get courseClassId {
    final $$CourseClassTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseClassId,
      referencedTable: $db.courseClass,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseClassTableAnnotationComposer(
            $db: $db,
            $table: $db.courseClass,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$StudentTableAnnotationComposer get studentId {
    final $$StudentTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.studentId,
      referencedTable: $db.student,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StudentTableAnnotationComposer(
            $db: $db,
            $table: $db.student,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RegistrationTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RegistrationTable,
          RegistrationData,
          $$RegistrationTableFilterComposer,
          $$RegistrationTableOrderingComposer,
          $$RegistrationTableAnnotationComposer,
          $$RegistrationTableCreateCompanionBuilder,
          $$RegistrationTableUpdateCompanionBuilder,
          (RegistrationData, $$RegistrationTableReferences),
          RegistrationData,
          PrefetchHooks Function({bool courseClassId, bool studentId})
        > {
  $$RegistrationTableTableManager(_$AppDatabase db, $RegistrationTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$RegistrationTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$RegistrationTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () =>
                  $$RegistrationTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> courseClassId = const Value.absent(),
                Value<String> studentId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RegistrationCompanion(
                courseClassId: courseClassId,
                studentId: studentId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int courseClassId,
                required String studentId,
                Value<int> rowid = const Value.absent(),
              }) => RegistrationCompanion.insert(
                courseClassId: courseClassId,
                studentId: studentId,
                rowid: rowid,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable<$RegistrationTable, RegistrationData>(
                            table,
                          ),
                          $$RegistrationTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({courseClassId = false, studentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                T extends TableManagerState<
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic,
                  dynamic
                >
              >(state) {
                if (courseClassId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.courseClassId,
                            referencedTable: $$RegistrationTableReferences
                                ._courseClassIdTable(db),
                            referencedColumn:
                                $$RegistrationTableReferences
                                    ._courseClassIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (studentId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.studentId,
                            referencedTable: $$RegistrationTableReferences
                                ._studentIdTable(db),
                            referencedColumn:
                                $$RegistrationTableReferences
                                    ._studentIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RegistrationTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RegistrationTable,
      RegistrationData,
      $$RegistrationTableFilterComposer,
      $$RegistrationTableOrderingComposer,
      $$RegistrationTableAnnotationComposer,
      $$RegistrationTableCreateCompanionBuilder,
      $$RegistrationTableUpdateCompanionBuilder,
      (RegistrationData, $$RegistrationTableReferences),
      RegistrationData,
      PrefetchHooks Function({bool courseClassId, bool studentId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CourseTableTableManager get course =>
      $$CourseTableTableManager(_db, _db.course);
  $$PeriodTableTableManager get period =>
      $$PeriodTableTableManager(_db, _db.period);
  $$SemesterTableTableManager get semester =>
      $$SemesterTableTableManager(_db, _db.semester);
  $$CourseClassTableTableManager get courseClass =>
      $$CourseClassTableTableManager(_db, _db.courseClass);
  $$SessionTableTableManager get session =>
      $$SessionTableTableManager(_db, _db.session);
  $$StudentTableTableManager get student =>
      $$StudentTableTableManager(_db, _db.student);
  $$AttendanceTableTableManager get attendance =>
      $$AttendanceTableTableManager(_db, _db.attendance);
  $$RegistrationTableTableManager get registration =>
      $$RegistrationTableTableManager(_db, _db.registration);
}
