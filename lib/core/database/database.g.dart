// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $VehicleTypesTable extends VehicleTypes
    with TableInfo<$VehicleTypesTable, VehicleType> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehicleTypesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _typeCodeMeta = const VerificationMeta(
    'typeCode',
  );
  @override
  late final GeneratedColumn<String> typeCode = GeneratedColumn<String>(
    'type_code',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _typeNameMeta = const VerificationMeta(
    'typeName',
  );
  @override
  late final GeneratedColumn<String> typeName = GeneratedColumn<String>(
    'type_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _averageTareWeightMeta = const VerificationMeta(
    'averageTareWeight',
  );
  @override
  late final GeneratedColumn<double> averageTareWeight =
      GeneratedColumn<double>(
        'average_tare_weight',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    typeCode,
    typeName,
    averageTareWeight,
    description,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicle_types';
  @override
  VerificationContext validateIntegrity(
    Insertable<VehicleType> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('type_code')) {
      context.handle(
        _typeCodeMeta,
        typeCode.isAcceptableOrUnknown(data['type_code']!, _typeCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeCodeMeta);
    }
    if (data.containsKey('type_name')) {
      context.handle(
        _typeNameMeta,
        typeName.isAcceptableOrUnknown(data['type_name']!, _typeNameMeta),
      );
    } else if (isInserting) {
      context.missing(_typeNameMeta);
    }
    if (data.containsKey('average_tare_weight')) {
      context.handle(
        _averageTareWeightMeta,
        averageTareWeight.isAcceptableOrUnknown(
          data['average_tare_weight']!,
          _averageTareWeightMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VehicleType map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VehicleType(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      typeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_code'],
      )!,
      typeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_name'],
      )!,
      averageTareWeight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}average_tare_weight'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $VehicleTypesTable createAlias(String alias) {
    return $VehicleTypesTable(attachedDatabase, alias);
  }
}

class VehicleType extends DataClass implements Insertable<VehicleType> {
  final int id;
  final String typeCode;
  final String typeName;
  final double? averageTareWeight;
  final String? description;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const VehicleType({
    required this.id,
    required this.typeCode,
    required this.typeName,
    this.averageTareWeight,
    this.description,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['type_code'] = Variable<String>(typeCode);
    map['type_name'] = Variable<String>(typeName);
    if (!nullToAbsent || averageTareWeight != null) {
      map['average_tare_weight'] = Variable<double>(averageTareWeight);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  VehicleTypesCompanion toCompanion(bool nullToAbsent) {
    return VehicleTypesCompanion(
      id: Value(id),
      typeCode: Value(typeCode),
      typeName: Value(typeName),
      averageTareWeight: averageTareWeight == null && nullToAbsent
          ? const Value.absent()
          : Value(averageTareWeight),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory VehicleType.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VehicleType(
      id: serializer.fromJson<int>(json['id']),
      typeCode: serializer.fromJson<String>(json['typeCode']),
      typeName: serializer.fromJson<String>(json['typeName']),
      averageTareWeight: serializer.fromJson<double?>(
        json['averageTareWeight'],
      ),
      description: serializer.fromJson<String?>(json['description']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'typeCode': serializer.toJson<String>(typeCode),
      'typeName': serializer.toJson<String>(typeName),
      'averageTareWeight': serializer.toJson<double?>(averageTareWeight),
      'description': serializer.toJson<String?>(description),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  VehicleType copyWith({
    int? id,
    String? typeCode,
    String? typeName,
    Value<double?> averageTareWeight = const Value.absent(),
    Value<String?> description = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => VehicleType(
    id: id ?? this.id,
    typeCode: typeCode ?? this.typeCode,
    typeName: typeName ?? this.typeName,
    averageTareWeight: averageTareWeight.present
        ? averageTareWeight.value
        : this.averageTareWeight,
    description: description.present ? description.value : this.description,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  VehicleType copyWithCompanion(VehicleTypesCompanion data) {
    return VehicleType(
      id: data.id.present ? data.id.value : this.id,
      typeCode: data.typeCode.present ? data.typeCode.value : this.typeCode,
      typeName: data.typeName.present ? data.typeName.value : this.typeName,
      averageTareWeight: data.averageTareWeight.present
          ? data.averageTareWeight.value
          : this.averageTareWeight,
      description: data.description.present
          ? data.description.value
          : this.description,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VehicleType(')
          ..write('id: $id, ')
          ..write('typeCode: $typeCode, ')
          ..write('typeName: $typeName, ')
          ..write('averageTareWeight: $averageTareWeight, ')
          ..write('description: $description, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    typeCode,
    typeName,
    averageTareWeight,
    description,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VehicleType &&
          other.id == this.id &&
          other.typeCode == this.typeCode &&
          other.typeName == this.typeName &&
          other.averageTareWeight == this.averageTareWeight &&
          other.description == this.description &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class VehicleTypesCompanion extends UpdateCompanion<VehicleType> {
  final Value<int> id;
  final Value<String> typeCode;
  final Value<String> typeName;
  final Value<double?> averageTareWeight;
  final Value<String?> description;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const VehicleTypesCompanion({
    this.id = const Value.absent(),
    this.typeCode = const Value.absent(),
    this.typeName = const Value.absent(),
    this.averageTareWeight = const Value.absent(),
    this.description = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  VehicleTypesCompanion.insert({
    this.id = const Value.absent(),
    required String typeCode,
    required String typeName,
    this.averageTareWeight = const Value.absent(),
    this.description = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : typeCode = Value(typeCode),
       typeName = Value(typeName);
  static Insertable<VehicleType> custom({
    Expression<int>? id,
    Expression<String>? typeCode,
    Expression<String>? typeName,
    Expression<double>? averageTareWeight,
    Expression<String>? description,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (typeCode != null) 'type_code': typeCode,
      if (typeName != null) 'type_name': typeName,
      if (averageTareWeight != null) 'average_tare_weight': averageTareWeight,
      if (description != null) 'description': description,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  VehicleTypesCompanion copyWith({
    Value<int>? id,
    Value<String>? typeCode,
    Value<String>? typeName,
    Value<double?>? averageTareWeight,
    Value<String?>? description,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return VehicleTypesCompanion(
      id: id ?? this.id,
      typeCode: typeCode ?? this.typeCode,
      typeName: typeName ?? this.typeName,
      averageTareWeight: averageTareWeight ?? this.averageTareWeight,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (typeCode.present) {
      map['type_code'] = Variable<String>(typeCode.value);
    }
    if (typeName.present) {
      map['type_name'] = Variable<String>(typeName.value);
    }
    if (averageTareWeight.present) {
      map['average_tare_weight'] = Variable<double>(averageTareWeight.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehicleTypesCompanion(')
          ..write('id: $id, ')
          ..write('typeCode: $typeCode, ')
          ..write('typeName: $typeName, ')
          ..write('averageTareWeight: $averageTareWeight, ')
          ..write('description: $description, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $DriversTable extends Drivers with TableInfo<$DriversTable, Driver> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DriversTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _driverIdMeta = const VerificationMeta(
    'driverId',
  );
  @override
  late final GeneratedColumn<String> driverId = GeneratedColumn<String>(
    'driver_id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _driverNameMeta = const VerificationMeta(
    'driverName',
  );
  @override
  late final GeneratedColumn<String> driverName = GeneratedColumn<String>(
    'driver_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _licenseNumberMeta = const VerificationMeta(
    'licenseNumber',
  );
  @override
  late final GeneratedColumn<String> licenseNumber = GeneratedColumn<String>(
    'license_number',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contactNumberMeta = const VerificationMeta(
    'contactNumber',
  );
  @override
  late final GeneratedColumn<String> contactNumber = GeneratedColumn<String>(
    'contact_number',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 20,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _associatedCompanyMeta = const VerificationMeta(
    'associatedCompany',
  );
  @override
  late final GeneratedColumn<String> associatedCompany =
      GeneratedColumn<String>(
        'associated_company',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    driverId,
    driverName,
    licenseNumber,
    contactNumber,
    address,
    associatedCompany,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drivers';
  @override
  VerificationContext validateIntegrity(
    Insertable<Driver> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('driver_id')) {
      context.handle(
        _driverIdMeta,
        driverId.isAcceptableOrUnknown(data['driver_id']!, _driverIdMeta),
      );
    } else if (isInserting) {
      context.missing(_driverIdMeta);
    }
    if (data.containsKey('driver_name')) {
      context.handle(
        _driverNameMeta,
        driverName.isAcceptableOrUnknown(data['driver_name']!, _driverNameMeta),
      );
    } else if (isInserting) {
      context.missing(_driverNameMeta);
    }
    if (data.containsKey('license_number')) {
      context.handle(
        _licenseNumberMeta,
        licenseNumber.isAcceptableOrUnknown(
          data['license_number']!,
          _licenseNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_licenseNumberMeta);
    }
    if (data.containsKey('contact_number')) {
      context.handle(
        _contactNumberMeta,
        contactNumber.isAcceptableOrUnknown(
          data['contact_number']!,
          _contactNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contactNumberMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('associated_company')) {
      context.handle(
        _associatedCompanyMeta,
        associatedCompany.isAcceptableOrUnknown(
          data['associated_company']!,
          _associatedCompanyMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Driver map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Driver(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      driverId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}driver_id'],
      )!,
      driverName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}driver_name'],
      )!,
      licenseNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}license_number'],
      )!,
      contactNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_number'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      associatedCompany: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}associated_company'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DriversTable createAlias(String alias) {
    return $DriversTable(attachedDatabase, alias);
  }
}

class Driver extends DataClass implements Insertable<Driver> {
  final int id;
  final String driverId;
  final String driverName;
  final String licenseNumber;
  final String contactNumber;
  final String? address;
  final String? associatedCompany;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Driver({
    required this.id,
    required this.driverId,
    required this.driverName,
    required this.licenseNumber,
    required this.contactNumber,
    this.address,
    this.associatedCompany,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['driver_id'] = Variable<String>(driverId);
    map['driver_name'] = Variable<String>(driverName);
    map['license_number'] = Variable<String>(licenseNumber);
    map['contact_number'] = Variable<String>(contactNumber);
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || associatedCompany != null) {
      map['associated_company'] = Variable<String>(associatedCompany);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DriversCompanion toCompanion(bool nullToAbsent) {
    return DriversCompanion(
      id: Value(id),
      driverId: Value(driverId),
      driverName: Value(driverName),
      licenseNumber: Value(licenseNumber),
      contactNumber: Value(contactNumber),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      associatedCompany: associatedCompany == null && nullToAbsent
          ? const Value.absent()
          : Value(associatedCompany),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Driver.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Driver(
      id: serializer.fromJson<int>(json['id']),
      driverId: serializer.fromJson<String>(json['driverId']),
      driverName: serializer.fromJson<String>(json['driverName']),
      licenseNumber: serializer.fromJson<String>(json['licenseNumber']),
      contactNumber: serializer.fromJson<String>(json['contactNumber']),
      address: serializer.fromJson<String?>(json['address']),
      associatedCompany: serializer.fromJson<String?>(
        json['associatedCompany'],
      ),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'driverId': serializer.toJson<String>(driverId),
      'driverName': serializer.toJson<String>(driverName),
      'licenseNumber': serializer.toJson<String>(licenseNumber),
      'contactNumber': serializer.toJson<String>(contactNumber),
      'address': serializer.toJson<String?>(address),
      'associatedCompany': serializer.toJson<String?>(associatedCompany),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Driver copyWith({
    int? id,
    String? driverId,
    String? driverName,
    String? licenseNumber,
    String? contactNumber,
    Value<String?> address = const Value.absent(),
    Value<String?> associatedCompany = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Driver(
    id: id ?? this.id,
    driverId: driverId ?? this.driverId,
    driverName: driverName ?? this.driverName,
    licenseNumber: licenseNumber ?? this.licenseNumber,
    contactNumber: contactNumber ?? this.contactNumber,
    address: address.present ? address.value : this.address,
    associatedCompany: associatedCompany.present
        ? associatedCompany.value
        : this.associatedCompany,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Driver copyWithCompanion(DriversCompanion data) {
    return Driver(
      id: data.id.present ? data.id.value : this.id,
      driverId: data.driverId.present ? data.driverId.value : this.driverId,
      driverName: data.driverName.present
          ? data.driverName.value
          : this.driverName,
      licenseNumber: data.licenseNumber.present
          ? data.licenseNumber.value
          : this.licenseNumber,
      contactNumber: data.contactNumber.present
          ? data.contactNumber.value
          : this.contactNumber,
      address: data.address.present ? data.address.value : this.address,
      associatedCompany: data.associatedCompany.present
          ? data.associatedCompany.value
          : this.associatedCompany,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Driver(')
          ..write('id: $id, ')
          ..write('driverId: $driverId, ')
          ..write('driverName: $driverName, ')
          ..write('licenseNumber: $licenseNumber, ')
          ..write('contactNumber: $contactNumber, ')
          ..write('address: $address, ')
          ..write('associatedCompany: $associatedCompany, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    driverId,
    driverName,
    licenseNumber,
    contactNumber,
    address,
    associatedCompany,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Driver &&
          other.id == this.id &&
          other.driverId == this.driverId &&
          other.driverName == this.driverName &&
          other.licenseNumber == this.licenseNumber &&
          other.contactNumber == this.contactNumber &&
          other.address == this.address &&
          other.associatedCompany == this.associatedCompany &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DriversCompanion extends UpdateCompanion<Driver> {
  final Value<int> id;
  final Value<String> driverId;
  final Value<String> driverName;
  final Value<String> licenseNumber;
  final Value<String> contactNumber;
  final Value<String?> address;
  final Value<String?> associatedCompany;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const DriversCompanion({
    this.id = const Value.absent(),
    this.driverId = const Value.absent(),
    this.driverName = const Value.absent(),
    this.licenseNumber = const Value.absent(),
    this.contactNumber = const Value.absent(),
    this.address = const Value.absent(),
    this.associatedCompany = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  DriversCompanion.insert({
    this.id = const Value.absent(),
    required String driverId,
    required String driverName,
    required String licenseNumber,
    required String contactNumber,
    this.address = const Value.absent(),
    this.associatedCompany = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : driverId = Value(driverId),
       driverName = Value(driverName),
       licenseNumber = Value(licenseNumber),
       contactNumber = Value(contactNumber);
  static Insertable<Driver> custom({
    Expression<int>? id,
    Expression<String>? driverId,
    Expression<String>? driverName,
    Expression<String>? licenseNumber,
    Expression<String>? contactNumber,
    Expression<String>? address,
    Expression<String>? associatedCompany,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (driverId != null) 'driver_id': driverId,
      if (driverName != null) 'driver_name': driverName,
      if (licenseNumber != null) 'license_number': licenseNumber,
      if (contactNumber != null) 'contact_number': contactNumber,
      if (address != null) 'address': address,
      if (associatedCompany != null) 'associated_company': associatedCompany,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  DriversCompanion copyWith({
    Value<int>? id,
    Value<String>? driverId,
    Value<String>? driverName,
    Value<String>? licenseNumber,
    Value<String>? contactNumber,
    Value<String?>? address,
    Value<String?>? associatedCompany,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return DriversCompanion(
      id: id ?? this.id,
      driverId: driverId ?? this.driverId,
      driverName: driverName ?? this.driverName,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      contactNumber: contactNumber ?? this.contactNumber,
      address: address ?? this.address,
      associatedCompany: associatedCompany ?? this.associatedCompany,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (driverId.present) {
      map['driver_id'] = Variable<String>(driverId.value);
    }
    if (driverName.present) {
      map['driver_name'] = Variable<String>(driverName.value);
    }
    if (licenseNumber.present) {
      map['license_number'] = Variable<String>(licenseNumber.value);
    }
    if (contactNumber.present) {
      map['contact_number'] = Variable<String>(contactNumber.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (associatedCompany.present) {
      map['associated_company'] = Variable<String>(associatedCompany.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DriversCompanion(')
          ..write('id: $id, ')
          ..write('driverId: $driverId, ')
          ..write('driverName: $driverName, ')
          ..write('licenseNumber: $licenseNumber, ')
          ..write('contactNumber: $contactNumber, ')
          ..write('address: $address, ')
          ..write('associatedCompany: $associatedCompany, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $VehiclesTable extends Vehicles with TableInfo<$VehiclesTable, Vehicle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehiclesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _registrationNumberMeta =
      const VerificationMeta('registrationNumber');
  @override
  late final GeneratedColumn<String> registrationNumber =
      GeneratedColumn<String>(
        'registration_number',
        aliasedName,
        false,
        additionalChecks: GeneratedColumn.checkTextLength(
          minTextLength: 1,
          maxTextLength: 50,
        ),
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
      );
  static const VerificationMeta _vehicleTypeIdMeta = const VerificationMeta(
    'vehicleTypeId',
  );
  @override
  late final GeneratedColumn<int> vehicleTypeId = GeneratedColumn<int>(
    'vehicle_type_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicle_types (id)',
    ),
  );
  static const VerificationMeta _ownerCompanyNameMeta = const VerificationMeta(
    'ownerCompanyName',
  );
  @override
  late final GeneratedColumn<String> ownerCompanyName = GeneratedColumn<String>(
    'owner_company_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _driverIdMeta = const VerificationMeta(
    'driverId',
  );
  @override
  late final GeneratedColumn<int> driverId = GeneratedColumn<int>(
    'driver_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES drivers (id)',
    ),
  );
  static const VerificationMeta _driverNameMeta = const VerificationMeta(
    'driverName',
  );
  @override
  late final GeneratedColumn<String> driverName = GeneratedColumn<String>(
    'driver_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _driverContactNumberMeta =
      const VerificationMeta('driverContactNumber');
  @override
  late final GeneratedColumn<String> driverContactNumber =
      GeneratedColumn<String>(
        'driver_contact_number',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _tareWeightMeta = const VerificationMeta(
    'tareWeight',
  );
  @override
  late final GeneratedColumn<double> tareWeight = GeneratedColumn<double>(
    'tare_weight',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    registrationNumber,
    vehicleTypeId,
    ownerCompanyName,
    driverId,
    driverName,
    driverContactNumber,
    tareWeight,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicles';
  @override
  VerificationContext validateIntegrity(
    Insertable<Vehicle> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('registration_number')) {
      context.handle(
        _registrationNumberMeta,
        registrationNumber.isAcceptableOrUnknown(
          data['registration_number']!,
          _registrationNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_registrationNumberMeta);
    }
    if (data.containsKey('vehicle_type_id')) {
      context.handle(
        _vehicleTypeIdMeta,
        vehicleTypeId.isAcceptableOrUnknown(
          data['vehicle_type_id']!,
          _vehicleTypeIdMeta,
        ),
      );
    }
    if (data.containsKey('owner_company_name')) {
      context.handle(
        _ownerCompanyNameMeta,
        ownerCompanyName.isAcceptableOrUnknown(
          data['owner_company_name']!,
          _ownerCompanyNameMeta,
        ),
      );
    }
    if (data.containsKey('driver_id')) {
      context.handle(
        _driverIdMeta,
        driverId.isAcceptableOrUnknown(data['driver_id']!, _driverIdMeta),
      );
    }
    if (data.containsKey('driver_name')) {
      context.handle(
        _driverNameMeta,
        driverName.isAcceptableOrUnknown(data['driver_name']!, _driverNameMeta),
      );
    }
    if (data.containsKey('driver_contact_number')) {
      context.handle(
        _driverContactNumberMeta,
        driverContactNumber.isAcceptableOrUnknown(
          data['driver_contact_number']!,
          _driverContactNumberMeta,
        ),
      );
    }
    if (data.containsKey('tare_weight')) {
      context.handle(
        _tareWeightMeta,
        tareWeight.isAcceptableOrUnknown(data['tare_weight']!, _tareWeightMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Vehicle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Vehicle(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      registrationNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}registration_number'],
      )!,
      vehicleTypeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vehicle_type_id'],
      ),
      ownerCompanyName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_company_name'],
      ),
      driverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}driver_id'],
      ),
      driverName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}driver_name'],
      ),
      driverContactNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}driver_contact_number'],
      ),
      tareWeight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tare_weight'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $VehiclesTable createAlias(String alias) {
    return $VehiclesTable(attachedDatabase, alias);
  }
}

class Vehicle extends DataClass implements Insertable<Vehicle> {
  final int id;
  final String registrationNumber;
  final int? vehicleTypeId;
  final String? ownerCompanyName;
  final int? driverId;
  final String? driverName;
  final String? driverContactNumber;
  final double? tareWeight;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Vehicle({
    required this.id,
    required this.registrationNumber,
    this.vehicleTypeId,
    this.ownerCompanyName,
    this.driverId,
    this.driverName,
    this.driverContactNumber,
    this.tareWeight,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['registration_number'] = Variable<String>(registrationNumber);
    if (!nullToAbsent || vehicleTypeId != null) {
      map['vehicle_type_id'] = Variable<int>(vehicleTypeId);
    }
    if (!nullToAbsent || ownerCompanyName != null) {
      map['owner_company_name'] = Variable<String>(ownerCompanyName);
    }
    if (!nullToAbsent || driverId != null) {
      map['driver_id'] = Variable<int>(driverId);
    }
    if (!nullToAbsent || driverName != null) {
      map['driver_name'] = Variable<String>(driverName);
    }
    if (!nullToAbsent || driverContactNumber != null) {
      map['driver_contact_number'] = Variable<String>(driverContactNumber);
    }
    if (!nullToAbsent || tareWeight != null) {
      map['tare_weight'] = Variable<double>(tareWeight);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  VehiclesCompanion toCompanion(bool nullToAbsent) {
    return VehiclesCompanion(
      id: Value(id),
      registrationNumber: Value(registrationNumber),
      vehicleTypeId: vehicleTypeId == null && nullToAbsent
          ? const Value.absent()
          : Value(vehicleTypeId),
      ownerCompanyName: ownerCompanyName == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerCompanyName),
      driverId: driverId == null && nullToAbsent
          ? const Value.absent()
          : Value(driverId),
      driverName: driverName == null && nullToAbsent
          ? const Value.absent()
          : Value(driverName),
      driverContactNumber: driverContactNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(driverContactNumber),
      tareWeight: tareWeight == null && nullToAbsent
          ? const Value.absent()
          : Value(tareWeight),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Vehicle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Vehicle(
      id: serializer.fromJson<int>(json['id']),
      registrationNumber: serializer.fromJson<String>(
        json['registrationNumber'],
      ),
      vehicleTypeId: serializer.fromJson<int?>(json['vehicleTypeId']),
      ownerCompanyName: serializer.fromJson<String?>(json['ownerCompanyName']),
      driverId: serializer.fromJson<int?>(json['driverId']),
      driverName: serializer.fromJson<String?>(json['driverName']),
      driverContactNumber: serializer.fromJson<String?>(
        json['driverContactNumber'],
      ),
      tareWeight: serializer.fromJson<double?>(json['tareWeight']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'registrationNumber': serializer.toJson<String>(registrationNumber),
      'vehicleTypeId': serializer.toJson<int?>(vehicleTypeId),
      'ownerCompanyName': serializer.toJson<String?>(ownerCompanyName),
      'driverId': serializer.toJson<int?>(driverId),
      'driverName': serializer.toJson<String?>(driverName),
      'driverContactNumber': serializer.toJson<String?>(driverContactNumber),
      'tareWeight': serializer.toJson<double?>(tareWeight),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Vehicle copyWith({
    int? id,
    String? registrationNumber,
    Value<int?> vehicleTypeId = const Value.absent(),
    Value<String?> ownerCompanyName = const Value.absent(),
    Value<int?> driverId = const Value.absent(),
    Value<String?> driverName = const Value.absent(),
    Value<String?> driverContactNumber = const Value.absent(),
    Value<double?> tareWeight = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Vehicle(
    id: id ?? this.id,
    registrationNumber: registrationNumber ?? this.registrationNumber,
    vehicleTypeId: vehicleTypeId.present
        ? vehicleTypeId.value
        : this.vehicleTypeId,
    ownerCompanyName: ownerCompanyName.present
        ? ownerCompanyName.value
        : this.ownerCompanyName,
    driverId: driverId.present ? driverId.value : this.driverId,
    driverName: driverName.present ? driverName.value : this.driverName,
    driverContactNumber: driverContactNumber.present
        ? driverContactNumber.value
        : this.driverContactNumber,
    tareWeight: tareWeight.present ? tareWeight.value : this.tareWeight,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Vehicle copyWithCompanion(VehiclesCompanion data) {
    return Vehicle(
      id: data.id.present ? data.id.value : this.id,
      registrationNumber: data.registrationNumber.present
          ? data.registrationNumber.value
          : this.registrationNumber,
      vehicleTypeId: data.vehicleTypeId.present
          ? data.vehicleTypeId.value
          : this.vehicleTypeId,
      ownerCompanyName: data.ownerCompanyName.present
          ? data.ownerCompanyName.value
          : this.ownerCompanyName,
      driverId: data.driverId.present ? data.driverId.value : this.driverId,
      driverName: data.driverName.present
          ? data.driverName.value
          : this.driverName,
      driverContactNumber: data.driverContactNumber.present
          ? data.driverContactNumber.value
          : this.driverContactNumber,
      tareWeight: data.tareWeight.present
          ? data.tareWeight.value
          : this.tareWeight,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Vehicle(')
          ..write('id: $id, ')
          ..write('registrationNumber: $registrationNumber, ')
          ..write('vehicleTypeId: $vehicleTypeId, ')
          ..write('ownerCompanyName: $ownerCompanyName, ')
          ..write('driverId: $driverId, ')
          ..write('driverName: $driverName, ')
          ..write('driverContactNumber: $driverContactNumber, ')
          ..write('tareWeight: $tareWeight, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    registrationNumber,
    vehicleTypeId,
    ownerCompanyName,
    driverId,
    driverName,
    driverContactNumber,
    tareWeight,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Vehicle &&
          other.id == this.id &&
          other.registrationNumber == this.registrationNumber &&
          other.vehicleTypeId == this.vehicleTypeId &&
          other.ownerCompanyName == this.ownerCompanyName &&
          other.driverId == this.driverId &&
          other.driverName == this.driverName &&
          other.driverContactNumber == this.driverContactNumber &&
          other.tareWeight == this.tareWeight &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class VehiclesCompanion extends UpdateCompanion<Vehicle> {
  final Value<int> id;
  final Value<String> registrationNumber;
  final Value<int?> vehicleTypeId;
  final Value<String?> ownerCompanyName;
  final Value<int?> driverId;
  final Value<String?> driverName;
  final Value<String?> driverContactNumber;
  final Value<double?> tareWeight;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const VehiclesCompanion({
    this.id = const Value.absent(),
    this.registrationNumber = const Value.absent(),
    this.vehicleTypeId = const Value.absent(),
    this.ownerCompanyName = const Value.absent(),
    this.driverId = const Value.absent(),
    this.driverName = const Value.absent(),
    this.driverContactNumber = const Value.absent(),
    this.tareWeight = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  VehiclesCompanion.insert({
    this.id = const Value.absent(),
    required String registrationNumber,
    this.vehicleTypeId = const Value.absent(),
    this.ownerCompanyName = const Value.absent(),
    this.driverId = const Value.absent(),
    this.driverName = const Value.absent(),
    this.driverContactNumber = const Value.absent(),
    this.tareWeight = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : registrationNumber = Value(registrationNumber);
  static Insertable<Vehicle> custom({
    Expression<int>? id,
    Expression<String>? registrationNumber,
    Expression<int>? vehicleTypeId,
    Expression<String>? ownerCompanyName,
    Expression<int>? driverId,
    Expression<String>? driverName,
    Expression<String>? driverContactNumber,
    Expression<double>? tareWeight,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (registrationNumber != null) 'registration_number': registrationNumber,
      if (vehicleTypeId != null) 'vehicle_type_id': vehicleTypeId,
      if (ownerCompanyName != null) 'owner_company_name': ownerCompanyName,
      if (driverId != null) 'driver_id': driverId,
      if (driverName != null) 'driver_name': driverName,
      if (driverContactNumber != null)
        'driver_contact_number': driverContactNumber,
      if (tareWeight != null) 'tare_weight': tareWeight,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  VehiclesCompanion copyWith({
    Value<int>? id,
    Value<String>? registrationNumber,
    Value<int?>? vehicleTypeId,
    Value<String?>? ownerCompanyName,
    Value<int?>? driverId,
    Value<String?>? driverName,
    Value<String?>? driverContactNumber,
    Value<double?>? tareWeight,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return VehiclesCompanion(
      id: id ?? this.id,
      registrationNumber: registrationNumber ?? this.registrationNumber,
      vehicleTypeId: vehicleTypeId ?? this.vehicleTypeId,
      ownerCompanyName: ownerCompanyName ?? this.ownerCompanyName,
      driverId: driverId ?? this.driverId,
      driverName: driverName ?? this.driverName,
      driverContactNumber: driverContactNumber ?? this.driverContactNumber,
      tareWeight: tareWeight ?? this.tareWeight,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (registrationNumber.present) {
      map['registration_number'] = Variable<String>(registrationNumber.value);
    }
    if (vehicleTypeId.present) {
      map['vehicle_type_id'] = Variable<int>(vehicleTypeId.value);
    }
    if (ownerCompanyName.present) {
      map['owner_company_name'] = Variable<String>(ownerCompanyName.value);
    }
    if (driverId.present) {
      map['driver_id'] = Variable<int>(driverId.value);
    }
    if (driverName.present) {
      map['driver_name'] = Variable<String>(driverName.value);
    }
    if (driverContactNumber.present) {
      map['driver_contact_number'] = Variable<String>(
        driverContactNumber.value,
      );
    }
    if (tareWeight.present) {
      map['tare_weight'] = Variable<double>(tareWeight.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehiclesCompanion(')
          ..write('id: $id, ')
          ..write('registrationNumber: $registrationNumber, ')
          ..write('vehicleTypeId: $vehicleTypeId, ')
          ..write('ownerCompanyName: $ownerCompanyName, ')
          ..write('driverId: $driverId, ')
          ..write('driverName: $driverName, ')
          ..write('driverContactNumber: $driverContactNumber, ')
          ..write('tareWeight: $tareWeight, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $MaterialsTable extends Materials
    with TableInfo<$MaterialsTable, Material> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MaterialsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _materialCodeMeta = const VerificationMeta(
    'materialCode',
  );
  @override
  late final GeneratedColumn<String> materialCode = GeneratedColumn<String>(
    'material_code',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _materialNameMeta = const VerificationMeta(
    'materialName',
  );
  @override
  late final GeneratedColumn<String> materialName = GeneratedColumn<String>(
    'material_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hsnSacCodeMeta = const VerificationMeta(
    'hsnSacCode',
  );
  @override
  late final GeneratedColumn<String> hsnSacCode = GeneratedColumn<String>(
    'hsn_sac_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratePerUnitMeta = const VerificationMeta(
    'ratePerUnit',
  );
  @override
  late final GeneratedColumn<double> ratePerUnit = GeneratedColumn<double>(
    'rate_per_unit',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    materialCode,
    materialName,
    category,
    hsnSacCode,
    ratePerUnit,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'materials';
  @override
  VerificationContext validateIntegrity(
    Insertable<Material> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('material_code')) {
      context.handle(
        _materialCodeMeta,
        materialCode.isAcceptableOrUnknown(
          data['material_code']!,
          _materialCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_materialCodeMeta);
    }
    if (data.containsKey('material_name')) {
      context.handle(
        _materialNameMeta,
        materialName.isAcceptableOrUnknown(
          data['material_name']!,
          _materialNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_materialNameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('hsn_sac_code')) {
      context.handle(
        _hsnSacCodeMeta,
        hsnSacCode.isAcceptableOrUnknown(
          data['hsn_sac_code']!,
          _hsnSacCodeMeta,
        ),
      );
    }
    if (data.containsKey('rate_per_unit')) {
      context.handle(
        _ratePerUnitMeta,
        ratePerUnit.isAcceptableOrUnknown(
          data['rate_per_unit']!,
          _ratePerUnitMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Material map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Material(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      materialCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}material_code'],
      )!,
      materialName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}material_name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      ),
      hsnSacCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hsn_sac_code'],
      ),
      ratePerUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rate_per_unit'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MaterialsTable createAlias(String alias) {
    return $MaterialsTable(attachedDatabase, alias);
  }
}

class Material extends DataClass implements Insertable<Material> {
  final int id;
  final String materialCode;
  final String materialName;
  final String? category;
  final String? hsnSacCode;
  final double? ratePerUnit;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Material({
    required this.id,
    required this.materialCode,
    required this.materialName,
    this.category,
    this.hsnSacCode,
    this.ratePerUnit,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['material_code'] = Variable<String>(materialCode);
    map['material_name'] = Variable<String>(materialName);
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    if (!nullToAbsent || hsnSacCode != null) {
      map['hsn_sac_code'] = Variable<String>(hsnSacCode);
    }
    if (!nullToAbsent || ratePerUnit != null) {
      map['rate_per_unit'] = Variable<double>(ratePerUnit);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MaterialsCompanion toCompanion(bool nullToAbsent) {
    return MaterialsCompanion(
      id: Value(id),
      materialCode: Value(materialCode),
      materialName: Value(materialName),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      hsnSacCode: hsnSacCode == null && nullToAbsent
          ? const Value.absent()
          : Value(hsnSacCode),
      ratePerUnit: ratePerUnit == null && nullToAbsent
          ? const Value.absent()
          : Value(ratePerUnit),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Material.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Material(
      id: serializer.fromJson<int>(json['id']),
      materialCode: serializer.fromJson<String>(json['materialCode']),
      materialName: serializer.fromJson<String>(json['materialName']),
      category: serializer.fromJson<String?>(json['category']),
      hsnSacCode: serializer.fromJson<String?>(json['hsnSacCode']),
      ratePerUnit: serializer.fromJson<double?>(json['ratePerUnit']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'materialCode': serializer.toJson<String>(materialCode),
      'materialName': serializer.toJson<String>(materialName),
      'category': serializer.toJson<String?>(category),
      'hsnSacCode': serializer.toJson<String?>(hsnSacCode),
      'ratePerUnit': serializer.toJson<double?>(ratePerUnit),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Material copyWith({
    int? id,
    String? materialCode,
    String? materialName,
    Value<String?> category = const Value.absent(),
    Value<String?> hsnSacCode = const Value.absent(),
    Value<double?> ratePerUnit = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Material(
    id: id ?? this.id,
    materialCode: materialCode ?? this.materialCode,
    materialName: materialName ?? this.materialName,
    category: category.present ? category.value : this.category,
    hsnSacCode: hsnSacCode.present ? hsnSacCode.value : this.hsnSacCode,
    ratePerUnit: ratePerUnit.present ? ratePerUnit.value : this.ratePerUnit,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Material copyWithCompanion(MaterialsCompanion data) {
    return Material(
      id: data.id.present ? data.id.value : this.id,
      materialCode: data.materialCode.present
          ? data.materialCode.value
          : this.materialCode,
      materialName: data.materialName.present
          ? data.materialName.value
          : this.materialName,
      category: data.category.present ? data.category.value : this.category,
      hsnSacCode: data.hsnSacCode.present
          ? data.hsnSacCode.value
          : this.hsnSacCode,
      ratePerUnit: data.ratePerUnit.present
          ? data.ratePerUnit.value
          : this.ratePerUnit,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Material(')
          ..write('id: $id, ')
          ..write('materialCode: $materialCode, ')
          ..write('materialName: $materialName, ')
          ..write('category: $category, ')
          ..write('hsnSacCode: $hsnSacCode, ')
          ..write('ratePerUnit: $ratePerUnit, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    materialCode,
    materialName,
    category,
    hsnSacCode,
    ratePerUnit,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Material &&
          other.id == this.id &&
          other.materialCode == this.materialCode &&
          other.materialName == this.materialName &&
          other.category == this.category &&
          other.hsnSacCode == this.hsnSacCode &&
          other.ratePerUnit == this.ratePerUnit &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MaterialsCompanion extends UpdateCompanion<Material> {
  final Value<int> id;
  final Value<String> materialCode;
  final Value<String> materialName;
  final Value<String?> category;
  final Value<String?> hsnSacCode;
  final Value<double?> ratePerUnit;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const MaterialsCompanion({
    this.id = const Value.absent(),
    this.materialCode = const Value.absent(),
    this.materialName = const Value.absent(),
    this.category = const Value.absent(),
    this.hsnSacCode = const Value.absent(),
    this.ratePerUnit = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MaterialsCompanion.insert({
    this.id = const Value.absent(),
    required String materialCode,
    required String materialName,
    this.category = const Value.absent(),
    this.hsnSacCode = const Value.absent(),
    this.ratePerUnit = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : materialCode = Value(materialCode),
       materialName = Value(materialName);
  static Insertable<Material> custom({
    Expression<int>? id,
    Expression<String>? materialCode,
    Expression<String>? materialName,
    Expression<String>? category,
    Expression<String>? hsnSacCode,
    Expression<double>? ratePerUnit,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (materialCode != null) 'material_code': materialCode,
      if (materialName != null) 'material_name': materialName,
      if (category != null) 'category': category,
      if (hsnSacCode != null) 'hsn_sac_code': hsnSacCode,
      if (ratePerUnit != null) 'rate_per_unit': ratePerUnit,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MaterialsCompanion copyWith({
    Value<int>? id,
    Value<String>? materialCode,
    Value<String>? materialName,
    Value<String?>? category,
    Value<String?>? hsnSacCode,
    Value<double?>? ratePerUnit,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return MaterialsCompanion(
      id: id ?? this.id,
      materialCode: materialCode ?? this.materialCode,
      materialName: materialName ?? this.materialName,
      category: category ?? this.category,
      hsnSacCode: hsnSacCode ?? this.hsnSacCode,
      ratePerUnit: ratePerUnit ?? this.ratePerUnit,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (materialCode.present) {
      map['material_code'] = Variable<String>(materialCode.value);
    }
    if (materialName.present) {
      map['material_name'] = Variable<String>(materialName.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (hsnSacCode.present) {
      map['hsn_sac_code'] = Variable<String>(hsnSacCode.value);
    }
    if (ratePerUnit.present) {
      map['rate_per_unit'] = Variable<double>(ratePerUnit.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MaterialsCompanion(')
          ..write('id: $id, ')
          ..write('materialCode: $materialCode, ')
          ..write('materialName: $materialName, ')
          ..write('category: $category, ')
          ..write('hsnSacCode: $hsnSacCode, ')
          ..write('ratePerUnit: $ratePerUnit, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $CustomersTable extends Customers
    with TableInfo<$CustomersTable, Customer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _customerCodeMeta = const VerificationMeta(
    'customerCode',
  );
  @override
  late final GeneratedColumn<String> customerCode = GeneratedColumn<String>(
    'customer_code',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _customerNameMeta = const VerificationMeta(
    'customerName',
  );
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
    'customer_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contactPersonMeta = const VerificationMeta(
    'contactPerson',
  );
  @override
  late final GeneratedColumn<String> contactPerson = GeneratedColumn<String>(
    'contact_person',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cityStateMeta = const VerificationMeta(
    'cityState',
  );
  @override
  late final GeneratedColumn<String> cityState = GeneratedColumn<String>(
    'city_state',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gstNumberMeta = const VerificationMeta(
    'gstNumber',
  );
  @override
  late final GeneratedColumn<String> gstNumber = GeneratedColumn<String>(
    'gst_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    customerCode,
    customerName,
    contactPerson,
    phoneNumber,
    email,
    address,
    cityState,
    gstNumber,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'customers';
  @override
  VerificationContext validateIntegrity(
    Insertable<Customer> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('customer_code')) {
      context.handle(
        _customerCodeMeta,
        customerCode.isAcceptableOrUnknown(
          data['customer_code']!,
          _customerCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerCodeMeta);
    }
    if (data.containsKey('customer_name')) {
      context.handle(
        _customerNameMeta,
        customerName.isAcceptableOrUnknown(
          data['customer_name']!,
          _customerNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerNameMeta);
    }
    if (data.containsKey('contact_person')) {
      context.handle(
        _contactPersonMeta,
        contactPerson.isAcceptableOrUnknown(
          data['contact_person']!,
          _contactPersonMeta,
        ),
      );
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('city_state')) {
      context.handle(
        _cityStateMeta,
        cityState.isAcceptableOrUnknown(data['city_state']!, _cityStateMeta),
      );
    }
    if (data.containsKey('gst_number')) {
      context.handle(
        _gstNumberMeta,
        gstNumber.isAcceptableOrUnknown(data['gst_number']!, _gstNumberMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Customer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Customer(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      customerCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_code'],
      )!,
      customerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_name'],
      )!,
      contactPerson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_person'],
      ),
      phoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_number'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      cityState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}city_state'],
      ),
      gstNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gst_number'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CustomersTable createAlias(String alias) {
    return $CustomersTable(attachedDatabase, alias);
  }
}

class Customer extends DataClass implements Insertable<Customer> {
  final int id;
  final String customerCode;
  final String customerName;
  final String? contactPerson;
  final String? phoneNumber;
  final String? email;
  final String? address;
  final String? cityState;
  final String? gstNumber;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Customer({
    required this.id,
    required this.customerCode,
    required this.customerName,
    this.contactPerson,
    this.phoneNumber,
    this.email,
    this.address,
    this.cityState,
    this.gstNumber,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['customer_code'] = Variable<String>(customerCode);
    map['customer_name'] = Variable<String>(customerName);
    if (!nullToAbsent || contactPerson != null) {
      map['contact_person'] = Variable<String>(contactPerson);
    }
    if (!nullToAbsent || phoneNumber != null) {
      map['phone_number'] = Variable<String>(phoneNumber);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || cityState != null) {
      map['city_state'] = Variable<String>(cityState);
    }
    if (!nullToAbsent || gstNumber != null) {
      map['gst_number'] = Variable<String>(gstNumber);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CustomersCompanion toCompanion(bool nullToAbsent) {
    return CustomersCompanion(
      id: Value(id),
      customerCode: Value(customerCode),
      customerName: Value(customerName),
      contactPerson: contactPerson == null && nullToAbsent
          ? const Value.absent()
          : Value(contactPerson),
      phoneNumber: phoneNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(phoneNumber),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      cityState: cityState == null && nullToAbsent
          ? const Value.absent()
          : Value(cityState),
      gstNumber: gstNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(gstNumber),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Customer.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Customer(
      id: serializer.fromJson<int>(json['id']),
      customerCode: serializer.fromJson<String>(json['customerCode']),
      customerName: serializer.fromJson<String>(json['customerName']),
      contactPerson: serializer.fromJson<String?>(json['contactPerson']),
      phoneNumber: serializer.fromJson<String?>(json['phoneNumber']),
      email: serializer.fromJson<String?>(json['email']),
      address: serializer.fromJson<String?>(json['address']),
      cityState: serializer.fromJson<String?>(json['cityState']),
      gstNumber: serializer.fromJson<String?>(json['gstNumber']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'customerCode': serializer.toJson<String>(customerCode),
      'customerName': serializer.toJson<String>(customerName),
      'contactPerson': serializer.toJson<String?>(contactPerson),
      'phoneNumber': serializer.toJson<String?>(phoneNumber),
      'email': serializer.toJson<String?>(email),
      'address': serializer.toJson<String?>(address),
      'cityState': serializer.toJson<String?>(cityState),
      'gstNumber': serializer.toJson<String?>(gstNumber),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Customer copyWith({
    int? id,
    String? customerCode,
    String? customerName,
    Value<String?> contactPerson = const Value.absent(),
    Value<String?> phoneNumber = const Value.absent(),
    Value<String?> email = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> cityState = const Value.absent(),
    Value<String?> gstNumber = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Customer(
    id: id ?? this.id,
    customerCode: customerCode ?? this.customerCode,
    customerName: customerName ?? this.customerName,
    contactPerson: contactPerson.present
        ? contactPerson.value
        : this.contactPerson,
    phoneNumber: phoneNumber.present ? phoneNumber.value : this.phoneNumber,
    email: email.present ? email.value : this.email,
    address: address.present ? address.value : this.address,
    cityState: cityState.present ? cityState.value : this.cityState,
    gstNumber: gstNumber.present ? gstNumber.value : this.gstNumber,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Customer copyWithCompanion(CustomersCompanion data) {
    return Customer(
      id: data.id.present ? data.id.value : this.id,
      customerCode: data.customerCode.present
          ? data.customerCode.value
          : this.customerCode,
      customerName: data.customerName.present
          ? data.customerName.value
          : this.customerName,
      contactPerson: data.contactPerson.present
          ? data.contactPerson.value
          : this.contactPerson,
      phoneNumber: data.phoneNumber.present
          ? data.phoneNumber.value
          : this.phoneNumber,
      email: data.email.present ? data.email.value : this.email,
      address: data.address.present ? data.address.value : this.address,
      cityState: data.cityState.present ? data.cityState.value : this.cityState,
      gstNumber: data.gstNumber.present ? data.gstNumber.value : this.gstNumber,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Customer(')
          ..write('id: $id, ')
          ..write('customerCode: $customerCode, ')
          ..write('customerName: $customerName, ')
          ..write('contactPerson: $contactPerson, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('cityState: $cityState, ')
          ..write('gstNumber: $gstNumber, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    customerCode,
    customerName,
    contactPerson,
    phoneNumber,
    email,
    address,
    cityState,
    gstNumber,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Customer &&
          other.id == this.id &&
          other.customerCode == this.customerCode &&
          other.customerName == this.customerName &&
          other.contactPerson == this.contactPerson &&
          other.phoneNumber == this.phoneNumber &&
          other.email == this.email &&
          other.address == this.address &&
          other.cityState == this.cityState &&
          other.gstNumber == this.gstNumber &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CustomersCompanion extends UpdateCompanion<Customer> {
  final Value<int> id;
  final Value<String> customerCode;
  final Value<String> customerName;
  final Value<String?> contactPerson;
  final Value<String?> phoneNumber;
  final Value<String?> email;
  final Value<String?> address;
  final Value<String?> cityState;
  final Value<String?> gstNumber;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const CustomersCompanion({
    this.id = const Value.absent(),
    this.customerCode = const Value.absent(),
    this.customerName = const Value.absent(),
    this.contactPerson = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.cityState = const Value.absent(),
    this.gstNumber = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  CustomersCompanion.insert({
    this.id = const Value.absent(),
    required String customerCode,
    required String customerName,
    this.contactPerson = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.cityState = const Value.absent(),
    this.gstNumber = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : customerCode = Value(customerCode),
       customerName = Value(customerName);
  static Insertable<Customer> custom({
    Expression<int>? id,
    Expression<String>? customerCode,
    Expression<String>? customerName,
    Expression<String>? contactPerson,
    Expression<String>? phoneNumber,
    Expression<String>? email,
    Expression<String>? address,
    Expression<String>? cityState,
    Expression<String>? gstNumber,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (customerCode != null) 'customer_code': customerCode,
      if (customerName != null) 'customer_name': customerName,
      if (contactPerson != null) 'contact_person': contactPerson,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (email != null) 'email': email,
      if (address != null) 'address': address,
      if (cityState != null) 'city_state': cityState,
      if (gstNumber != null) 'gst_number': gstNumber,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  CustomersCompanion copyWith({
    Value<int>? id,
    Value<String>? customerCode,
    Value<String>? customerName,
    Value<String?>? contactPerson,
    Value<String?>? phoneNumber,
    Value<String?>? email,
    Value<String?>? address,
    Value<String?>? cityState,
    Value<String?>? gstNumber,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return CustomersCompanion(
      id: id ?? this.id,
      customerCode: customerCode ?? this.customerCode,
      customerName: customerName ?? this.customerName,
      contactPerson: contactPerson ?? this.contactPerson,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      address: address ?? this.address,
      cityState: cityState ?? this.cityState,
      gstNumber: gstNumber ?? this.gstNumber,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (customerCode.present) {
      map['customer_code'] = Variable<String>(customerCode.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (contactPerson.present) {
      map['contact_person'] = Variable<String>(contactPerson.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (cityState.present) {
      map['city_state'] = Variable<String>(cityState.value);
    }
    if (gstNumber.present) {
      map['gst_number'] = Variable<String>(gstNumber.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomersCompanion(')
          ..write('id: $id, ')
          ..write('customerCode: $customerCode, ')
          ..write('customerName: $customerName, ')
          ..write('contactPerson: $contactPerson, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('cityState: $cityState, ')
          ..write('gstNumber: $gstNumber, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SuppliersTable extends Suppliers
    with TableInfo<$SuppliersTable, Supplier> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SuppliersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _supplierCodeMeta = const VerificationMeta(
    'supplierCode',
  );
  @override
  late final GeneratedColumn<String> supplierCode = GeneratedColumn<String>(
    'supplier_code',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _supplierNameMeta = const VerificationMeta(
    'supplierName',
  );
  @override
  late final GeneratedColumn<String> supplierName = GeneratedColumn<String>(
    'supplier_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contactPersonMeta = const VerificationMeta(
    'contactPerson',
  );
  @override
  late final GeneratedColumn<String> contactPerson = GeneratedColumn<String>(
    'contact_person',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cityStateMeta = const VerificationMeta(
    'cityState',
  );
  @override
  late final GeneratedColumn<String> cityState = GeneratedColumn<String>(
    'city_state',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gstNumberMeta = const VerificationMeta(
    'gstNumber',
  );
  @override
  late final GeneratedColumn<String> gstNumber = GeneratedColumn<String>(
    'gst_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    supplierCode,
    supplierName,
    contactPerson,
    phoneNumber,
    email,
    address,
    cityState,
    gstNumber,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'suppliers';
  @override
  VerificationContext validateIntegrity(
    Insertable<Supplier> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('supplier_code')) {
      context.handle(
        _supplierCodeMeta,
        supplierCode.isAcceptableOrUnknown(
          data['supplier_code']!,
          _supplierCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_supplierCodeMeta);
    }
    if (data.containsKey('supplier_name')) {
      context.handle(
        _supplierNameMeta,
        supplierName.isAcceptableOrUnknown(
          data['supplier_name']!,
          _supplierNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_supplierNameMeta);
    }
    if (data.containsKey('contact_person')) {
      context.handle(
        _contactPersonMeta,
        contactPerson.isAcceptableOrUnknown(
          data['contact_person']!,
          _contactPersonMeta,
        ),
      );
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('city_state')) {
      context.handle(
        _cityStateMeta,
        cityState.isAcceptableOrUnknown(data['city_state']!, _cityStateMeta),
      );
    }
    if (data.containsKey('gst_number')) {
      context.handle(
        _gstNumberMeta,
        gstNumber.isAcceptableOrUnknown(data['gst_number']!, _gstNumberMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Supplier map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Supplier(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      supplierCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supplier_code'],
      )!,
      supplierName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supplier_name'],
      )!,
      contactPerson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_person'],
      ),
      phoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_number'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      cityState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}city_state'],
      ),
      gstNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gst_number'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SuppliersTable createAlias(String alias) {
    return $SuppliersTable(attachedDatabase, alias);
  }
}

class Supplier extends DataClass implements Insertable<Supplier> {
  final int id;
  final String supplierCode;
  final String supplierName;
  final String? contactPerson;
  final String? phoneNumber;
  final String? email;
  final String? address;
  final String? cityState;
  final String? gstNumber;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Supplier({
    required this.id,
    required this.supplierCode,
    required this.supplierName,
    this.contactPerson,
    this.phoneNumber,
    this.email,
    this.address,
    this.cityState,
    this.gstNumber,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['supplier_code'] = Variable<String>(supplierCode);
    map['supplier_name'] = Variable<String>(supplierName);
    if (!nullToAbsent || contactPerson != null) {
      map['contact_person'] = Variable<String>(contactPerson);
    }
    if (!nullToAbsent || phoneNumber != null) {
      map['phone_number'] = Variable<String>(phoneNumber);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || cityState != null) {
      map['city_state'] = Variable<String>(cityState);
    }
    if (!nullToAbsent || gstNumber != null) {
      map['gst_number'] = Variable<String>(gstNumber);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SuppliersCompanion toCompanion(bool nullToAbsent) {
    return SuppliersCompanion(
      id: Value(id),
      supplierCode: Value(supplierCode),
      supplierName: Value(supplierName),
      contactPerson: contactPerson == null && nullToAbsent
          ? const Value.absent()
          : Value(contactPerson),
      phoneNumber: phoneNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(phoneNumber),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      cityState: cityState == null && nullToAbsent
          ? const Value.absent()
          : Value(cityState),
      gstNumber: gstNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(gstNumber),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Supplier.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Supplier(
      id: serializer.fromJson<int>(json['id']),
      supplierCode: serializer.fromJson<String>(json['supplierCode']),
      supplierName: serializer.fromJson<String>(json['supplierName']),
      contactPerson: serializer.fromJson<String?>(json['contactPerson']),
      phoneNumber: serializer.fromJson<String?>(json['phoneNumber']),
      email: serializer.fromJson<String?>(json['email']),
      address: serializer.fromJson<String?>(json['address']),
      cityState: serializer.fromJson<String?>(json['cityState']),
      gstNumber: serializer.fromJson<String?>(json['gstNumber']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'supplierCode': serializer.toJson<String>(supplierCode),
      'supplierName': serializer.toJson<String>(supplierName),
      'contactPerson': serializer.toJson<String?>(contactPerson),
      'phoneNumber': serializer.toJson<String?>(phoneNumber),
      'email': serializer.toJson<String?>(email),
      'address': serializer.toJson<String?>(address),
      'cityState': serializer.toJson<String?>(cityState),
      'gstNumber': serializer.toJson<String?>(gstNumber),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Supplier copyWith({
    int? id,
    String? supplierCode,
    String? supplierName,
    Value<String?> contactPerson = const Value.absent(),
    Value<String?> phoneNumber = const Value.absent(),
    Value<String?> email = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> cityState = const Value.absent(),
    Value<String?> gstNumber = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Supplier(
    id: id ?? this.id,
    supplierCode: supplierCode ?? this.supplierCode,
    supplierName: supplierName ?? this.supplierName,
    contactPerson: contactPerson.present
        ? contactPerson.value
        : this.contactPerson,
    phoneNumber: phoneNumber.present ? phoneNumber.value : this.phoneNumber,
    email: email.present ? email.value : this.email,
    address: address.present ? address.value : this.address,
    cityState: cityState.present ? cityState.value : this.cityState,
    gstNumber: gstNumber.present ? gstNumber.value : this.gstNumber,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Supplier copyWithCompanion(SuppliersCompanion data) {
    return Supplier(
      id: data.id.present ? data.id.value : this.id,
      supplierCode: data.supplierCode.present
          ? data.supplierCode.value
          : this.supplierCode,
      supplierName: data.supplierName.present
          ? data.supplierName.value
          : this.supplierName,
      contactPerson: data.contactPerson.present
          ? data.contactPerson.value
          : this.contactPerson,
      phoneNumber: data.phoneNumber.present
          ? data.phoneNumber.value
          : this.phoneNumber,
      email: data.email.present ? data.email.value : this.email,
      address: data.address.present ? data.address.value : this.address,
      cityState: data.cityState.present ? data.cityState.value : this.cityState,
      gstNumber: data.gstNumber.present ? data.gstNumber.value : this.gstNumber,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Supplier(')
          ..write('id: $id, ')
          ..write('supplierCode: $supplierCode, ')
          ..write('supplierName: $supplierName, ')
          ..write('contactPerson: $contactPerson, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('cityState: $cityState, ')
          ..write('gstNumber: $gstNumber, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    supplierCode,
    supplierName,
    contactPerson,
    phoneNumber,
    email,
    address,
    cityState,
    gstNumber,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Supplier &&
          other.id == this.id &&
          other.supplierCode == this.supplierCode &&
          other.supplierName == this.supplierName &&
          other.contactPerson == this.contactPerson &&
          other.phoneNumber == this.phoneNumber &&
          other.email == this.email &&
          other.address == this.address &&
          other.cityState == this.cityState &&
          other.gstNumber == this.gstNumber &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SuppliersCompanion extends UpdateCompanion<Supplier> {
  final Value<int> id;
  final Value<String> supplierCode;
  final Value<String> supplierName;
  final Value<String?> contactPerson;
  final Value<String?> phoneNumber;
  final Value<String?> email;
  final Value<String?> address;
  final Value<String?> cityState;
  final Value<String?> gstNumber;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const SuppliersCompanion({
    this.id = const Value.absent(),
    this.supplierCode = const Value.absent(),
    this.supplierName = const Value.absent(),
    this.contactPerson = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.cityState = const Value.absent(),
    this.gstNumber = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SuppliersCompanion.insert({
    this.id = const Value.absent(),
    required String supplierCode,
    required String supplierName,
    this.contactPerson = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.cityState = const Value.absent(),
    this.gstNumber = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : supplierCode = Value(supplierCode),
       supplierName = Value(supplierName);
  static Insertable<Supplier> custom({
    Expression<int>? id,
    Expression<String>? supplierCode,
    Expression<String>? supplierName,
    Expression<String>? contactPerson,
    Expression<String>? phoneNumber,
    Expression<String>? email,
    Expression<String>? address,
    Expression<String>? cityState,
    Expression<String>? gstNumber,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (supplierCode != null) 'supplier_code': supplierCode,
      if (supplierName != null) 'supplier_name': supplierName,
      if (contactPerson != null) 'contact_person': contactPerson,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (email != null) 'email': email,
      if (address != null) 'address': address,
      if (cityState != null) 'city_state': cityState,
      if (gstNumber != null) 'gst_number': gstNumber,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SuppliersCompanion copyWith({
    Value<int>? id,
    Value<String>? supplierCode,
    Value<String>? supplierName,
    Value<String?>? contactPerson,
    Value<String?>? phoneNumber,
    Value<String?>? email,
    Value<String?>? address,
    Value<String?>? cityState,
    Value<String?>? gstNumber,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return SuppliersCompanion(
      id: id ?? this.id,
      supplierCode: supplierCode ?? this.supplierCode,
      supplierName: supplierName ?? this.supplierName,
      contactPerson: contactPerson ?? this.contactPerson,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      address: address ?? this.address,
      cityState: cityState ?? this.cityState,
      gstNumber: gstNumber ?? this.gstNumber,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (supplierCode.present) {
      map['supplier_code'] = Variable<String>(supplierCode.value);
    }
    if (supplierName.present) {
      map['supplier_name'] = Variable<String>(supplierName.value);
    }
    if (contactPerson.present) {
      map['contact_person'] = Variable<String>(contactPerson.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (cityState.present) {
      map['city_state'] = Variable<String>(cityState.value);
    }
    if (gstNumber.present) {
      map['gst_number'] = Variable<String>(gstNumber.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SuppliersCompanion(')
          ..write('id: $id, ')
          ..write('supplierCode: $supplierCode, ')
          ..write('supplierName: $supplierName, ')
          ..write('contactPerson: $contactPerson, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('cityState: $cityState, ')
          ..write('gstNumber: $gstNumber, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $LocationsTable extends Locations
    with TableInfo<$LocationsTable, Location> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _branchCodeMeta = const VerificationMeta(
    'branchCode',
  );
  @override
  late final GeneratedColumn<String> branchCode = GeneratedColumn<String>(
    'branch_code',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _branchNameMeta = const VerificationMeta(
    'branchName',
  );
  @override
  late final GeneratedColumn<String> branchName = GeneratedColumn<String>(
    'branch_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weighbridgeCapacityMeta =
      const VerificationMeta('weighbridgeCapacity');
  @override
  late final GeneratedColumn<double> weighbridgeCapacity =
      GeneratedColumn<double>(
        'weighbridge_capacity',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _contactPersonMeta = const VerificationMeta(
    'contactPerson',
  );
  @override
  late final GeneratedColumn<String> contactPerson = GeneratedColumn<String>(
    'contact_person',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    branchCode,
    branchName,
    address,
    weighbridgeCapacity,
    contactPerson,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'locations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Location> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('branch_code')) {
      context.handle(
        _branchCodeMeta,
        branchCode.isAcceptableOrUnknown(data['branch_code']!, _branchCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_branchCodeMeta);
    }
    if (data.containsKey('branch_name')) {
      context.handle(
        _branchNameMeta,
        branchName.isAcceptableOrUnknown(data['branch_name']!, _branchNameMeta),
      );
    } else if (isInserting) {
      context.missing(_branchNameMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('weighbridge_capacity')) {
      context.handle(
        _weighbridgeCapacityMeta,
        weighbridgeCapacity.isAcceptableOrUnknown(
          data['weighbridge_capacity']!,
          _weighbridgeCapacityMeta,
        ),
      );
    }
    if (data.containsKey('contact_person')) {
      context.handle(
        _contactPersonMeta,
        contactPerson.isAcceptableOrUnknown(
          data['contact_person']!,
          _contactPersonMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Location map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Location(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      branchCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}branch_code'],
      )!,
      branchName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}branch_name'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      weighbridgeCapacity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weighbridge_capacity'],
      ),
      contactPerson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_person'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LocationsTable createAlias(String alias) {
    return $LocationsTable(attachedDatabase, alias);
  }
}

class Location extends DataClass implements Insertable<Location> {
  final int id;
  final String branchCode;
  final String branchName;
  final String? address;
  final double? weighbridgeCapacity;
  final String? contactPerson;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Location({
    required this.id,
    required this.branchCode,
    required this.branchName,
    this.address,
    this.weighbridgeCapacity,
    this.contactPerson,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['branch_code'] = Variable<String>(branchCode);
    map['branch_name'] = Variable<String>(branchName);
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || weighbridgeCapacity != null) {
      map['weighbridge_capacity'] = Variable<double>(weighbridgeCapacity);
    }
    if (!nullToAbsent || contactPerson != null) {
      map['contact_person'] = Variable<String>(contactPerson);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LocationsCompanion toCompanion(bool nullToAbsent) {
    return LocationsCompanion(
      id: Value(id),
      branchCode: Value(branchCode),
      branchName: Value(branchName),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      weighbridgeCapacity: weighbridgeCapacity == null && nullToAbsent
          ? const Value.absent()
          : Value(weighbridgeCapacity),
      contactPerson: contactPerson == null && nullToAbsent
          ? const Value.absent()
          : Value(contactPerson),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Location.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Location(
      id: serializer.fromJson<int>(json['id']),
      branchCode: serializer.fromJson<String>(json['branchCode']),
      branchName: serializer.fromJson<String>(json['branchName']),
      address: serializer.fromJson<String?>(json['address']),
      weighbridgeCapacity: serializer.fromJson<double?>(
        json['weighbridgeCapacity'],
      ),
      contactPerson: serializer.fromJson<String?>(json['contactPerson']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'branchCode': serializer.toJson<String>(branchCode),
      'branchName': serializer.toJson<String>(branchName),
      'address': serializer.toJson<String?>(address),
      'weighbridgeCapacity': serializer.toJson<double?>(weighbridgeCapacity),
      'contactPerson': serializer.toJson<String?>(contactPerson),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Location copyWith({
    int? id,
    String? branchCode,
    String? branchName,
    Value<String?> address = const Value.absent(),
    Value<double?> weighbridgeCapacity = const Value.absent(),
    Value<String?> contactPerson = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Location(
    id: id ?? this.id,
    branchCode: branchCode ?? this.branchCode,
    branchName: branchName ?? this.branchName,
    address: address.present ? address.value : this.address,
    weighbridgeCapacity: weighbridgeCapacity.present
        ? weighbridgeCapacity.value
        : this.weighbridgeCapacity,
    contactPerson: contactPerson.present
        ? contactPerson.value
        : this.contactPerson,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Location copyWithCompanion(LocationsCompanion data) {
    return Location(
      id: data.id.present ? data.id.value : this.id,
      branchCode: data.branchCode.present
          ? data.branchCode.value
          : this.branchCode,
      branchName: data.branchName.present
          ? data.branchName.value
          : this.branchName,
      address: data.address.present ? data.address.value : this.address,
      weighbridgeCapacity: data.weighbridgeCapacity.present
          ? data.weighbridgeCapacity.value
          : this.weighbridgeCapacity,
      contactPerson: data.contactPerson.present
          ? data.contactPerson.value
          : this.contactPerson,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Location(')
          ..write('id: $id, ')
          ..write('branchCode: $branchCode, ')
          ..write('branchName: $branchName, ')
          ..write('address: $address, ')
          ..write('weighbridgeCapacity: $weighbridgeCapacity, ')
          ..write('contactPerson: $contactPerson, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    branchCode,
    branchName,
    address,
    weighbridgeCapacity,
    contactPerson,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Location &&
          other.id == this.id &&
          other.branchCode == this.branchCode &&
          other.branchName == this.branchName &&
          other.address == this.address &&
          other.weighbridgeCapacity == this.weighbridgeCapacity &&
          other.contactPerson == this.contactPerson &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LocationsCompanion extends UpdateCompanion<Location> {
  final Value<int> id;
  final Value<String> branchCode;
  final Value<String> branchName;
  final Value<String?> address;
  final Value<double?> weighbridgeCapacity;
  final Value<String?> contactPerson;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const LocationsCompanion({
    this.id = const Value.absent(),
    this.branchCode = const Value.absent(),
    this.branchName = const Value.absent(),
    this.address = const Value.absent(),
    this.weighbridgeCapacity = const Value.absent(),
    this.contactPerson = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  LocationsCompanion.insert({
    this.id = const Value.absent(),
    required String branchCode,
    required String branchName,
    this.address = const Value.absent(),
    this.weighbridgeCapacity = const Value.absent(),
    this.contactPerson = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : branchCode = Value(branchCode),
       branchName = Value(branchName);
  static Insertable<Location> custom({
    Expression<int>? id,
    Expression<String>? branchCode,
    Expression<String>? branchName,
    Expression<String>? address,
    Expression<double>? weighbridgeCapacity,
    Expression<String>? contactPerson,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (branchCode != null) 'branch_code': branchCode,
      if (branchName != null) 'branch_name': branchName,
      if (address != null) 'address': address,
      if (weighbridgeCapacity != null)
        'weighbridge_capacity': weighbridgeCapacity,
      if (contactPerson != null) 'contact_person': contactPerson,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  LocationsCompanion copyWith({
    Value<int>? id,
    Value<String>? branchCode,
    Value<String>? branchName,
    Value<String?>? address,
    Value<double?>? weighbridgeCapacity,
    Value<String?>? contactPerson,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return LocationsCompanion(
      id: id ?? this.id,
      branchCode: branchCode ?? this.branchCode,
      branchName: branchName ?? this.branchName,
      address: address ?? this.address,
      weighbridgeCapacity: weighbridgeCapacity ?? this.weighbridgeCapacity,
      contactPerson: contactPerson ?? this.contactPerson,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (branchCode.present) {
      map['branch_code'] = Variable<String>(branchCode.value);
    }
    if (branchName.present) {
      map['branch_name'] = Variable<String>(branchName.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (weighbridgeCapacity.present) {
      map['weighbridge_capacity'] = Variable<double>(weighbridgeCapacity.value);
    }
    if (contactPerson.present) {
      map['contact_person'] = Variable<String>(contactPerson.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocationsCompanion(')
          ..write('id: $id, ')
          ..write('branchCode: $branchCode, ')
          ..write('branchName: $branchName, ')
          ..write('address: $address, ')
          ..write('weighbridgeCapacity: $weighbridgeCapacity, ')
          ..write('contactPerson: $contactPerson, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $TransportersTable extends Transporters
    with TableInfo<$TransportersTable, Transporter> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransportersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _transporterCodeMeta = const VerificationMeta(
    'transporterCode',
  );
  @override
  late final GeneratedColumn<String> transporterCode = GeneratedColumn<String>(
    'transporter_code',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _transporterNameMeta = const VerificationMeta(
    'transporterName',
  );
  @override
  late final GeneratedColumn<String> transporterName = GeneratedColumn<String>(
    'transporter_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contactPersonMeta = const VerificationMeta(
    'contactPerson',
  );
  @override
  late final GeneratedColumn<String> contactPerson = GeneratedColumn<String>(
    'contact_person',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneEmailMeta = const VerificationMeta(
    'phoneEmail',
  );
  @override
  late final GeneratedColumn<String> phoneEmail = GeneratedColumn<String>(
    'phone_email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gstNumberMeta = const VerificationMeta(
    'gstNumber',
  );
  @override
  late final GeneratedColumn<String> gstNumber = GeneratedColumn<String>(
    'gst_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    transporterCode,
    transporterName,
    contactPerson,
    phoneEmail,
    address,
    gstNumber,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transporters';
  @override
  VerificationContext validateIntegrity(
    Insertable<Transporter> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('transporter_code')) {
      context.handle(
        _transporterCodeMeta,
        transporterCode.isAcceptableOrUnknown(
          data['transporter_code']!,
          _transporterCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transporterCodeMeta);
    }
    if (data.containsKey('transporter_name')) {
      context.handle(
        _transporterNameMeta,
        transporterName.isAcceptableOrUnknown(
          data['transporter_name']!,
          _transporterNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transporterNameMeta);
    }
    if (data.containsKey('contact_person')) {
      context.handle(
        _contactPersonMeta,
        contactPerson.isAcceptableOrUnknown(
          data['contact_person']!,
          _contactPersonMeta,
        ),
      );
    }
    if (data.containsKey('phone_email')) {
      context.handle(
        _phoneEmailMeta,
        phoneEmail.isAcceptableOrUnknown(data['phone_email']!, _phoneEmailMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('gst_number')) {
      context.handle(
        _gstNumberMeta,
        gstNumber.isAcceptableOrUnknown(data['gst_number']!, _gstNumberMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Transporter map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transporter(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      transporterCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transporter_code'],
      )!,
      transporterName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transporter_name'],
      )!,
      contactPerson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_person'],
      ),
      phoneEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_email'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      gstNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gst_number'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TransportersTable createAlias(String alias) {
    return $TransportersTable(attachedDatabase, alias);
  }
}

class Transporter extends DataClass implements Insertable<Transporter> {
  final int id;
  final String transporterCode;
  final String transporterName;
  final String? contactPerson;
  final String? phoneEmail;
  final String? address;
  final String? gstNumber;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Transporter({
    required this.id,
    required this.transporterCode,
    required this.transporterName,
    this.contactPerson,
    this.phoneEmail,
    this.address,
    this.gstNumber,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['transporter_code'] = Variable<String>(transporterCode);
    map['transporter_name'] = Variable<String>(transporterName);
    if (!nullToAbsent || contactPerson != null) {
      map['contact_person'] = Variable<String>(contactPerson);
    }
    if (!nullToAbsent || phoneEmail != null) {
      map['phone_email'] = Variable<String>(phoneEmail);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || gstNumber != null) {
      map['gst_number'] = Variable<String>(gstNumber);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TransportersCompanion toCompanion(bool nullToAbsent) {
    return TransportersCompanion(
      id: Value(id),
      transporterCode: Value(transporterCode),
      transporterName: Value(transporterName),
      contactPerson: contactPerson == null && nullToAbsent
          ? const Value.absent()
          : Value(contactPerson),
      phoneEmail: phoneEmail == null && nullToAbsent
          ? const Value.absent()
          : Value(phoneEmail),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      gstNumber: gstNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(gstNumber),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Transporter.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transporter(
      id: serializer.fromJson<int>(json['id']),
      transporterCode: serializer.fromJson<String>(json['transporterCode']),
      transporterName: serializer.fromJson<String>(json['transporterName']),
      contactPerson: serializer.fromJson<String?>(json['contactPerson']),
      phoneEmail: serializer.fromJson<String?>(json['phoneEmail']),
      address: serializer.fromJson<String?>(json['address']),
      gstNumber: serializer.fromJson<String?>(json['gstNumber']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'transporterCode': serializer.toJson<String>(transporterCode),
      'transporterName': serializer.toJson<String>(transporterName),
      'contactPerson': serializer.toJson<String?>(contactPerson),
      'phoneEmail': serializer.toJson<String?>(phoneEmail),
      'address': serializer.toJson<String?>(address),
      'gstNumber': serializer.toJson<String?>(gstNumber),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Transporter copyWith({
    int? id,
    String? transporterCode,
    String? transporterName,
    Value<String?> contactPerson = const Value.absent(),
    Value<String?> phoneEmail = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> gstNumber = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Transporter(
    id: id ?? this.id,
    transporterCode: transporterCode ?? this.transporterCode,
    transporterName: transporterName ?? this.transporterName,
    contactPerson: contactPerson.present
        ? contactPerson.value
        : this.contactPerson,
    phoneEmail: phoneEmail.present ? phoneEmail.value : this.phoneEmail,
    address: address.present ? address.value : this.address,
    gstNumber: gstNumber.present ? gstNumber.value : this.gstNumber,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Transporter copyWithCompanion(TransportersCompanion data) {
    return Transporter(
      id: data.id.present ? data.id.value : this.id,
      transporterCode: data.transporterCode.present
          ? data.transporterCode.value
          : this.transporterCode,
      transporterName: data.transporterName.present
          ? data.transporterName.value
          : this.transporterName,
      contactPerson: data.contactPerson.present
          ? data.contactPerson.value
          : this.contactPerson,
      phoneEmail: data.phoneEmail.present
          ? data.phoneEmail.value
          : this.phoneEmail,
      address: data.address.present ? data.address.value : this.address,
      gstNumber: data.gstNumber.present ? data.gstNumber.value : this.gstNumber,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transporter(')
          ..write('id: $id, ')
          ..write('transporterCode: $transporterCode, ')
          ..write('transporterName: $transporterName, ')
          ..write('contactPerson: $contactPerson, ')
          ..write('phoneEmail: $phoneEmail, ')
          ..write('address: $address, ')
          ..write('gstNumber: $gstNumber, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    transporterCode,
    transporterName,
    contactPerson,
    phoneEmail,
    address,
    gstNumber,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transporter &&
          other.id == this.id &&
          other.transporterCode == this.transporterCode &&
          other.transporterName == this.transporterName &&
          other.contactPerson == this.contactPerson &&
          other.phoneEmail == this.phoneEmail &&
          other.address == this.address &&
          other.gstNumber == this.gstNumber &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TransportersCompanion extends UpdateCompanion<Transporter> {
  final Value<int> id;
  final Value<String> transporterCode;
  final Value<String> transporterName;
  final Value<String?> contactPerson;
  final Value<String?> phoneEmail;
  final Value<String?> address;
  final Value<String?> gstNumber;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const TransportersCompanion({
    this.id = const Value.absent(),
    this.transporterCode = const Value.absent(),
    this.transporterName = const Value.absent(),
    this.contactPerson = const Value.absent(),
    this.phoneEmail = const Value.absent(),
    this.address = const Value.absent(),
    this.gstNumber = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  TransportersCompanion.insert({
    this.id = const Value.absent(),
    required String transporterCode,
    required String transporterName,
    this.contactPerson = const Value.absent(),
    this.phoneEmail = const Value.absent(),
    this.address = const Value.absent(),
    this.gstNumber = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : transporterCode = Value(transporterCode),
       transporterName = Value(transporterName);
  static Insertable<Transporter> custom({
    Expression<int>? id,
    Expression<String>? transporterCode,
    Expression<String>? transporterName,
    Expression<String>? contactPerson,
    Expression<String>? phoneEmail,
    Expression<String>? address,
    Expression<String>? gstNumber,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (transporterCode != null) 'transporter_code': transporterCode,
      if (transporterName != null) 'transporter_name': transporterName,
      if (contactPerson != null) 'contact_person': contactPerson,
      if (phoneEmail != null) 'phone_email': phoneEmail,
      if (address != null) 'address': address,
      if (gstNumber != null) 'gst_number': gstNumber,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  TransportersCompanion copyWith({
    Value<int>? id,
    Value<String>? transporterCode,
    Value<String>? transporterName,
    Value<String?>? contactPerson,
    Value<String?>? phoneEmail,
    Value<String?>? address,
    Value<String?>? gstNumber,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return TransportersCompanion(
      id: id ?? this.id,
      transporterCode: transporterCode ?? this.transporterCode,
      transporterName: transporterName ?? this.transporterName,
      contactPerson: contactPerson ?? this.contactPerson,
      phoneEmail: phoneEmail ?? this.phoneEmail,
      address: address ?? this.address,
      gstNumber: gstNumber ?? this.gstNumber,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (transporterCode.present) {
      map['transporter_code'] = Variable<String>(transporterCode.value);
    }
    if (transporterName.present) {
      map['transporter_name'] = Variable<String>(transporterName.value);
    }
    if (contactPerson.present) {
      map['contact_person'] = Variable<String>(contactPerson.value);
    }
    if (phoneEmail.present) {
      map['phone_email'] = Variable<String>(phoneEmail.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (gstNumber.present) {
      map['gst_number'] = Variable<String>(gstNumber.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransportersCompanion(')
          ..write('id: $id, ')
          ..write('transporterCode: $transporterCode, ')
          ..write('transporterName: $transporterName, ')
          ..write('contactPerson: $contactPerson, ')
          ..write('phoneEmail: $phoneEmail, ')
          ..write('address: $address, ')
          ..write('gstNumber: $gstNumber, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $UsersTable extends Users with TableInfo<$UsersTable, User> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _passwordMeta = const VerificationMeta(
    'password',
  );
  @override
  late final GeneratedColumn<String> password = GeneratedColumn<String>(
    'password',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _assignedBranchMeta = const VerificationMeta(
    'assignedBranch',
  );
  @override
  late final GeneratedColumn<String> assignedBranch = GeneratedColumn<String>(
    'assigned_branch',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    username,
    password,
    fullName,
    role,
    email,
    phoneNumber,
    assignedBranch,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users';
  @override
  VerificationContext validateIntegrity(
    Insertable<User> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('password')) {
      context.handle(
        _passwordMeta,
        password.isAcceptableOrUnknown(data['password']!, _passwordMeta),
      );
    } else if (isInserting) {
      context.missing(_passwordMeta);
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    }
    if (data.containsKey('assigned_branch')) {
      context.handle(
        _assignedBranchMeta,
        assignedBranch.isAcceptableOrUnknown(
          data['assigned_branch']!,
          _assignedBranchMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  User map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return User(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      password: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      phoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_number'],
      ),
      assignedBranch: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}assigned_branch'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UsersTable createAlias(String alias) {
    return $UsersTable(attachedDatabase, alias);
  }
}

class User extends DataClass implements Insertable<User> {
  final int id;
  final String username;
  final String password;
  final String fullName;
  final String role;
  final String? email;
  final String? phoneNumber;
  final String? assignedBranch;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const User({
    required this.id,
    required this.username,
    required this.password,
    required this.fullName,
    required this.role,
    this.email,
    this.phoneNumber,
    this.assignedBranch,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['username'] = Variable<String>(username);
    map['password'] = Variable<String>(password);
    map['full_name'] = Variable<String>(fullName);
    map['role'] = Variable<String>(role);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || phoneNumber != null) {
      map['phone_number'] = Variable<String>(phoneNumber);
    }
    if (!nullToAbsent || assignedBranch != null) {
      map['assigned_branch'] = Variable<String>(assignedBranch);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UsersCompanion toCompanion(bool nullToAbsent) {
    return UsersCompanion(
      id: Value(id),
      username: Value(username),
      password: Value(password),
      fullName: Value(fullName),
      role: Value(role),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      phoneNumber: phoneNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(phoneNumber),
      assignedBranch: assignedBranch == null && nullToAbsent
          ? const Value.absent()
          : Value(assignedBranch),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory User.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return User(
      id: serializer.fromJson<int>(json['id']),
      username: serializer.fromJson<String>(json['username']),
      password: serializer.fromJson<String>(json['password']),
      fullName: serializer.fromJson<String>(json['fullName']),
      role: serializer.fromJson<String>(json['role']),
      email: serializer.fromJson<String?>(json['email']),
      phoneNumber: serializer.fromJson<String?>(json['phoneNumber']),
      assignedBranch: serializer.fromJson<String?>(json['assignedBranch']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'username': serializer.toJson<String>(username),
      'password': serializer.toJson<String>(password),
      'fullName': serializer.toJson<String>(fullName),
      'role': serializer.toJson<String>(role),
      'email': serializer.toJson<String?>(email),
      'phoneNumber': serializer.toJson<String?>(phoneNumber),
      'assignedBranch': serializer.toJson<String?>(assignedBranch),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  User copyWith({
    int? id,
    String? username,
    String? password,
    String? fullName,
    String? role,
    Value<String?> email = const Value.absent(),
    Value<String?> phoneNumber = const Value.absent(),
    Value<String?> assignedBranch = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => User(
    id: id ?? this.id,
    username: username ?? this.username,
    password: password ?? this.password,
    fullName: fullName ?? this.fullName,
    role: role ?? this.role,
    email: email.present ? email.value : this.email,
    phoneNumber: phoneNumber.present ? phoneNumber.value : this.phoneNumber,
    assignedBranch: assignedBranch.present
        ? assignedBranch.value
        : this.assignedBranch,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  User copyWithCompanion(UsersCompanion data) {
    return User(
      id: data.id.present ? data.id.value : this.id,
      username: data.username.present ? data.username.value : this.username,
      password: data.password.present ? data.password.value : this.password,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      role: data.role.present ? data.role.value : this.role,
      email: data.email.present ? data.email.value : this.email,
      phoneNumber: data.phoneNumber.present
          ? data.phoneNumber.value
          : this.phoneNumber,
      assignedBranch: data.assignedBranch.present
          ? data.assignedBranch.value
          : this.assignedBranch,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('User(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('fullName: $fullName, ')
          ..write('role: $role, ')
          ..write('email: $email, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('assignedBranch: $assignedBranch, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    username,
    password,
    fullName,
    role,
    email,
    phoneNumber,
    assignedBranch,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is User &&
          other.id == this.id &&
          other.username == this.username &&
          other.password == this.password &&
          other.fullName == this.fullName &&
          other.role == this.role &&
          other.email == this.email &&
          other.phoneNumber == this.phoneNumber &&
          other.assignedBranch == this.assignedBranch &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UsersCompanion extends UpdateCompanion<User> {
  final Value<int> id;
  final Value<String> username;
  final Value<String> password;
  final Value<String> fullName;
  final Value<String> role;
  final Value<String?> email;
  final Value<String?> phoneNumber;
  final Value<String?> assignedBranch;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.username = const Value.absent(),
    this.password = const Value.absent(),
    this.fullName = const Value.absent(),
    this.role = const Value.absent(),
    this.email = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.assignedBranch = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  UsersCompanion.insert({
    this.id = const Value.absent(),
    required String username,
    required String password,
    required String fullName,
    required String role,
    this.email = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.assignedBranch = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : username = Value(username),
       password = Value(password),
       fullName = Value(fullName),
       role = Value(role);
  static Insertable<User> custom({
    Expression<int>? id,
    Expression<String>? username,
    Expression<String>? password,
    Expression<String>? fullName,
    Expression<String>? role,
    Expression<String>? email,
    Expression<String>? phoneNumber,
    Expression<String>? assignedBranch,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (username != null) 'username': username,
      if (password != null) 'password': password,
      if (fullName != null) 'full_name': fullName,
      if (role != null) 'role': role,
      if (email != null) 'email': email,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (assignedBranch != null) 'assigned_branch': assignedBranch,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  UsersCompanion copyWith({
    Value<int>? id,
    Value<String>? username,
    Value<String>? password,
    Value<String>? fullName,
    Value<String>? role,
    Value<String?>? email,
    Value<String?>? phoneNumber,
    Value<String?>? assignedBranch,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return UsersCompanion(
      id: id ?? this.id,
      username: username ?? this.username,
      password: password ?? this.password,
      fullName: fullName ?? this.fullName,
      role: role ?? this.role,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      assignedBranch: assignedBranch ?? this.assignedBranch,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (password.present) {
      map['password'] = Variable<String>(password.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (assignedBranch.present) {
      map['assigned_branch'] = Variable<String>(assignedBranch.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('fullName: $fullName, ')
          ..write('role: $role, ')
          ..write('email: $email, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('assignedBranch: $assignedBranch, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $CompanySettingsTable extends CompanySettings
    with TableInfo<$CompanySettingsTable, CompanySetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CompanySettingsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _companyNameMeta = const VerificationMeta(
    'companyName',
  );
  @override
  late final GeneratedColumn<String> companyName = GeneratedColumn<String>(
    'company_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneEmailMeta = const VerificationMeta(
    'phoneEmail',
  );
  @override
  late final GeneratedColumn<String> phoneEmail = GeneratedColumn<String>(
    'phone_email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gstNumberMeta = const VerificationMeta(
    'gstNumber',
  );
  @override
  late final GeneratedColumn<String> gstNumber = GeneratedColumn<String>(
    'gst_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weighbridgeCapacityMeta =
      const VerificationMeta('weighbridgeCapacity');
  @override
  late final GeneratedColumn<double> weighbridgeCapacity =
      GeneratedColumn<double>(
        'weighbridge_capacity',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _ticketPrefixFormatMeta =
      const VerificationMeta('ticketPrefixFormat');
  @override
  late final GeneratedColumn<String> ticketPrefixFormat =
      GeneratedColumn<String>(
        'ticket_prefix_format',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _financialYearStartMeta =
      const VerificationMeta('financialYearStart');
  @override
  late final GeneratedColumn<String> financialYearStart =
      GeneratedColumn<String>(
        'financial_year_start',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    companyName,
    address,
    phoneEmail,
    gstNumber,
    weighbridgeCapacity,
    ticketPrefixFormat,
    financialYearStart,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'company_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<CompanySetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('company_name')) {
      context.handle(
        _companyNameMeta,
        companyName.isAcceptableOrUnknown(
          data['company_name']!,
          _companyNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_companyNameMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('phone_email')) {
      context.handle(
        _phoneEmailMeta,
        phoneEmail.isAcceptableOrUnknown(data['phone_email']!, _phoneEmailMeta),
      );
    }
    if (data.containsKey('gst_number')) {
      context.handle(
        _gstNumberMeta,
        gstNumber.isAcceptableOrUnknown(data['gst_number']!, _gstNumberMeta),
      );
    }
    if (data.containsKey('weighbridge_capacity')) {
      context.handle(
        _weighbridgeCapacityMeta,
        weighbridgeCapacity.isAcceptableOrUnknown(
          data['weighbridge_capacity']!,
          _weighbridgeCapacityMeta,
        ),
      );
    }
    if (data.containsKey('ticket_prefix_format')) {
      context.handle(
        _ticketPrefixFormatMeta,
        ticketPrefixFormat.isAcceptableOrUnknown(
          data['ticket_prefix_format']!,
          _ticketPrefixFormatMeta,
        ),
      );
    }
    if (data.containsKey('financial_year_start')) {
      context.handle(
        _financialYearStartMeta,
        financialYearStart.isAcceptableOrUnknown(
          data['financial_year_start']!,
          _financialYearStartMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CompanySetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CompanySetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      companyName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company_name'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      phoneEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_email'],
      ),
      gstNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gst_number'],
      ),
      weighbridgeCapacity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weighbridge_capacity'],
      ),
      ticketPrefixFormat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ticket_prefix_format'],
      ),
      financialYearStart: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}financial_year_start'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CompanySettingsTable createAlias(String alias) {
    return $CompanySettingsTable(attachedDatabase, alias);
  }
}

class CompanySetting extends DataClass implements Insertable<CompanySetting> {
  final int id;
  final String companyName;
  final String? address;
  final String? phoneEmail;
  final String? gstNumber;
  final double? weighbridgeCapacity;
  final String? ticketPrefixFormat;
  final String? financialYearStart;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CompanySetting({
    required this.id,
    required this.companyName,
    this.address,
    this.phoneEmail,
    this.gstNumber,
    this.weighbridgeCapacity,
    this.ticketPrefixFormat,
    this.financialYearStart,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['company_name'] = Variable<String>(companyName);
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || phoneEmail != null) {
      map['phone_email'] = Variable<String>(phoneEmail);
    }
    if (!nullToAbsent || gstNumber != null) {
      map['gst_number'] = Variable<String>(gstNumber);
    }
    if (!nullToAbsent || weighbridgeCapacity != null) {
      map['weighbridge_capacity'] = Variable<double>(weighbridgeCapacity);
    }
    if (!nullToAbsent || ticketPrefixFormat != null) {
      map['ticket_prefix_format'] = Variable<String>(ticketPrefixFormat);
    }
    if (!nullToAbsent || financialYearStart != null) {
      map['financial_year_start'] = Variable<String>(financialYearStart);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CompanySettingsCompanion toCompanion(bool nullToAbsent) {
    return CompanySettingsCompanion(
      id: Value(id),
      companyName: Value(companyName),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      phoneEmail: phoneEmail == null && nullToAbsent
          ? const Value.absent()
          : Value(phoneEmail),
      gstNumber: gstNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(gstNumber),
      weighbridgeCapacity: weighbridgeCapacity == null && nullToAbsent
          ? const Value.absent()
          : Value(weighbridgeCapacity),
      ticketPrefixFormat: ticketPrefixFormat == null && nullToAbsent
          ? const Value.absent()
          : Value(ticketPrefixFormat),
      financialYearStart: financialYearStart == null && nullToAbsent
          ? const Value.absent()
          : Value(financialYearStart),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CompanySetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CompanySetting(
      id: serializer.fromJson<int>(json['id']),
      companyName: serializer.fromJson<String>(json['companyName']),
      address: serializer.fromJson<String?>(json['address']),
      phoneEmail: serializer.fromJson<String?>(json['phoneEmail']),
      gstNumber: serializer.fromJson<String?>(json['gstNumber']),
      weighbridgeCapacity: serializer.fromJson<double?>(
        json['weighbridgeCapacity'],
      ),
      ticketPrefixFormat: serializer.fromJson<String?>(
        json['ticketPrefixFormat'],
      ),
      financialYearStart: serializer.fromJson<String?>(
        json['financialYearStart'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'companyName': serializer.toJson<String>(companyName),
      'address': serializer.toJson<String?>(address),
      'phoneEmail': serializer.toJson<String?>(phoneEmail),
      'gstNumber': serializer.toJson<String?>(gstNumber),
      'weighbridgeCapacity': serializer.toJson<double?>(weighbridgeCapacity),
      'ticketPrefixFormat': serializer.toJson<String?>(ticketPrefixFormat),
      'financialYearStart': serializer.toJson<String?>(financialYearStart),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CompanySetting copyWith({
    int? id,
    String? companyName,
    Value<String?> address = const Value.absent(),
    Value<String?> phoneEmail = const Value.absent(),
    Value<String?> gstNumber = const Value.absent(),
    Value<double?> weighbridgeCapacity = const Value.absent(),
    Value<String?> ticketPrefixFormat = const Value.absent(),
    Value<String?> financialYearStart = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => CompanySetting(
    id: id ?? this.id,
    companyName: companyName ?? this.companyName,
    address: address.present ? address.value : this.address,
    phoneEmail: phoneEmail.present ? phoneEmail.value : this.phoneEmail,
    gstNumber: gstNumber.present ? gstNumber.value : this.gstNumber,
    weighbridgeCapacity: weighbridgeCapacity.present
        ? weighbridgeCapacity.value
        : this.weighbridgeCapacity,
    ticketPrefixFormat: ticketPrefixFormat.present
        ? ticketPrefixFormat.value
        : this.ticketPrefixFormat,
    financialYearStart: financialYearStart.present
        ? financialYearStart.value
        : this.financialYearStart,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CompanySetting copyWithCompanion(CompanySettingsCompanion data) {
    return CompanySetting(
      id: data.id.present ? data.id.value : this.id,
      companyName: data.companyName.present
          ? data.companyName.value
          : this.companyName,
      address: data.address.present ? data.address.value : this.address,
      phoneEmail: data.phoneEmail.present
          ? data.phoneEmail.value
          : this.phoneEmail,
      gstNumber: data.gstNumber.present ? data.gstNumber.value : this.gstNumber,
      weighbridgeCapacity: data.weighbridgeCapacity.present
          ? data.weighbridgeCapacity.value
          : this.weighbridgeCapacity,
      ticketPrefixFormat: data.ticketPrefixFormat.present
          ? data.ticketPrefixFormat.value
          : this.ticketPrefixFormat,
      financialYearStart: data.financialYearStart.present
          ? data.financialYearStart.value
          : this.financialYearStart,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CompanySetting(')
          ..write('id: $id, ')
          ..write('companyName: $companyName, ')
          ..write('address: $address, ')
          ..write('phoneEmail: $phoneEmail, ')
          ..write('gstNumber: $gstNumber, ')
          ..write('weighbridgeCapacity: $weighbridgeCapacity, ')
          ..write('ticketPrefixFormat: $ticketPrefixFormat, ')
          ..write('financialYearStart: $financialYearStart, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    companyName,
    address,
    phoneEmail,
    gstNumber,
    weighbridgeCapacity,
    ticketPrefixFormat,
    financialYearStart,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CompanySetting &&
          other.id == this.id &&
          other.companyName == this.companyName &&
          other.address == this.address &&
          other.phoneEmail == this.phoneEmail &&
          other.gstNumber == this.gstNumber &&
          other.weighbridgeCapacity == this.weighbridgeCapacity &&
          other.ticketPrefixFormat == this.ticketPrefixFormat &&
          other.financialYearStart == this.financialYearStart &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CompanySettingsCompanion extends UpdateCompanion<CompanySetting> {
  final Value<int> id;
  final Value<String> companyName;
  final Value<String?> address;
  final Value<String?> phoneEmail;
  final Value<String?> gstNumber;
  final Value<double?> weighbridgeCapacity;
  final Value<String?> ticketPrefixFormat;
  final Value<String?> financialYearStart;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const CompanySettingsCompanion({
    this.id = const Value.absent(),
    this.companyName = const Value.absent(),
    this.address = const Value.absent(),
    this.phoneEmail = const Value.absent(),
    this.gstNumber = const Value.absent(),
    this.weighbridgeCapacity = const Value.absent(),
    this.ticketPrefixFormat = const Value.absent(),
    this.financialYearStart = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  CompanySettingsCompanion.insert({
    this.id = const Value.absent(),
    required String companyName,
    this.address = const Value.absent(),
    this.phoneEmail = const Value.absent(),
    this.gstNumber = const Value.absent(),
    this.weighbridgeCapacity = const Value.absent(),
    this.ticketPrefixFormat = const Value.absent(),
    this.financialYearStart = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : companyName = Value(companyName);
  static Insertable<CompanySetting> custom({
    Expression<int>? id,
    Expression<String>? companyName,
    Expression<String>? address,
    Expression<String>? phoneEmail,
    Expression<String>? gstNumber,
    Expression<double>? weighbridgeCapacity,
    Expression<String>? ticketPrefixFormat,
    Expression<String>? financialYearStart,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (companyName != null) 'company_name': companyName,
      if (address != null) 'address': address,
      if (phoneEmail != null) 'phone_email': phoneEmail,
      if (gstNumber != null) 'gst_number': gstNumber,
      if (weighbridgeCapacity != null)
        'weighbridge_capacity': weighbridgeCapacity,
      if (ticketPrefixFormat != null)
        'ticket_prefix_format': ticketPrefixFormat,
      if (financialYearStart != null)
        'financial_year_start': financialYearStart,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  CompanySettingsCompanion copyWith({
    Value<int>? id,
    Value<String>? companyName,
    Value<String?>? address,
    Value<String?>? phoneEmail,
    Value<String?>? gstNumber,
    Value<double?>? weighbridgeCapacity,
    Value<String?>? ticketPrefixFormat,
    Value<String?>? financialYearStart,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return CompanySettingsCompanion(
      id: id ?? this.id,
      companyName: companyName ?? this.companyName,
      address: address ?? this.address,
      phoneEmail: phoneEmail ?? this.phoneEmail,
      gstNumber: gstNumber ?? this.gstNumber,
      weighbridgeCapacity: weighbridgeCapacity ?? this.weighbridgeCapacity,
      ticketPrefixFormat: ticketPrefixFormat ?? this.ticketPrefixFormat,
      financialYearStart: financialYearStart ?? this.financialYearStart,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (companyName.present) {
      map['company_name'] = Variable<String>(companyName.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (phoneEmail.present) {
      map['phone_email'] = Variable<String>(phoneEmail.value);
    }
    if (gstNumber.present) {
      map['gst_number'] = Variable<String>(gstNumber.value);
    }
    if (weighbridgeCapacity.present) {
      map['weighbridge_capacity'] = Variable<double>(weighbridgeCapacity.value);
    }
    if (ticketPrefixFormat.present) {
      map['ticket_prefix_format'] = Variable<String>(ticketPrefixFormat.value);
    }
    if (financialYearStart.present) {
      map['financial_year_start'] = Variable<String>(financialYearStart.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CompanySettingsCompanion(')
          ..write('id: $id, ')
          ..write('companyName: $companyName, ')
          ..write('address: $address, ')
          ..write('phoneEmail: $phoneEmail, ')
          ..write('gstNumber: $gstNumber, ')
          ..write('weighbridgeCapacity: $weighbridgeCapacity, ')
          ..write('ticketPrefixFormat: $ticketPrefixFormat, ')
          ..write('financialYearStart: $financialYearStart, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $TicketConfigurationsTable extends TicketConfigurations
    with TableInfo<$TicketConfigurationsTable, TicketConfiguration> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TicketConfigurationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _headerTextMeta = const VerificationMeta(
    'headerText',
  );
  @override
  late final GeneratedColumn<String> headerText = GeneratedColumn<String>(
    'header_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _footerTextMeta = const VerificationMeta(
    'footerText',
  );
  @override
  late final GeneratedColumn<String> footerText = GeneratedColumn<String>(
    'footer_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _numberOfCopiesMeta = const VerificationMeta(
    'numberOfCopies',
  );
  @override
  late final GeneratedColumn<int> numberOfCopies = GeneratedColumn<int>(
    'number_of_copies',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _barcodeQrEnabledMeta = const VerificationMeta(
    'barcodeQrEnabled',
  );
  @override
  late final GeneratedColumn<bool> barcodeQrEnabled = GeneratedColumn<bool>(
    'barcode_qr_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("barcode_qr_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    headerText,
    footerText,
    numberOfCopies,
    barcodeQrEnabled,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ticket_configurations';
  @override
  VerificationContext validateIntegrity(
    Insertable<TicketConfiguration> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('header_text')) {
      context.handle(
        _headerTextMeta,
        headerText.isAcceptableOrUnknown(data['header_text']!, _headerTextMeta),
      );
    }
    if (data.containsKey('footer_text')) {
      context.handle(
        _footerTextMeta,
        footerText.isAcceptableOrUnknown(data['footer_text']!, _footerTextMeta),
      );
    }
    if (data.containsKey('number_of_copies')) {
      context.handle(
        _numberOfCopiesMeta,
        numberOfCopies.isAcceptableOrUnknown(
          data['number_of_copies']!,
          _numberOfCopiesMeta,
        ),
      );
    }
    if (data.containsKey('barcode_qr_enabled')) {
      context.handle(
        _barcodeQrEnabledMeta,
        barcodeQrEnabled.isAcceptableOrUnknown(
          data['barcode_qr_enabled']!,
          _barcodeQrEnabledMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TicketConfiguration map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TicketConfiguration(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      headerText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}header_text'],
      ),
      footerText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}footer_text'],
      ),
      numberOfCopies: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}number_of_copies'],
      )!,
      barcodeQrEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}barcode_qr_enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TicketConfigurationsTable createAlias(String alias) {
    return $TicketConfigurationsTable(attachedDatabase, alias);
  }
}

class TicketConfiguration extends DataClass
    implements Insertable<TicketConfiguration> {
  final int id;
  final String? headerText;
  final String? footerText;
  final int numberOfCopies;
  final bool barcodeQrEnabled;
  final DateTime createdAt;
  final DateTime updatedAt;
  const TicketConfiguration({
    required this.id,
    this.headerText,
    this.footerText,
    required this.numberOfCopies,
    required this.barcodeQrEnabled,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || headerText != null) {
      map['header_text'] = Variable<String>(headerText);
    }
    if (!nullToAbsent || footerText != null) {
      map['footer_text'] = Variable<String>(footerText);
    }
    map['number_of_copies'] = Variable<int>(numberOfCopies);
    map['barcode_qr_enabled'] = Variable<bool>(barcodeQrEnabled);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TicketConfigurationsCompanion toCompanion(bool nullToAbsent) {
    return TicketConfigurationsCompanion(
      id: Value(id),
      headerText: headerText == null && nullToAbsent
          ? const Value.absent()
          : Value(headerText),
      footerText: footerText == null && nullToAbsent
          ? const Value.absent()
          : Value(footerText),
      numberOfCopies: Value(numberOfCopies),
      barcodeQrEnabled: Value(barcodeQrEnabled),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory TicketConfiguration.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TicketConfiguration(
      id: serializer.fromJson<int>(json['id']),
      headerText: serializer.fromJson<String?>(json['headerText']),
      footerText: serializer.fromJson<String?>(json['footerText']),
      numberOfCopies: serializer.fromJson<int>(json['numberOfCopies']),
      barcodeQrEnabled: serializer.fromJson<bool>(json['barcodeQrEnabled']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'headerText': serializer.toJson<String?>(headerText),
      'footerText': serializer.toJson<String?>(footerText),
      'numberOfCopies': serializer.toJson<int>(numberOfCopies),
      'barcodeQrEnabled': serializer.toJson<bool>(barcodeQrEnabled),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TicketConfiguration copyWith({
    int? id,
    Value<String?> headerText = const Value.absent(),
    Value<String?> footerText = const Value.absent(),
    int? numberOfCopies,
    bool? barcodeQrEnabled,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => TicketConfiguration(
    id: id ?? this.id,
    headerText: headerText.present ? headerText.value : this.headerText,
    footerText: footerText.present ? footerText.value : this.footerText,
    numberOfCopies: numberOfCopies ?? this.numberOfCopies,
    barcodeQrEnabled: barcodeQrEnabled ?? this.barcodeQrEnabled,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TicketConfiguration copyWithCompanion(TicketConfigurationsCompanion data) {
    return TicketConfiguration(
      id: data.id.present ? data.id.value : this.id,
      headerText: data.headerText.present
          ? data.headerText.value
          : this.headerText,
      footerText: data.footerText.present
          ? data.footerText.value
          : this.footerText,
      numberOfCopies: data.numberOfCopies.present
          ? data.numberOfCopies.value
          : this.numberOfCopies,
      barcodeQrEnabled: data.barcodeQrEnabled.present
          ? data.barcodeQrEnabled.value
          : this.barcodeQrEnabled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TicketConfiguration(')
          ..write('id: $id, ')
          ..write('headerText: $headerText, ')
          ..write('footerText: $footerText, ')
          ..write('numberOfCopies: $numberOfCopies, ')
          ..write('barcodeQrEnabled: $barcodeQrEnabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    headerText,
    footerText,
    numberOfCopies,
    barcodeQrEnabled,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TicketConfiguration &&
          other.id == this.id &&
          other.headerText == this.headerText &&
          other.footerText == this.footerText &&
          other.numberOfCopies == this.numberOfCopies &&
          other.barcodeQrEnabled == this.barcodeQrEnabled &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TicketConfigurationsCompanion
    extends UpdateCompanion<TicketConfiguration> {
  final Value<int> id;
  final Value<String?> headerText;
  final Value<String?> footerText;
  final Value<int> numberOfCopies;
  final Value<bool> barcodeQrEnabled;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const TicketConfigurationsCompanion({
    this.id = const Value.absent(),
    this.headerText = const Value.absent(),
    this.footerText = const Value.absent(),
    this.numberOfCopies = const Value.absent(),
    this.barcodeQrEnabled = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  TicketConfigurationsCompanion.insert({
    this.id = const Value.absent(),
    this.headerText = const Value.absent(),
    this.footerText = const Value.absent(),
    this.numberOfCopies = const Value.absent(),
    this.barcodeQrEnabled = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  static Insertable<TicketConfiguration> custom({
    Expression<int>? id,
    Expression<String>? headerText,
    Expression<String>? footerText,
    Expression<int>? numberOfCopies,
    Expression<bool>? barcodeQrEnabled,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (headerText != null) 'header_text': headerText,
      if (footerText != null) 'footer_text': footerText,
      if (numberOfCopies != null) 'number_of_copies': numberOfCopies,
      if (barcodeQrEnabled != null) 'barcode_qr_enabled': barcodeQrEnabled,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  TicketConfigurationsCompanion copyWith({
    Value<int>? id,
    Value<String?>? headerText,
    Value<String?>? footerText,
    Value<int>? numberOfCopies,
    Value<bool>? barcodeQrEnabled,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return TicketConfigurationsCompanion(
      id: id ?? this.id,
      headerText: headerText ?? this.headerText,
      footerText: footerText ?? this.footerText,
      numberOfCopies: numberOfCopies ?? this.numberOfCopies,
      barcodeQrEnabled: barcodeQrEnabled ?? this.barcodeQrEnabled,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (headerText.present) {
      map['header_text'] = Variable<String>(headerText.value);
    }
    if (footerText.present) {
      map['footer_text'] = Variable<String>(footerText.value);
    }
    if (numberOfCopies.present) {
      map['number_of_copies'] = Variable<int>(numberOfCopies.value);
    }
    if (barcodeQrEnabled.present) {
      map['barcode_qr_enabled'] = Variable<bool>(barcodeQrEnabled.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TicketConfigurationsCompanion(')
          ..write('id: $id, ')
          ..write('headerText: $headerText, ')
          ..write('footerText: $footerText, ')
          ..write('numberOfCopies: $numberOfCopies, ')
          ..write('barcodeQrEnabled: $barcodeQrEnabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $WeighbridgesTable extends Weighbridges
    with TableInfo<$WeighbridgesTable, Weighbridge> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeighbridgesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _weighbridgeIdMeta = const VerificationMeta(
    'weighbridgeId',
  );
  @override
  late final GeneratedColumn<String> weighbridgeId = GeneratedColumn<String>(
    'weighbridge_id',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _weighbridgeNameMeta = const VerificationMeta(
    'weighbridgeName',
  );
  @override
  late final GeneratedColumn<String> weighbridgeName = GeneratedColumn<String>(
    'weighbridge_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    weighbridgeId,
    weighbridgeName,
    location,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weighbridges';
  @override
  VerificationContext validateIntegrity(
    Insertable<Weighbridge> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('weighbridge_id')) {
      context.handle(
        _weighbridgeIdMeta,
        weighbridgeId.isAcceptableOrUnknown(
          data['weighbridge_id']!,
          _weighbridgeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_weighbridgeIdMeta);
    }
    if (data.containsKey('weighbridge_name')) {
      context.handle(
        _weighbridgeNameMeta,
        weighbridgeName.isAcceptableOrUnknown(
          data['weighbridge_name']!,
          _weighbridgeNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_weighbridgeNameMeta);
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Weighbridge map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Weighbridge(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      weighbridgeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weighbridge_id'],
      )!,
      weighbridgeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weighbridge_name'],
      )!,
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $WeighbridgesTable createAlias(String alias) {
    return $WeighbridgesTable(attachedDatabase, alias);
  }
}

class Weighbridge extends DataClass implements Insertable<Weighbridge> {
  final int id;
  final String weighbridgeId;
  final String weighbridgeName;
  final String? location;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Weighbridge({
    required this.id,
    required this.weighbridgeId,
    required this.weighbridgeName,
    this.location,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['weighbridge_id'] = Variable<String>(weighbridgeId);
    map['weighbridge_name'] = Variable<String>(weighbridgeName);
    if (!nullToAbsent || location != null) {
      map['location'] = Variable<String>(location);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  WeighbridgesCompanion toCompanion(bool nullToAbsent) {
    return WeighbridgesCompanion(
      id: Value(id),
      weighbridgeId: Value(weighbridgeId),
      weighbridgeName: Value(weighbridgeName),
      location: location == null && nullToAbsent
          ? const Value.absent()
          : Value(location),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Weighbridge.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Weighbridge(
      id: serializer.fromJson<int>(json['id']),
      weighbridgeId: serializer.fromJson<String>(json['weighbridgeId']),
      weighbridgeName: serializer.fromJson<String>(json['weighbridgeName']),
      location: serializer.fromJson<String?>(json['location']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'weighbridgeId': serializer.toJson<String>(weighbridgeId),
      'weighbridgeName': serializer.toJson<String>(weighbridgeName),
      'location': serializer.toJson<String?>(location),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Weighbridge copyWith({
    int? id,
    String? weighbridgeId,
    String? weighbridgeName,
    Value<String?> location = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Weighbridge(
    id: id ?? this.id,
    weighbridgeId: weighbridgeId ?? this.weighbridgeId,
    weighbridgeName: weighbridgeName ?? this.weighbridgeName,
    location: location.present ? location.value : this.location,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Weighbridge copyWithCompanion(WeighbridgesCompanion data) {
    return Weighbridge(
      id: data.id.present ? data.id.value : this.id,
      weighbridgeId: data.weighbridgeId.present
          ? data.weighbridgeId.value
          : this.weighbridgeId,
      weighbridgeName: data.weighbridgeName.present
          ? data.weighbridgeName.value
          : this.weighbridgeName,
      location: data.location.present ? data.location.value : this.location,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Weighbridge(')
          ..write('id: $id, ')
          ..write('weighbridgeId: $weighbridgeId, ')
          ..write('weighbridgeName: $weighbridgeName, ')
          ..write('location: $location, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    weighbridgeId,
    weighbridgeName,
    location,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Weighbridge &&
          other.id == this.id &&
          other.weighbridgeId == this.weighbridgeId &&
          other.weighbridgeName == this.weighbridgeName &&
          other.location == this.location &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class WeighbridgesCompanion extends UpdateCompanion<Weighbridge> {
  final Value<int> id;
  final Value<String> weighbridgeId;
  final Value<String> weighbridgeName;
  final Value<String?> location;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const WeighbridgesCompanion({
    this.id = const Value.absent(),
    this.weighbridgeId = const Value.absent(),
    this.weighbridgeName = const Value.absent(),
    this.location = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  WeighbridgesCompanion.insert({
    this.id = const Value.absent(),
    required String weighbridgeId,
    required String weighbridgeName,
    this.location = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : weighbridgeId = Value(weighbridgeId),
       weighbridgeName = Value(weighbridgeName);
  static Insertable<Weighbridge> custom({
    Expression<int>? id,
    Expression<String>? weighbridgeId,
    Expression<String>? weighbridgeName,
    Expression<String>? location,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (weighbridgeId != null) 'weighbridge_id': weighbridgeId,
      if (weighbridgeName != null) 'weighbridge_name': weighbridgeName,
      if (location != null) 'location': location,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  WeighbridgesCompanion copyWith({
    Value<int>? id,
    Value<String>? weighbridgeId,
    Value<String>? weighbridgeName,
    Value<String?>? location,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return WeighbridgesCompanion(
      id: id ?? this.id,
      weighbridgeId: weighbridgeId ?? this.weighbridgeId,
      weighbridgeName: weighbridgeName ?? this.weighbridgeName,
      location: location ?? this.location,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (weighbridgeId.present) {
      map['weighbridge_id'] = Variable<String>(weighbridgeId.value);
    }
    if (weighbridgeName.present) {
      map['weighbridge_name'] = Variable<String>(weighbridgeName.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeighbridgesCompanion(')
          ..write('id: $id, ')
          ..write('weighbridgeId: $weighbridgeId, ')
          ..write('weighbridgeName: $weighbridgeName, ')
          ..write('location: $location, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $WeighbridgeTransactionsTable extends WeighbridgeTransactions
    with TableInfo<$WeighbridgeTransactionsTable, WeighbridgeTransaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeighbridgeTransactionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _ticketNumberMeta = const VerificationMeta(
    'ticketNumber',
  );
  @override
  late final GeneratedColumn<String> ticketNumber = GeneratedColumn<String>(
    'ticket_number',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _ticketDateMeta = const VerificationMeta(
    'ticketDate',
  );
  @override
  late final GeneratedColumn<DateTime> ticketDate = GeneratedColumn<DateTime>(
    'ticket_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
    'vehicle_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id)',
    ),
  );
  static const VerificationMeta _vehicleNumberMeta = const VerificationMeta(
    'vehicleNumber',
  );
  @override
  late final GeneratedColumn<String> vehicleNumber = GeneratedColumn<String>(
    'vehicle_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _driverNameMeta = const VerificationMeta(
    'driverName',
  );
  @override
  late final GeneratedColumn<String> driverName = GeneratedColumn<String>(
    'driver_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weighbridgeNoMeta = const VerificationMeta(
    'weighbridgeNo',
  );
  @override
  late final GeneratedColumn<String> weighbridgeNo = GeneratedColumn<String>(
    'weighbridge_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _companyNameMeta = const VerificationMeta(
    'companyName',
  );
  @override
  late final GeneratedColumn<String> companyName = GeneratedColumn<String>(
    'company_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _partyNameMeta = const VerificationMeta(
    'partyName',
  );
  @override
  late final GeneratedColumn<String> partyName = GeneratedColumn<String>(
    'party_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ownerMeta = const VerificationMeta('owner');
  @override
  late final GeneratedColumn<String> owner = GeneratedColumn<String>(
    'owner',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<int> customerId = GeneratedColumn<int>(
    'customer_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES customers (id)',
    ),
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<int> supplierId = GeneratedColumn<int>(
    'supplier_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES suppliers (id)',
    ),
  );
  static const VerificationMeta _transporterIdMeta = const VerificationMeta(
    'transporterId',
  );
  @override
  late final GeneratedColumn<int> transporterId = GeneratedColumn<int>(
    'transporter_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES transporters (id)',
    ),
  );
  static const VerificationMeta _materialIdMeta = const VerificationMeta(
    'materialId',
  );
  @override
  late final GeneratedColumn<int> materialId = GeneratedColumn<int>(
    'material_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES materials (id)',
    ),
  );
  static const VerificationMeta _materialNameMeta = const VerificationMeta(
    'materialName',
  );
  @override
  late final GeneratedColumn<String> materialName = GeneratedColumn<String>(
    'material_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _loadingLocationIdMeta = const VerificationMeta(
    'loadingLocationId',
  );
  @override
  late final GeneratedColumn<int> loadingLocationId = GeneratedColumn<int>(
    'loading_location_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES locations (id)',
    ),
  );
  static const VerificationMeta _loadingPlaceMeta = const VerificationMeta(
    'loadingPlace',
  );
  @override
  late final GeneratedColumn<String> loadingPlace = GeneratedColumn<String>(
    'loading_place',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _unloadingLocationIdMeta =
      const VerificationMeta('unloadingLocationId');
  @override
  late final GeneratedColumn<int> unloadingLocationId = GeneratedColumn<int>(
    'unloading_location_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES locations (id)',
    ),
  );
  static const VerificationMeta _unloadingPlaceMeta = const VerificationMeta(
    'unloadingPlace',
  );
  @override
  late final GeneratedColumn<String> unloadingPlace = GeneratedColumn<String>(
    'unloading_place',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _grossWeightMeta = const VerificationMeta(
    'grossWeight',
  );
  @override
  late final GeneratedColumn<double> grossWeight = GeneratedColumn<double>(
    'gross_weight',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _grossWeightTimeMeta = const VerificationMeta(
    'grossWeightTime',
  );
  @override
  late final GeneratedColumn<DateTime> grossWeightTime =
      GeneratedColumn<DateTime>(
        'gross_weight_time',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _tareWeightMeta = const VerificationMeta(
    'tareWeight',
  );
  @override
  late final GeneratedColumn<double> tareWeight = GeneratedColumn<double>(
    'tare_weight',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tareWeightTimeMeta = const VerificationMeta(
    'tareWeightTime',
  );
  @override
  late final GeneratedColumn<DateTime> tareWeightTime =
      GeneratedColumn<DateTime>(
        'tare_weight_time',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _netWeightMeta = const VerificationMeta(
    'netWeight',
  );
  @override
  late final GeneratedColumn<double> netWeight = GeneratedColumn<double>(
    'net_weight',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remarksMeta = const VerificationMeta(
    'remarks',
  );
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
    'remarks',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDING_GROSS'),
  );
  static const VerificationMeta _grossWeightImageMeta = const VerificationMeta(
    'grossWeightImage',
  );
  @override
  late final GeneratedColumn<String> grossWeightImage = GeneratedColumn<String>(
    'gross_weight_image',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tareWeightImageMeta = const VerificationMeta(
    'tareWeightImage',
  );
  @override
  late final GeneratedColumn<String> tareWeightImage = GeneratedColumn<String>(
    'tare_weight_image',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByUserIdMeta = const VerificationMeta(
    'createdByUserId',
  );
  @override
  late final GeneratedColumn<int> createdByUserId = GeneratedColumn<int>(
    'created_by_user_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _updatedByUserIdMeta = const VerificationMeta(
    'updatedByUserId',
  );
  @override
  late final GeneratedColumn<int> updatedByUserId = GeneratedColumn<int>(
    'updated_by_user_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id)',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ticketNumber,
    ticketDate,
    vehicleId,
    vehicleNumber,
    driverName,
    weighbridgeNo,
    companyName,
    partyName,
    owner,
    customerId,
    supplierId,
    transporterId,
    materialId,
    materialName,
    loadingLocationId,
    loadingPlace,
    unloadingLocationId,
    unloadingPlace,
    grossWeight,
    grossWeightTime,
    tareWeight,
    tareWeightTime,
    netWeight,
    remarks,
    status,
    grossWeightImage,
    tareWeightImage,
    createdByUserId,
    updatedByUserId,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weighbridge_transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeighbridgeTransaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('ticket_number')) {
      context.handle(
        _ticketNumberMeta,
        ticketNumber.isAcceptableOrUnknown(
          data['ticket_number']!,
          _ticketNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ticketNumberMeta);
    }
    if (data.containsKey('ticket_date')) {
      context.handle(
        _ticketDateMeta,
        ticketDate.isAcceptableOrUnknown(data['ticket_date']!, _ticketDateMeta),
      );
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    }
    if (data.containsKey('vehicle_number')) {
      context.handle(
        _vehicleNumberMeta,
        vehicleNumber.isAcceptableOrUnknown(
          data['vehicle_number']!,
          _vehicleNumberMeta,
        ),
      );
    }
    if (data.containsKey('driver_name')) {
      context.handle(
        _driverNameMeta,
        driverName.isAcceptableOrUnknown(data['driver_name']!, _driverNameMeta),
      );
    }
    if (data.containsKey('weighbridge_no')) {
      context.handle(
        _weighbridgeNoMeta,
        weighbridgeNo.isAcceptableOrUnknown(
          data['weighbridge_no']!,
          _weighbridgeNoMeta,
        ),
      );
    }
    if (data.containsKey('company_name')) {
      context.handle(
        _companyNameMeta,
        companyName.isAcceptableOrUnknown(
          data['company_name']!,
          _companyNameMeta,
        ),
      );
    }
    if (data.containsKey('party_name')) {
      context.handle(
        _partyNameMeta,
        partyName.isAcceptableOrUnknown(data['party_name']!, _partyNameMeta),
      );
    }
    if (data.containsKey('owner')) {
      context.handle(
        _ownerMeta,
        owner.isAcceptableOrUnknown(data['owner']!, _ownerMeta),
      );
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    }
    if (data.containsKey('transporter_id')) {
      context.handle(
        _transporterIdMeta,
        transporterId.isAcceptableOrUnknown(
          data['transporter_id']!,
          _transporterIdMeta,
        ),
      );
    }
    if (data.containsKey('material_id')) {
      context.handle(
        _materialIdMeta,
        materialId.isAcceptableOrUnknown(data['material_id']!, _materialIdMeta),
      );
    }
    if (data.containsKey('material_name')) {
      context.handle(
        _materialNameMeta,
        materialName.isAcceptableOrUnknown(
          data['material_name']!,
          _materialNameMeta,
        ),
      );
    }
    if (data.containsKey('loading_location_id')) {
      context.handle(
        _loadingLocationIdMeta,
        loadingLocationId.isAcceptableOrUnknown(
          data['loading_location_id']!,
          _loadingLocationIdMeta,
        ),
      );
    }
    if (data.containsKey('loading_place')) {
      context.handle(
        _loadingPlaceMeta,
        loadingPlace.isAcceptableOrUnknown(
          data['loading_place']!,
          _loadingPlaceMeta,
        ),
      );
    }
    if (data.containsKey('unloading_location_id')) {
      context.handle(
        _unloadingLocationIdMeta,
        unloadingLocationId.isAcceptableOrUnknown(
          data['unloading_location_id']!,
          _unloadingLocationIdMeta,
        ),
      );
    }
    if (data.containsKey('unloading_place')) {
      context.handle(
        _unloadingPlaceMeta,
        unloadingPlace.isAcceptableOrUnknown(
          data['unloading_place']!,
          _unloadingPlaceMeta,
        ),
      );
    }
    if (data.containsKey('gross_weight')) {
      context.handle(
        _grossWeightMeta,
        grossWeight.isAcceptableOrUnknown(
          data['gross_weight']!,
          _grossWeightMeta,
        ),
      );
    }
    if (data.containsKey('gross_weight_time')) {
      context.handle(
        _grossWeightTimeMeta,
        grossWeightTime.isAcceptableOrUnknown(
          data['gross_weight_time']!,
          _grossWeightTimeMeta,
        ),
      );
    }
    if (data.containsKey('tare_weight')) {
      context.handle(
        _tareWeightMeta,
        tareWeight.isAcceptableOrUnknown(data['tare_weight']!, _tareWeightMeta),
      );
    }
    if (data.containsKey('tare_weight_time')) {
      context.handle(
        _tareWeightTimeMeta,
        tareWeightTime.isAcceptableOrUnknown(
          data['tare_weight_time']!,
          _tareWeightTimeMeta,
        ),
      );
    }
    if (data.containsKey('net_weight')) {
      context.handle(
        _netWeightMeta,
        netWeight.isAcceptableOrUnknown(data['net_weight']!, _netWeightMeta),
      );
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('gross_weight_image')) {
      context.handle(
        _grossWeightImageMeta,
        grossWeightImage.isAcceptableOrUnknown(
          data['gross_weight_image']!,
          _grossWeightImageMeta,
        ),
      );
    }
    if (data.containsKey('tare_weight_image')) {
      context.handle(
        _tareWeightImageMeta,
        tareWeightImage.isAcceptableOrUnknown(
          data['tare_weight_image']!,
          _tareWeightImageMeta,
        ),
      );
    }
    if (data.containsKey('created_by_user_id')) {
      context.handle(
        _createdByUserIdMeta,
        createdByUserId.isAcceptableOrUnknown(
          data['created_by_user_id']!,
          _createdByUserIdMeta,
        ),
      );
    }
    if (data.containsKey('updated_by_user_id')) {
      context.handle(
        _updatedByUserIdMeta,
        updatedByUserId.isAcceptableOrUnknown(
          data['updated_by_user_id']!,
          _updatedByUserIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WeighbridgeTransaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeighbridgeTransaction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ticketNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ticket_number'],
      )!,
      ticketDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ticket_date'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vehicle_id'],
      ),
      vehicleNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_number'],
      ),
      driverName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}driver_name'],
      ),
      weighbridgeNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weighbridge_no'],
      ),
      companyName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company_name'],
      ),
      partyName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}party_name'],
      ),
      owner: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner'],
      ),
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}customer_id'],
      ),
      supplierId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}supplier_id'],
      ),
      transporterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}transporter_id'],
      ),
      materialId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}material_id'],
      ),
      materialName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}material_name'],
      ),
      loadingLocationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}loading_location_id'],
      ),
      loadingPlace: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}loading_place'],
      ),
      unloadingLocationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unloading_location_id'],
      ),
      unloadingPlace: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unloading_place'],
      ),
      grossWeight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gross_weight'],
      ),
      grossWeightTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}gross_weight_time'],
      ),
      tareWeight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tare_weight'],
      ),
      tareWeightTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tare_weight_time'],
      ),
      netWeight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}net_weight'],
      ),
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      grossWeightImage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gross_weight_image'],
      ),
      tareWeightImage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tare_weight_image'],
      ),
      createdByUserId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by_user_id'],
      ),
      updatedByUserId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_by_user_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $WeighbridgeTransactionsTable createAlias(String alias) {
    return $WeighbridgeTransactionsTable(attachedDatabase, alias);
  }
}

class WeighbridgeTransaction extends DataClass
    implements Insertable<WeighbridgeTransaction> {
  final int id;
  final String ticketNumber;
  final DateTime ticketDate;
  final int? vehicleId;
  final String? vehicleNumber;
  final String? driverName;
  final String? weighbridgeNo;
  final String? companyName;
  final String? partyName;
  final String? owner;
  final int? customerId;
  final int? supplierId;
  final int? transporterId;
  final int? materialId;
  final String? materialName;
  final int? loadingLocationId;
  final String? loadingPlace;
  final int? unloadingLocationId;
  final String? unloadingPlace;
  final double? grossWeight;
  final DateTime? grossWeightTime;
  final double? tareWeight;
  final DateTime? tareWeightTime;
  final double? netWeight;
  final String? remarks;
  final String status;
  final String? grossWeightImage;
  final String? tareWeightImage;
  final int? createdByUserId;
  final int? updatedByUserId;
  final DateTime createdAt;
  final DateTime updatedAt;
  const WeighbridgeTransaction({
    required this.id,
    required this.ticketNumber,
    required this.ticketDate,
    this.vehicleId,
    this.vehicleNumber,
    this.driverName,
    this.weighbridgeNo,
    this.companyName,
    this.partyName,
    this.owner,
    this.customerId,
    this.supplierId,
    this.transporterId,
    this.materialId,
    this.materialName,
    this.loadingLocationId,
    this.loadingPlace,
    this.unloadingLocationId,
    this.unloadingPlace,
    this.grossWeight,
    this.grossWeightTime,
    this.tareWeight,
    this.tareWeightTime,
    this.netWeight,
    this.remarks,
    required this.status,
    this.grossWeightImage,
    this.tareWeightImage,
    this.createdByUserId,
    this.updatedByUserId,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['ticket_number'] = Variable<String>(ticketNumber);
    map['ticket_date'] = Variable<DateTime>(ticketDate);
    if (!nullToAbsent || vehicleId != null) {
      map['vehicle_id'] = Variable<int>(vehicleId);
    }
    if (!nullToAbsent || vehicleNumber != null) {
      map['vehicle_number'] = Variable<String>(vehicleNumber);
    }
    if (!nullToAbsent || driverName != null) {
      map['driver_name'] = Variable<String>(driverName);
    }
    if (!nullToAbsent || weighbridgeNo != null) {
      map['weighbridge_no'] = Variable<String>(weighbridgeNo);
    }
    if (!nullToAbsent || companyName != null) {
      map['company_name'] = Variable<String>(companyName);
    }
    if (!nullToAbsent || partyName != null) {
      map['party_name'] = Variable<String>(partyName);
    }
    if (!nullToAbsent || owner != null) {
      map['owner'] = Variable<String>(owner);
    }
    if (!nullToAbsent || customerId != null) {
      map['customer_id'] = Variable<int>(customerId);
    }
    if (!nullToAbsent || supplierId != null) {
      map['supplier_id'] = Variable<int>(supplierId);
    }
    if (!nullToAbsent || transporterId != null) {
      map['transporter_id'] = Variable<int>(transporterId);
    }
    if (!nullToAbsent || materialId != null) {
      map['material_id'] = Variable<int>(materialId);
    }
    if (!nullToAbsent || materialName != null) {
      map['material_name'] = Variable<String>(materialName);
    }
    if (!nullToAbsent || loadingLocationId != null) {
      map['loading_location_id'] = Variable<int>(loadingLocationId);
    }
    if (!nullToAbsent || loadingPlace != null) {
      map['loading_place'] = Variable<String>(loadingPlace);
    }
    if (!nullToAbsent || unloadingLocationId != null) {
      map['unloading_location_id'] = Variable<int>(unloadingLocationId);
    }
    if (!nullToAbsent || unloadingPlace != null) {
      map['unloading_place'] = Variable<String>(unloadingPlace);
    }
    if (!nullToAbsent || grossWeight != null) {
      map['gross_weight'] = Variable<double>(grossWeight);
    }
    if (!nullToAbsent || grossWeightTime != null) {
      map['gross_weight_time'] = Variable<DateTime>(grossWeightTime);
    }
    if (!nullToAbsent || tareWeight != null) {
      map['tare_weight'] = Variable<double>(tareWeight);
    }
    if (!nullToAbsent || tareWeightTime != null) {
      map['tare_weight_time'] = Variable<DateTime>(tareWeightTime);
    }
    if (!nullToAbsent || netWeight != null) {
      map['net_weight'] = Variable<double>(netWeight);
    }
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || grossWeightImage != null) {
      map['gross_weight_image'] = Variable<String>(grossWeightImage);
    }
    if (!nullToAbsent || tareWeightImage != null) {
      map['tare_weight_image'] = Variable<String>(tareWeightImage);
    }
    if (!nullToAbsent || createdByUserId != null) {
      map['created_by_user_id'] = Variable<int>(createdByUserId);
    }
    if (!nullToAbsent || updatedByUserId != null) {
      map['updated_by_user_id'] = Variable<int>(updatedByUserId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  WeighbridgeTransactionsCompanion toCompanion(bool nullToAbsent) {
    return WeighbridgeTransactionsCompanion(
      id: Value(id),
      ticketNumber: Value(ticketNumber),
      ticketDate: Value(ticketDate),
      vehicleId: vehicleId == null && nullToAbsent
          ? const Value.absent()
          : Value(vehicleId),
      vehicleNumber: vehicleNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(vehicleNumber),
      driverName: driverName == null && nullToAbsent
          ? const Value.absent()
          : Value(driverName),
      weighbridgeNo: weighbridgeNo == null && nullToAbsent
          ? const Value.absent()
          : Value(weighbridgeNo),
      companyName: companyName == null && nullToAbsent
          ? const Value.absent()
          : Value(companyName),
      partyName: partyName == null && nullToAbsent
          ? const Value.absent()
          : Value(partyName),
      owner: owner == null && nullToAbsent
          ? const Value.absent()
          : Value(owner),
      customerId: customerId == null && nullToAbsent
          ? const Value.absent()
          : Value(customerId),
      supplierId: supplierId == null && nullToAbsent
          ? const Value.absent()
          : Value(supplierId),
      transporterId: transporterId == null && nullToAbsent
          ? const Value.absent()
          : Value(transporterId),
      materialId: materialId == null && nullToAbsent
          ? const Value.absent()
          : Value(materialId),
      materialName: materialName == null && nullToAbsent
          ? const Value.absent()
          : Value(materialName),
      loadingLocationId: loadingLocationId == null && nullToAbsent
          ? const Value.absent()
          : Value(loadingLocationId),
      loadingPlace: loadingPlace == null && nullToAbsent
          ? const Value.absent()
          : Value(loadingPlace),
      unloadingLocationId: unloadingLocationId == null && nullToAbsent
          ? const Value.absent()
          : Value(unloadingLocationId),
      unloadingPlace: unloadingPlace == null && nullToAbsent
          ? const Value.absent()
          : Value(unloadingPlace),
      grossWeight: grossWeight == null && nullToAbsent
          ? const Value.absent()
          : Value(grossWeight),
      grossWeightTime: grossWeightTime == null && nullToAbsent
          ? const Value.absent()
          : Value(grossWeightTime),
      tareWeight: tareWeight == null && nullToAbsent
          ? const Value.absent()
          : Value(tareWeight),
      tareWeightTime: tareWeightTime == null && nullToAbsent
          ? const Value.absent()
          : Value(tareWeightTime),
      netWeight: netWeight == null && nullToAbsent
          ? const Value.absent()
          : Value(netWeight),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
      status: Value(status),
      grossWeightImage: grossWeightImage == null && nullToAbsent
          ? const Value.absent()
          : Value(grossWeightImage),
      tareWeightImage: tareWeightImage == null && nullToAbsent
          ? const Value.absent()
          : Value(tareWeightImage),
      createdByUserId: createdByUserId == null && nullToAbsent
          ? const Value.absent()
          : Value(createdByUserId),
      updatedByUserId: updatedByUserId == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedByUserId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory WeighbridgeTransaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeighbridgeTransaction(
      id: serializer.fromJson<int>(json['id']),
      ticketNumber: serializer.fromJson<String>(json['ticketNumber']),
      ticketDate: serializer.fromJson<DateTime>(json['ticketDate']),
      vehicleId: serializer.fromJson<int?>(json['vehicleId']),
      vehicleNumber: serializer.fromJson<String?>(json['vehicleNumber']),
      driverName: serializer.fromJson<String?>(json['driverName']),
      weighbridgeNo: serializer.fromJson<String?>(json['weighbridgeNo']),
      companyName: serializer.fromJson<String?>(json['companyName']),
      partyName: serializer.fromJson<String?>(json['partyName']),
      owner: serializer.fromJson<String?>(json['owner']),
      customerId: serializer.fromJson<int?>(json['customerId']),
      supplierId: serializer.fromJson<int?>(json['supplierId']),
      transporterId: serializer.fromJson<int?>(json['transporterId']),
      materialId: serializer.fromJson<int?>(json['materialId']),
      materialName: serializer.fromJson<String?>(json['materialName']),
      loadingLocationId: serializer.fromJson<int?>(json['loadingLocationId']),
      loadingPlace: serializer.fromJson<String?>(json['loadingPlace']),
      unloadingLocationId: serializer.fromJson<int?>(
        json['unloadingLocationId'],
      ),
      unloadingPlace: serializer.fromJson<String?>(json['unloadingPlace']),
      grossWeight: serializer.fromJson<double?>(json['grossWeight']),
      grossWeightTime: serializer.fromJson<DateTime?>(json['grossWeightTime']),
      tareWeight: serializer.fromJson<double?>(json['tareWeight']),
      tareWeightTime: serializer.fromJson<DateTime?>(json['tareWeightTime']),
      netWeight: serializer.fromJson<double?>(json['netWeight']),
      remarks: serializer.fromJson<String?>(json['remarks']),
      status: serializer.fromJson<String>(json['status']),
      grossWeightImage: serializer.fromJson<String?>(json['grossWeightImage']),
      tareWeightImage: serializer.fromJson<String?>(json['tareWeightImage']),
      createdByUserId: serializer.fromJson<int?>(json['createdByUserId']),
      updatedByUserId: serializer.fromJson<int?>(json['updatedByUserId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ticketNumber': serializer.toJson<String>(ticketNumber),
      'ticketDate': serializer.toJson<DateTime>(ticketDate),
      'vehicleId': serializer.toJson<int?>(vehicleId),
      'vehicleNumber': serializer.toJson<String?>(vehicleNumber),
      'driverName': serializer.toJson<String?>(driverName),
      'weighbridgeNo': serializer.toJson<String?>(weighbridgeNo),
      'companyName': serializer.toJson<String?>(companyName),
      'partyName': serializer.toJson<String?>(partyName),
      'owner': serializer.toJson<String?>(owner),
      'customerId': serializer.toJson<int?>(customerId),
      'supplierId': serializer.toJson<int?>(supplierId),
      'transporterId': serializer.toJson<int?>(transporterId),
      'materialId': serializer.toJson<int?>(materialId),
      'materialName': serializer.toJson<String?>(materialName),
      'loadingLocationId': serializer.toJson<int?>(loadingLocationId),
      'loadingPlace': serializer.toJson<String?>(loadingPlace),
      'unloadingLocationId': serializer.toJson<int?>(unloadingLocationId),
      'unloadingPlace': serializer.toJson<String?>(unloadingPlace),
      'grossWeight': serializer.toJson<double?>(grossWeight),
      'grossWeightTime': serializer.toJson<DateTime?>(grossWeightTime),
      'tareWeight': serializer.toJson<double?>(tareWeight),
      'tareWeightTime': serializer.toJson<DateTime?>(tareWeightTime),
      'netWeight': serializer.toJson<double?>(netWeight),
      'remarks': serializer.toJson<String?>(remarks),
      'status': serializer.toJson<String>(status),
      'grossWeightImage': serializer.toJson<String?>(grossWeightImage),
      'tareWeightImage': serializer.toJson<String?>(tareWeightImage),
      'createdByUserId': serializer.toJson<int?>(createdByUserId),
      'updatedByUserId': serializer.toJson<int?>(updatedByUserId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  WeighbridgeTransaction copyWith({
    int? id,
    String? ticketNumber,
    DateTime? ticketDate,
    Value<int?> vehicleId = const Value.absent(),
    Value<String?> vehicleNumber = const Value.absent(),
    Value<String?> driverName = const Value.absent(),
    Value<String?> weighbridgeNo = const Value.absent(),
    Value<String?> companyName = const Value.absent(),
    Value<String?> partyName = const Value.absent(),
    Value<String?> owner = const Value.absent(),
    Value<int?> customerId = const Value.absent(),
    Value<int?> supplierId = const Value.absent(),
    Value<int?> transporterId = const Value.absent(),
    Value<int?> materialId = const Value.absent(),
    Value<String?> materialName = const Value.absent(),
    Value<int?> loadingLocationId = const Value.absent(),
    Value<String?> loadingPlace = const Value.absent(),
    Value<int?> unloadingLocationId = const Value.absent(),
    Value<String?> unloadingPlace = const Value.absent(),
    Value<double?> grossWeight = const Value.absent(),
    Value<DateTime?> grossWeightTime = const Value.absent(),
    Value<double?> tareWeight = const Value.absent(),
    Value<DateTime?> tareWeightTime = const Value.absent(),
    Value<double?> netWeight = const Value.absent(),
    Value<String?> remarks = const Value.absent(),
    String? status,
    Value<String?> grossWeightImage = const Value.absent(),
    Value<String?> tareWeightImage = const Value.absent(),
    Value<int?> createdByUserId = const Value.absent(),
    Value<int?> updatedByUserId = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => WeighbridgeTransaction(
    id: id ?? this.id,
    ticketNumber: ticketNumber ?? this.ticketNumber,
    ticketDate: ticketDate ?? this.ticketDate,
    vehicleId: vehicleId.present ? vehicleId.value : this.vehicleId,
    vehicleNumber: vehicleNumber.present
        ? vehicleNumber.value
        : this.vehicleNumber,
    driverName: driverName.present ? driverName.value : this.driverName,
    weighbridgeNo: weighbridgeNo.present
        ? weighbridgeNo.value
        : this.weighbridgeNo,
    companyName: companyName.present ? companyName.value : this.companyName,
    partyName: partyName.present ? partyName.value : this.partyName,
    owner: owner.present ? owner.value : this.owner,
    customerId: customerId.present ? customerId.value : this.customerId,
    supplierId: supplierId.present ? supplierId.value : this.supplierId,
    transporterId: transporterId.present
        ? transporterId.value
        : this.transporterId,
    materialId: materialId.present ? materialId.value : this.materialId,
    materialName: materialName.present ? materialName.value : this.materialName,
    loadingLocationId: loadingLocationId.present
        ? loadingLocationId.value
        : this.loadingLocationId,
    loadingPlace: loadingPlace.present ? loadingPlace.value : this.loadingPlace,
    unloadingLocationId: unloadingLocationId.present
        ? unloadingLocationId.value
        : this.unloadingLocationId,
    unloadingPlace: unloadingPlace.present
        ? unloadingPlace.value
        : this.unloadingPlace,
    grossWeight: grossWeight.present ? grossWeight.value : this.grossWeight,
    grossWeightTime: grossWeightTime.present
        ? grossWeightTime.value
        : this.grossWeightTime,
    tareWeight: tareWeight.present ? tareWeight.value : this.tareWeight,
    tareWeightTime: tareWeightTime.present
        ? tareWeightTime.value
        : this.tareWeightTime,
    netWeight: netWeight.present ? netWeight.value : this.netWeight,
    remarks: remarks.present ? remarks.value : this.remarks,
    status: status ?? this.status,
    grossWeightImage: grossWeightImage.present
        ? grossWeightImage.value
        : this.grossWeightImage,
    tareWeightImage: tareWeightImage.present
        ? tareWeightImage.value
        : this.tareWeightImage,
    createdByUserId: createdByUserId.present
        ? createdByUserId.value
        : this.createdByUserId,
    updatedByUserId: updatedByUserId.present
        ? updatedByUserId.value
        : this.updatedByUserId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  WeighbridgeTransaction copyWithCompanion(
    WeighbridgeTransactionsCompanion data,
  ) {
    return WeighbridgeTransaction(
      id: data.id.present ? data.id.value : this.id,
      ticketNumber: data.ticketNumber.present
          ? data.ticketNumber.value
          : this.ticketNumber,
      ticketDate: data.ticketDate.present
          ? data.ticketDate.value
          : this.ticketDate,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      vehicleNumber: data.vehicleNumber.present
          ? data.vehicleNumber.value
          : this.vehicleNumber,
      driverName: data.driverName.present
          ? data.driverName.value
          : this.driverName,
      weighbridgeNo: data.weighbridgeNo.present
          ? data.weighbridgeNo.value
          : this.weighbridgeNo,
      companyName: data.companyName.present
          ? data.companyName.value
          : this.companyName,
      partyName: data.partyName.present ? data.partyName.value : this.partyName,
      owner: data.owner.present ? data.owner.value : this.owner,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      supplierId: data.supplierId.present
          ? data.supplierId.value
          : this.supplierId,
      transporterId: data.transporterId.present
          ? data.transporterId.value
          : this.transporterId,
      materialId: data.materialId.present
          ? data.materialId.value
          : this.materialId,
      materialName: data.materialName.present
          ? data.materialName.value
          : this.materialName,
      loadingLocationId: data.loadingLocationId.present
          ? data.loadingLocationId.value
          : this.loadingLocationId,
      loadingPlace: data.loadingPlace.present
          ? data.loadingPlace.value
          : this.loadingPlace,
      unloadingLocationId: data.unloadingLocationId.present
          ? data.unloadingLocationId.value
          : this.unloadingLocationId,
      unloadingPlace: data.unloadingPlace.present
          ? data.unloadingPlace.value
          : this.unloadingPlace,
      grossWeight: data.grossWeight.present
          ? data.grossWeight.value
          : this.grossWeight,
      grossWeightTime: data.grossWeightTime.present
          ? data.grossWeightTime.value
          : this.grossWeightTime,
      tareWeight: data.tareWeight.present
          ? data.tareWeight.value
          : this.tareWeight,
      tareWeightTime: data.tareWeightTime.present
          ? data.tareWeightTime.value
          : this.tareWeightTime,
      netWeight: data.netWeight.present ? data.netWeight.value : this.netWeight,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
      status: data.status.present ? data.status.value : this.status,
      grossWeightImage: data.grossWeightImage.present
          ? data.grossWeightImage.value
          : this.grossWeightImage,
      tareWeightImage: data.tareWeightImage.present
          ? data.tareWeightImage.value
          : this.tareWeightImage,
      createdByUserId: data.createdByUserId.present
          ? data.createdByUserId.value
          : this.createdByUserId,
      updatedByUserId: data.updatedByUserId.present
          ? data.updatedByUserId.value
          : this.updatedByUserId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeighbridgeTransaction(')
          ..write('id: $id, ')
          ..write('ticketNumber: $ticketNumber, ')
          ..write('ticketDate: $ticketDate, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('vehicleNumber: $vehicleNumber, ')
          ..write('driverName: $driverName, ')
          ..write('weighbridgeNo: $weighbridgeNo, ')
          ..write('companyName: $companyName, ')
          ..write('partyName: $partyName, ')
          ..write('owner: $owner, ')
          ..write('customerId: $customerId, ')
          ..write('supplierId: $supplierId, ')
          ..write('transporterId: $transporterId, ')
          ..write('materialId: $materialId, ')
          ..write('materialName: $materialName, ')
          ..write('loadingLocationId: $loadingLocationId, ')
          ..write('loadingPlace: $loadingPlace, ')
          ..write('unloadingLocationId: $unloadingLocationId, ')
          ..write('unloadingPlace: $unloadingPlace, ')
          ..write('grossWeight: $grossWeight, ')
          ..write('grossWeightTime: $grossWeightTime, ')
          ..write('tareWeight: $tareWeight, ')
          ..write('tareWeightTime: $tareWeightTime, ')
          ..write('netWeight: $netWeight, ')
          ..write('remarks: $remarks, ')
          ..write('status: $status, ')
          ..write('grossWeightImage: $grossWeightImage, ')
          ..write('tareWeightImage: $tareWeightImage, ')
          ..write('createdByUserId: $createdByUserId, ')
          ..write('updatedByUserId: $updatedByUserId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    ticketNumber,
    ticketDate,
    vehicleId,
    vehicleNumber,
    driverName,
    weighbridgeNo,
    companyName,
    partyName,
    owner,
    customerId,
    supplierId,
    transporterId,
    materialId,
    materialName,
    loadingLocationId,
    loadingPlace,
    unloadingLocationId,
    unloadingPlace,
    grossWeight,
    grossWeightTime,
    tareWeight,
    tareWeightTime,
    netWeight,
    remarks,
    status,
    grossWeightImage,
    tareWeightImage,
    createdByUserId,
    updatedByUserId,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeighbridgeTransaction &&
          other.id == this.id &&
          other.ticketNumber == this.ticketNumber &&
          other.ticketDate == this.ticketDate &&
          other.vehicleId == this.vehicleId &&
          other.vehicleNumber == this.vehicleNumber &&
          other.driverName == this.driverName &&
          other.weighbridgeNo == this.weighbridgeNo &&
          other.companyName == this.companyName &&
          other.partyName == this.partyName &&
          other.owner == this.owner &&
          other.customerId == this.customerId &&
          other.supplierId == this.supplierId &&
          other.transporterId == this.transporterId &&
          other.materialId == this.materialId &&
          other.materialName == this.materialName &&
          other.loadingLocationId == this.loadingLocationId &&
          other.loadingPlace == this.loadingPlace &&
          other.unloadingLocationId == this.unloadingLocationId &&
          other.unloadingPlace == this.unloadingPlace &&
          other.grossWeight == this.grossWeight &&
          other.grossWeightTime == this.grossWeightTime &&
          other.tareWeight == this.tareWeight &&
          other.tareWeightTime == this.tareWeightTime &&
          other.netWeight == this.netWeight &&
          other.remarks == this.remarks &&
          other.status == this.status &&
          other.grossWeightImage == this.grossWeightImage &&
          other.tareWeightImage == this.tareWeightImage &&
          other.createdByUserId == this.createdByUserId &&
          other.updatedByUserId == this.updatedByUserId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class WeighbridgeTransactionsCompanion
    extends UpdateCompanion<WeighbridgeTransaction> {
  final Value<int> id;
  final Value<String> ticketNumber;
  final Value<DateTime> ticketDate;
  final Value<int?> vehicleId;
  final Value<String?> vehicleNumber;
  final Value<String?> driverName;
  final Value<String?> weighbridgeNo;
  final Value<String?> companyName;
  final Value<String?> partyName;
  final Value<String?> owner;
  final Value<int?> customerId;
  final Value<int?> supplierId;
  final Value<int?> transporterId;
  final Value<int?> materialId;
  final Value<String?> materialName;
  final Value<int?> loadingLocationId;
  final Value<String?> loadingPlace;
  final Value<int?> unloadingLocationId;
  final Value<String?> unloadingPlace;
  final Value<double?> grossWeight;
  final Value<DateTime?> grossWeightTime;
  final Value<double?> tareWeight;
  final Value<DateTime?> tareWeightTime;
  final Value<double?> netWeight;
  final Value<String?> remarks;
  final Value<String> status;
  final Value<String?> grossWeightImage;
  final Value<String?> tareWeightImage;
  final Value<int?> createdByUserId;
  final Value<int?> updatedByUserId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const WeighbridgeTransactionsCompanion({
    this.id = const Value.absent(),
    this.ticketNumber = const Value.absent(),
    this.ticketDate = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.vehicleNumber = const Value.absent(),
    this.driverName = const Value.absent(),
    this.weighbridgeNo = const Value.absent(),
    this.companyName = const Value.absent(),
    this.partyName = const Value.absent(),
    this.owner = const Value.absent(),
    this.customerId = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.transporterId = const Value.absent(),
    this.materialId = const Value.absent(),
    this.materialName = const Value.absent(),
    this.loadingLocationId = const Value.absent(),
    this.loadingPlace = const Value.absent(),
    this.unloadingLocationId = const Value.absent(),
    this.unloadingPlace = const Value.absent(),
    this.grossWeight = const Value.absent(),
    this.grossWeightTime = const Value.absent(),
    this.tareWeight = const Value.absent(),
    this.tareWeightTime = const Value.absent(),
    this.netWeight = const Value.absent(),
    this.remarks = const Value.absent(),
    this.status = const Value.absent(),
    this.grossWeightImage = const Value.absent(),
    this.tareWeightImage = const Value.absent(),
    this.createdByUserId = const Value.absent(),
    this.updatedByUserId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  WeighbridgeTransactionsCompanion.insert({
    this.id = const Value.absent(),
    required String ticketNumber,
    this.ticketDate = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.vehicleNumber = const Value.absent(),
    this.driverName = const Value.absent(),
    this.weighbridgeNo = const Value.absent(),
    this.companyName = const Value.absent(),
    this.partyName = const Value.absent(),
    this.owner = const Value.absent(),
    this.customerId = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.transporterId = const Value.absent(),
    this.materialId = const Value.absent(),
    this.materialName = const Value.absent(),
    this.loadingLocationId = const Value.absent(),
    this.loadingPlace = const Value.absent(),
    this.unloadingLocationId = const Value.absent(),
    this.unloadingPlace = const Value.absent(),
    this.grossWeight = const Value.absent(),
    this.grossWeightTime = const Value.absent(),
    this.tareWeight = const Value.absent(),
    this.tareWeightTime = const Value.absent(),
    this.netWeight = const Value.absent(),
    this.remarks = const Value.absent(),
    this.status = const Value.absent(),
    this.grossWeightImage = const Value.absent(),
    this.tareWeightImage = const Value.absent(),
    this.createdByUserId = const Value.absent(),
    this.updatedByUserId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : ticketNumber = Value(ticketNumber);
  static Insertable<WeighbridgeTransaction> custom({
    Expression<int>? id,
    Expression<String>? ticketNumber,
    Expression<DateTime>? ticketDate,
    Expression<int>? vehicleId,
    Expression<String>? vehicleNumber,
    Expression<String>? driverName,
    Expression<String>? weighbridgeNo,
    Expression<String>? companyName,
    Expression<String>? partyName,
    Expression<String>? owner,
    Expression<int>? customerId,
    Expression<int>? supplierId,
    Expression<int>? transporterId,
    Expression<int>? materialId,
    Expression<String>? materialName,
    Expression<int>? loadingLocationId,
    Expression<String>? loadingPlace,
    Expression<int>? unloadingLocationId,
    Expression<String>? unloadingPlace,
    Expression<double>? grossWeight,
    Expression<DateTime>? grossWeightTime,
    Expression<double>? tareWeight,
    Expression<DateTime>? tareWeightTime,
    Expression<double>? netWeight,
    Expression<String>? remarks,
    Expression<String>? status,
    Expression<String>? grossWeightImage,
    Expression<String>? tareWeightImage,
    Expression<int>? createdByUserId,
    Expression<int>? updatedByUserId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ticketNumber != null) 'ticket_number': ticketNumber,
      if (ticketDate != null) 'ticket_date': ticketDate,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (vehicleNumber != null) 'vehicle_number': vehicleNumber,
      if (driverName != null) 'driver_name': driverName,
      if (weighbridgeNo != null) 'weighbridge_no': weighbridgeNo,
      if (companyName != null) 'company_name': companyName,
      if (partyName != null) 'party_name': partyName,
      if (owner != null) 'owner': owner,
      if (customerId != null) 'customer_id': customerId,
      if (supplierId != null) 'supplier_id': supplierId,
      if (transporterId != null) 'transporter_id': transporterId,
      if (materialId != null) 'material_id': materialId,
      if (materialName != null) 'material_name': materialName,
      if (loadingLocationId != null) 'loading_location_id': loadingLocationId,
      if (loadingPlace != null) 'loading_place': loadingPlace,
      if (unloadingLocationId != null)
        'unloading_location_id': unloadingLocationId,
      if (unloadingPlace != null) 'unloading_place': unloadingPlace,
      if (grossWeight != null) 'gross_weight': grossWeight,
      if (grossWeightTime != null) 'gross_weight_time': grossWeightTime,
      if (tareWeight != null) 'tare_weight': tareWeight,
      if (tareWeightTime != null) 'tare_weight_time': tareWeightTime,
      if (netWeight != null) 'net_weight': netWeight,
      if (remarks != null) 'remarks': remarks,
      if (status != null) 'status': status,
      if (grossWeightImage != null) 'gross_weight_image': grossWeightImage,
      if (tareWeightImage != null) 'tare_weight_image': tareWeightImage,
      if (createdByUserId != null) 'created_by_user_id': createdByUserId,
      if (updatedByUserId != null) 'updated_by_user_id': updatedByUserId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  WeighbridgeTransactionsCompanion copyWith({
    Value<int>? id,
    Value<String>? ticketNumber,
    Value<DateTime>? ticketDate,
    Value<int?>? vehicleId,
    Value<String?>? vehicleNumber,
    Value<String?>? driverName,
    Value<String?>? weighbridgeNo,
    Value<String?>? companyName,
    Value<String?>? partyName,
    Value<String?>? owner,
    Value<int?>? customerId,
    Value<int?>? supplierId,
    Value<int?>? transporterId,
    Value<int?>? materialId,
    Value<String?>? materialName,
    Value<int?>? loadingLocationId,
    Value<String?>? loadingPlace,
    Value<int?>? unloadingLocationId,
    Value<String?>? unloadingPlace,
    Value<double?>? grossWeight,
    Value<DateTime?>? grossWeightTime,
    Value<double?>? tareWeight,
    Value<DateTime?>? tareWeightTime,
    Value<double?>? netWeight,
    Value<String?>? remarks,
    Value<String>? status,
    Value<String?>? grossWeightImage,
    Value<String?>? tareWeightImage,
    Value<int?>? createdByUserId,
    Value<int?>? updatedByUserId,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return WeighbridgeTransactionsCompanion(
      id: id ?? this.id,
      ticketNumber: ticketNumber ?? this.ticketNumber,
      ticketDate: ticketDate ?? this.ticketDate,
      vehicleId: vehicleId ?? this.vehicleId,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      driverName: driverName ?? this.driverName,
      weighbridgeNo: weighbridgeNo ?? this.weighbridgeNo,
      companyName: companyName ?? this.companyName,
      partyName: partyName ?? this.partyName,
      owner: owner ?? this.owner,
      customerId: customerId ?? this.customerId,
      supplierId: supplierId ?? this.supplierId,
      transporterId: transporterId ?? this.transporterId,
      materialId: materialId ?? this.materialId,
      materialName: materialName ?? this.materialName,
      loadingLocationId: loadingLocationId ?? this.loadingLocationId,
      loadingPlace: loadingPlace ?? this.loadingPlace,
      unloadingLocationId: unloadingLocationId ?? this.unloadingLocationId,
      unloadingPlace: unloadingPlace ?? this.unloadingPlace,
      grossWeight: grossWeight ?? this.grossWeight,
      grossWeightTime: grossWeightTime ?? this.grossWeightTime,
      tareWeight: tareWeight ?? this.tareWeight,
      tareWeightTime: tareWeightTime ?? this.tareWeightTime,
      netWeight: netWeight ?? this.netWeight,
      remarks: remarks ?? this.remarks,
      status: status ?? this.status,
      grossWeightImage: grossWeightImage ?? this.grossWeightImage,
      tareWeightImage: tareWeightImage ?? this.tareWeightImage,
      createdByUserId: createdByUserId ?? this.createdByUserId,
      updatedByUserId: updatedByUserId ?? this.updatedByUserId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ticketNumber.present) {
      map['ticket_number'] = Variable<String>(ticketNumber.value);
    }
    if (ticketDate.present) {
      map['ticket_date'] = Variable<DateTime>(ticketDate.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (vehicleNumber.present) {
      map['vehicle_number'] = Variable<String>(vehicleNumber.value);
    }
    if (driverName.present) {
      map['driver_name'] = Variable<String>(driverName.value);
    }
    if (weighbridgeNo.present) {
      map['weighbridge_no'] = Variable<String>(weighbridgeNo.value);
    }
    if (companyName.present) {
      map['company_name'] = Variable<String>(companyName.value);
    }
    if (partyName.present) {
      map['party_name'] = Variable<String>(partyName.value);
    }
    if (owner.present) {
      map['owner'] = Variable<String>(owner.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<int>(customerId.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<int>(supplierId.value);
    }
    if (transporterId.present) {
      map['transporter_id'] = Variable<int>(transporterId.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<int>(materialId.value);
    }
    if (materialName.present) {
      map['material_name'] = Variable<String>(materialName.value);
    }
    if (loadingLocationId.present) {
      map['loading_location_id'] = Variable<int>(loadingLocationId.value);
    }
    if (loadingPlace.present) {
      map['loading_place'] = Variable<String>(loadingPlace.value);
    }
    if (unloadingLocationId.present) {
      map['unloading_location_id'] = Variable<int>(unloadingLocationId.value);
    }
    if (unloadingPlace.present) {
      map['unloading_place'] = Variable<String>(unloadingPlace.value);
    }
    if (grossWeight.present) {
      map['gross_weight'] = Variable<double>(grossWeight.value);
    }
    if (grossWeightTime.present) {
      map['gross_weight_time'] = Variable<DateTime>(grossWeightTime.value);
    }
    if (tareWeight.present) {
      map['tare_weight'] = Variable<double>(tareWeight.value);
    }
    if (tareWeightTime.present) {
      map['tare_weight_time'] = Variable<DateTime>(tareWeightTime.value);
    }
    if (netWeight.present) {
      map['net_weight'] = Variable<double>(netWeight.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (grossWeightImage.present) {
      map['gross_weight_image'] = Variable<String>(grossWeightImage.value);
    }
    if (tareWeightImage.present) {
      map['tare_weight_image'] = Variable<String>(tareWeightImage.value);
    }
    if (createdByUserId.present) {
      map['created_by_user_id'] = Variable<int>(createdByUserId.value);
    }
    if (updatedByUserId.present) {
      map['updated_by_user_id'] = Variable<int>(updatedByUserId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeighbridgeTransactionsCompanion(')
          ..write('id: $id, ')
          ..write('ticketNumber: $ticketNumber, ')
          ..write('ticketDate: $ticketDate, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('vehicleNumber: $vehicleNumber, ')
          ..write('driverName: $driverName, ')
          ..write('weighbridgeNo: $weighbridgeNo, ')
          ..write('companyName: $companyName, ')
          ..write('partyName: $partyName, ')
          ..write('owner: $owner, ')
          ..write('customerId: $customerId, ')
          ..write('supplierId: $supplierId, ')
          ..write('transporterId: $transporterId, ')
          ..write('materialId: $materialId, ')
          ..write('materialName: $materialName, ')
          ..write('loadingLocationId: $loadingLocationId, ')
          ..write('loadingPlace: $loadingPlace, ')
          ..write('unloadingLocationId: $unloadingLocationId, ')
          ..write('unloadingPlace: $unloadingPlace, ')
          ..write('grossWeight: $grossWeight, ')
          ..write('grossWeightTime: $grossWeightTime, ')
          ..write('tareWeight: $tareWeight, ')
          ..write('tareWeightTime: $tareWeightTime, ')
          ..write('netWeight: $netWeight, ')
          ..write('remarks: $remarks, ')
          ..write('status: $status, ')
          ..write('grossWeightImage: $grossWeightImage, ')
          ..write('tareWeightImage: $tareWeightImage, ')
          ..write('createdByUserId: $createdByUserId, ')
          ..write('updatedByUserId: $updatedByUserId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $VehicleTypesTable vehicleTypes = $VehicleTypesTable(this);
  late final $DriversTable drivers = $DriversTable(this);
  late final $VehiclesTable vehicles = $VehiclesTable(this);
  late final $MaterialsTable materials = $MaterialsTable(this);
  late final $CustomersTable customers = $CustomersTable(this);
  late final $SuppliersTable suppliers = $SuppliersTable(this);
  late final $LocationsTable locations = $LocationsTable(this);
  late final $TransportersTable transporters = $TransportersTable(this);
  late final $UsersTable users = $UsersTable(this);
  late final $CompanySettingsTable companySettings = $CompanySettingsTable(
    this,
  );
  late final $TicketConfigurationsTable ticketConfigurations =
      $TicketConfigurationsTable(this);
  late final $WeighbridgesTable weighbridges = $WeighbridgesTable(this);
  late final $WeighbridgeTransactionsTable weighbridgeTransactions =
      $WeighbridgeTransactionsTable(this);
  late final TransactionDao transactionDao = TransactionDao(
    this as AppDatabase,
  );
  late final VehicleDao vehicleDao = VehicleDao(this as AppDatabase);
  late final MaterialDao materialDao = MaterialDao(this as AppDatabase);
  late final CustomerDao customerDao = CustomerDao(this as AppDatabase);
  late final SupplierDao supplierDao = SupplierDao(this as AppDatabase);
  late final UserDao userDao = UserDao(this as AppDatabase);
  late final DriverDao driverDao = DriverDao(this as AppDatabase);
  late final LocationDao locationDao = LocationDao(this as AppDatabase);
  late final VehicleTypeDao vehicleTypeDao = VehicleTypeDao(
    this as AppDatabase,
  );
  late final TransporterDao transporterDao = TransporterDao(
    this as AppDatabase,
  );
  late final SettingsDao settingsDao = SettingsDao(this as AppDatabase);
  late final WeighbridgeDao weighbridgeDao = WeighbridgeDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    vehicleTypes,
    drivers,
    vehicles,
    materials,
    customers,
    suppliers,
    locations,
    transporters,
    users,
    companySettings,
    ticketConfigurations,
    weighbridges,
    weighbridgeTransactions,
  ];
}

typedef $$VehicleTypesTableCreateCompanionBuilder =
    VehicleTypesCompanion Function({
      Value<int> id,
      required String typeCode,
      required String typeName,
      Value<double?> averageTareWeight,
      Value<String?> description,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$VehicleTypesTableUpdateCompanionBuilder =
    VehicleTypesCompanion Function({
      Value<int> id,
      Value<String> typeCode,
      Value<String> typeName,
      Value<double?> averageTareWeight,
      Value<String?> description,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$VehicleTypesTableReferences
    extends BaseReferences<_$AppDatabase, $VehicleTypesTable, VehicleType> {
  $$VehicleTypesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$VehiclesTable, List<Vehicle>> _vehiclesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.vehicles,
    aliasName: $_aliasNameGenerator(
      db.vehicleTypes.id,
      db.vehicles.vehicleTypeId,
    ),
  );

  $$VehiclesTableProcessedTableManager get vehiclesRefs {
    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.vehicleTypeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_vehiclesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VehicleTypesTableFilterComposer
    extends Composer<_$AppDatabase, $VehicleTypesTable> {
  $$VehicleTypesTableFilterComposer({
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

  ColumnFilters<String> get typeCode => $composableBuilder(
    column: $table.typeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeName => $composableBuilder(
    column: $table.typeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get averageTareWeight => $composableBuilder(
    column: $table.averageTareWeight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> vehiclesRefs(
    Expression<bool> Function($$VehiclesTableFilterComposer f) f,
  ) {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.vehicleTypeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VehicleTypesTableOrderingComposer
    extends Composer<_$AppDatabase, $VehicleTypesTable> {
  $$VehicleTypesTableOrderingComposer({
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

  ColumnOrderings<String> get typeCode => $composableBuilder(
    column: $table.typeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeName => $composableBuilder(
    column: $table.typeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get averageTareWeight => $composableBuilder(
    column: $table.averageTareWeight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VehicleTypesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehicleTypesTable> {
  $$VehicleTypesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get typeCode =>
      $composableBuilder(column: $table.typeCode, builder: (column) => column);

  GeneratedColumn<String> get typeName =>
      $composableBuilder(column: $table.typeName, builder: (column) => column);

  GeneratedColumn<double> get averageTareWeight => $composableBuilder(
    column: $table.averageTareWeight,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> vehiclesRefs<T extends Object>(
    Expression<T> Function($$VehiclesTableAnnotationComposer a) f,
  ) {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.vehicleTypeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VehicleTypesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehicleTypesTable,
          VehicleType,
          $$VehicleTypesTableFilterComposer,
          $$VehicleTypesTableOrderingComposer,
          $$VehicleTypesTableAnnotationComposer,
          $$VehicleTypesTableCreateCompanionBuilder,
          $$VehicleTypesTableUpdateCompanionBuilder,
          (VehicleType, $$VehicleTypesTableReferences),
          VehicleType,
          PrefetchHooks Function({bool vehiclesRefs})
        > {
  $$VehicleTypesTableTableManager(_$AppDatabase db, $VehicleTypesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehicleTypesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehicleTypesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehicleTypesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> typeCode = const Value.absent(),
                Value<String> typeName = const Value.absent(),
                Value<double?> averageTareWeight = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => VehicleTypesCompanion(
                id: id,
                typeCode: typeCode,
                typeName: typeName,
                averageTareWeight: averageTareWeight,
                description: description,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String typeCode,
                required String typeName,
                Value<double?> averageTareWeight = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => VehicleTypesCompanion.insert(
                id: id,
                typeCode: typeCode,
                typeName: typeName,
                averageTareWeight: averageTareWeight,
                description: description,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VehicleTypesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehiclesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (vehiclesRefs) db.vehicles],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (vehiclesRefs)
                    await $_getPrefetchedData<
                      VehicleType,
                      $VehicleTypesTable,
                      Vehicle
                    >(
                      currentTable: table,
                      referencedTable: $$VehicleTypesTableReferences
                          ._vehiclesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$VehicleTypesTableReferences(
                            db,
                            table,
                            p0,
                          ).vehiclesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.vehicleTypeId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$VehicleTypesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehicleTypesTable,
      VehicleType,
      $$VehicleTypesTableFilterComposer,
      $$VehicleTypesTableOrderingComposer,
      $$VehicleTypesTableAnnotationComposer,
      $$VehicleTypesTableCreateCompanionBuilder,
      $$VehicleTypesTableUpdateCompanionBuilder,
      (VehicleType, $$VehicleTypesTableReferences),
      VehicleType,
      PrefetchHooks Function({bool vehiclesRefs})
    >;
typedef $$DriversTableCreateCompanionBuilder =
    DriversCompanion Function({
      Value<int> id,
      required String driverId,
      required String driverName,
      required String licenseNumber,
      required String contactNumber,
      Value<String?> address,
      Value<String?> associatedCompany,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$DriversTableUpdateCompanionBuilder =
    DriversCompanion Function({
      Value<int> id,
      Value<String> driverId,
      Value<String> driverName,
      Value<String> licenseNumber,
      Value<String> contactNumber,
      Value<String?> address,
      Value<String?> associatedCompany,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$DriversTableReferences
    extends BaseReferences<_$AppDatabase, $DriversTable, Driver> {
  $$DriversTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$VehiclesTable, List<Vehicle>> _vehiclesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.vehicles,
    aliasName: $_aliasNameGenerator(db.drivers.id, db.vehicles.driverId),
  );

  $$VehiclesTableProcessedTableManager get vehiclesRefs {
    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.driverId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_vehiclesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DriversTableFilterComposer
    extends Composer<_$AppDatabase, $DriversTable> {
  $$DriversTableFilterComposer({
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

  ColumnFilters<String> get driverId => $composableBuilder(
    column: $table.driverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get licenseNumber => $composableBuilder(
    column: $table.licenseNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactNumber => $composableBuilder(
    column: $table.contactNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get associatedCompany => $composableBuilder(
    column: $table.associatedCompany,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> vehiclesRefs(
    Expression<bool> Function($$VehiclesTableFilterComposer f) f,
  ) {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.driverId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DriversTableOrderingComposer
    extends Composer<_$AppDatabase, $DriversTable> {
  $$DriversTableOrderingComposer({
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

  ColumnOrderings<String> get driverId => $composableBuilder(
    column: $table.driverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get licenseNumber => $composableBuilder(
    column: $table.licenseNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactNumber => $composableBuilder(
    column: $table.contactNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get associatedCompany => $composableBuilder(
    column: $table.associatedCompany,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DriversTableAnnotationComposer
    extends Composer<_$AppDatabase, $DriversTable> {
  $$DriversTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get driverId =>
      $composableBuilder(column: $table.driverId, builder: (column) => column);

  GeneratedColumn<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get licenseNumber => $composableBuilder(
    column: $table.licenseNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contactNumber => $composableBuilder(
    column: $table.contactNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get associatedCompany => $composableBuilder(
    column: $table.associatedCompany,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> vehiclesRefs<T extends Object>(
    Expression<T> Function($$VehiclesTableAnnotationComposer a) f,
  ) {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.driverId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DriversTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DriversTable,
          Driver,
          $$DriversTableFilterComposer,
          $$DriversTableOrderingComposer,
          $$DriversTableAnnotationComposer,
          $$DriversTableCreateCompanionBuilder,
          $$DriversTableUpdateCompanionBuilder,
          (Driver, $$DriversTableReferences),
          Driver,
          PrefetchHooks Function({bool vehiclesRefs})
        > {
  $$DriversTableTableManager(_$AppDatabase db, $DriversTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DriversTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DriversTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DriversTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> driverId = const Value.absent(),
                Value<String> driverName = const Value.absent(),
                Value<String> licenseNumber = const Value.absent(),
                Value<String> contactNumber = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> associatedCompany = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => DriversCompanion(
                id: id,
                driverId: driverId,
                driverName: driverName,
                licenseNumber: licenseNumber,
                contactNumber: contactNumber,
                address: address,
                associatedCompany: associatedCompany,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String driverId,
                required String driverName,
                required String licenseNumber,
                required String contactNumber,
                Value<String?> address = const Value.absent(),
                Value<String?> associatedCompany = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => DriversCompanion.insert(
                id: id,
                driverId: driverId,
                driverName: driverName,
                licenseNumber: licenseNumber,
                contactNumber: contactNumber,
                address: address,
                associatedCompany: associatedCompany,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DriversTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehiclesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (vehiclesRefs) db.vehicles],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (vehiclesRefs)
                    await $_getPrefetchedData<Driver, $DriversTable, Vehicle>(
                      currentTable: table,
                      referencedTable: $$DriversTableReferences
                          ._vehiclesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$DriversTableReferences(db, table, p0).vehiclesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.driverId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$DriversTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DriversTable,
      Driver,
      $$DriversTableFilterComposer,
      $$DriversTableOrderingComposer,
      $$DriversTableAnnotationComposer,
      $$DriversTableCreateCompanionBuilder,
      $$DriversTableUpdateCompanionBuilder,
      (Driver, $$DriversTableReferences),
      Driver,
      PrefetchHooks Function({bool vehiclesRefs})
    >;
typedef $$VehiclesTableCreateCompanionBuilder =
    VehiclesCompanion Function({
      Value<int> id,
      required String registrationNumber,
      Value<int?> vehicleTypeId,
      Value<String?> ownerCompanyName,
      Value<int?> driverId,
      Value<String?> driverName,
      Value<String?> driverContactNumber,
      Value<double?> tareWeight,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$VehiclesTableUpdateCompanionBuilder =
    VehiclesCompanion Function({
      Value<int> id,
      Value<String> registrationNumber,
      Value<int?> vehicleTypeId,
      Value<String?> ownerCompanyName,
      Value<int?> driverId,
      Value<String?> driverName,
      Value<String?> driverContactNumber,
      Value<double?> tareWeight,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$VehiclesTableReferences
    extends BaseReferences<_$AppDatabase, $VehiclesTable, Vehicle> {
  $$VehiclesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehicleTypesTable _vehicleTypeIdTable(_$AppDatabase db) =>
      db.vehicleTypes.createAlias(
        $_aliasNameGenerator(db.vehicles.vehicleTypeId, db.vehicleTypes.id),
      );

  $$VehicleTypesTableProcessedTableManager? get vehicleTypeId {
    final $_column = $_itemColumn<int>('vehicle_type_id');
    if ($_column == null) return null;
    final manager = $$VehicleTypesTableTableManager(
      $_db,
      $_db.vehicleTypes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleTypeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $DriversTable _driverIdTable(_$AppDatabase db) => db.drivers
      .createAlias($_aliasNameGenerator(db.vehicles.driverId, db.drivers.id));

  $$DriversTableProcessedTableManager? get driverId {
    final $_column = $_itemColumn<int>('driver_id');
    if ($_column == null) return null;
    final manager = $$DriversTableTableManager(
      $_db,
      $_db.drivers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_driverIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $WeighbridgeTransactionsTable,
    List<WeighbridgeTransaction>
  >
  _weighbridgeTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.weighbridgeTransactions,
        aliasName: $_aliasNameGenerator(
          db.vehicles.id,
          db.weighbridgeTransactions.vehicleId,
        ),
      );

  $$WeighbridgeTransactionsTableProcessedTableManager
  get weighbridgeTransactionsRefs {
    final manager = $$WeighbridgeTransactionsTableTableManager(
      $_db,
      $_db.weighbridgeTransactions,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _weighbridgeTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VehiclesTableFilterComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableFilterComposer({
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

  ColumnFilters<String> get registrationNumber => $composableBuilder(
    column: $table.registrationNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerCompanyName => $composableBuilder(
    column: $table.ownerCompanyName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get driverContactNumber => $composableBuilder(
    column: $table.driverContactNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tareWeight => $composableBuilder(
    column: $table.tareWeight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehicleTypesTableFilterComposer get vehicleTypeId {
    final $$VehicleTypesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleTypeId,
      referencedTable: $db.vehicleTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleTypesTableFilterComposer(
            $db: $db,
            $table: $db.vehicleTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DriversTableFilterComposer get driverId {
    final $$DriversTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.driverId,
      referencedTable: $db.drivers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DriversTableFilterComposer(
            $db: $db,
            $table: $db.drivers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> weighbridgeTransactionsRefs(
    Expression<bool> Function($$WeighbridgeTransactionsTableFilterComposer f) f,
  ) {
    final $$WeighbridgeTransactionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.weighbridgeTransactions,
          getReferencedColumn: (t) => t.vehicleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WeighbridgeTransactionsTableFilterComposer(
                $db: $db,
                $table: $db.weighbridgeTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$VehiclesTableOrderingComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableOrderingComposer({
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

  ColumnOrderings<String> get registrationNumber => $composableBuilder(
    column: $table.registrationNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerCompanyName => $composableBuilder(
    column: $table.ownerCompanyName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get driverContactNumber => $composableBuilder(
    column: $table.driverContactNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tareWeight => $composableBuilder(
    column: $table.tareWeight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehicleTypesTableOrderingComposer get vehicleTypeId {
    final $$VehicleTypesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleTypeId,
      referencedTable: $db.vehicleTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleTypesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicleTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DriversTableOrderingComposer get driverId {
    final $$DriversTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.driverId,
      referencedTable: $db.drivers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DriversTableOrderingComposer(
            $db: $db,
            $table: $db.drivers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehiclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get registrationNumber => $composableBuilder(
    column: $table.registrationNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ownerCompanyName => $composableBuilder(
    column: $table.ownerCompanyName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get driverContactNumber => $composableBuilder(
    column: $table.driverContactNumber,
    builder: (column) => column,
  );

  GeneratedColumn<double> get tareWeight => $composableBuilder(
    column: $table.tareWeight,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$VehicleTypesTableAnnotationComposer get vehicleTypeId {
    final $$VehicleTypesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleTypeId,
      referencedTable: $db.vehicleTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehicleTypesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicleTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DriversTableAnnotationComposer get driverId {
    final $$DriversTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.driverId,
      referencedTable: $db.drivers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DriversTableAnnotationComposer(
            $db: $db,
            $table: $db.drivers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> weighbridgeTransactionsRefs<T extends Object>(
    Expression<T> Function($$WeighbridgeTransactionsTableAnnotationComposer a)
    f,
  ) {
    final $$WeighbridgeTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.weighbridgeTransactions,
          getReferencedColumn: (t) => t.vehicleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WeighbridgeTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.weighbridgeTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$VehiclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehiclesTable,
          Vehicle,
          $$VehiclesTableFilterComposer,
          $$VehiclesTableOrderingComposer,
          $$VehiclesTableAnnotationComposer,
          $$VehiclesTableCreateCompanionBuilder,
          $$VehiclesTableUpdateCompanionBuilder,
          (Vehicle, $$VehiclesTableReferences),
          Vehicle,
          PrefetchHooks Function({
            bool vehicleTypeId,
            bool driverId,
            bool weighbridgeTransactionsRefs,
          })
        > {
  $$VehiclesTableTableManager(_$AppDatabase db, $VehiclesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehiclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehiclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehiclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> registrationNumber = const Value.absent(),
                Value<int?> vehicleTypeId = const Value.absent(),
                Value<String?> ownerCompanyName = const Value.absent(),
                Value<int?> driverId = const Value.absent(),
                Value<String?> driverName = const Value.absent(),
                Value<String?> driverContactNumber = const Value.absent(),
                Value<double?> tareWeight = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => VehiclesCompanion(
                id: id,
                registrationNumber: registrationNumber,
                vehicleTypeId: vehicleTypeId,
                ownerCompanyName: ownerCompanyName,
                driverId: driverId,
                driverName: driverName,
                driverContactNumber: driverContactNumber,
                tareWeight: tareWeight,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String registrationNumber,
                Value<int?> vehicleTypeId = const Value.absent(),
                Value<String?> ownerCompanyName = const Value.absent(),
                Value<int?> driverId = const Value.absent(),
                Value<String?> driverName = const Value.absent(),
                Value<String?> driverContactNumber = const Value.absent(),
                Value<double?> tareWeight = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => VehiclesCompanion.insert(
                id: id,
                registrationNumber: registrationNumber,
                vehicleTypeId: vehicleTypeId,
                ownerCompanyName: ownerCompanyName,
                driverId: driverId,
                driverName: driverName,
                driverContactNumber: driverContactNumber,
                tareWeight: tareWeight,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VehiclesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                vehicleTypeId = false,
                driverId = false,
                weighbridgeTransactionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (weighbridgeTransactionsRefs) db.weighbridgeTransactions,
                  ],
                  addJoins:
                      <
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
                        if (vehicleTypeId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.vehicleTypeId,
                                    referencedTable: $$VehiclesTableReferences
                                        ._vehicleTypeIdTable(db),
                                    referencedColumn: $$VehiclesTableReferences
                                        ._vehicleTypeIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (driverId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.driverId,
                                    referencedTable: $$VehiclesTableReferences
                                        ._driverIdTable(db),
                                    referencedColumn: $$VehiclesTableReferences
                                        ._driverIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (weighbridgeTransactionsRefs)
                        await $_getPrefetchedData<
                          Vehicle,
                          $VehiclesTable,
                          WeighbridgeTransaction
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._weighbridgeTransactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).weighbridgeTransactionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vehicleId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VehiclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehiclesTable,
      Vehicle,
      $$VehiclesTableFilterComposer,
      $$VehiclesTableOrderingComposer,
      $$VehiclesTableAnnotationComposer,
      $$VehiclesTableCreateCompanionBuilder,
      $$VehiclesTableUpdateCompanionBuilder,
      (Vehicle, $$VehiclesTableReferences),
      Vehicle,
      PrefetchHooks Function({
        bool vehicleTypeId,
        bool driverId,
        bool weighbridgeTransactionsRefs,
      })
    >;
typedef $$MaterialsTableCreateCompanionBuilder =
    MaterialsCompanion Function({
      Value<int> id,
      required String materialCode,
      required String materialName,
      Value<String?> category,
      Value<String?> hsnSacCode,
      Value<double?> ratePerUnit,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$MaterialsTableUpdateCompanionBuilder =
    MaterialsCompanion Function({
      Value<int> id,
      Value<String> materialCode,
      Value<String> materialName,
      Value<String?> category,
      Value<String?> hsnSacCode,
      Value<double?> ratePerUnit,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$MaterialsTableReferences
    extends BaseReferences<_$AppDatabase, $MaterialsTable, Material> {
  $$MaterialsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $WeighbridgeTransactionsTable,
    List<WeighbridgeTransaction>
  >
  _weighbridgeTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.weighbridgeTransactions,
        aliasName: $_aliasNameGenerator(
          db.materials.id,
          db.weighbridgeTransactions.materialId,
        ),
      );

  $$WeighbridgeTransactionsTableProcessedTableManager
  get weighbridgeTransactionsRefs {
    final manager = $$WeighbridgeTransactionsTableTableManager(
      $_db,
      $_db.weighbridgeTransactions,
    ).filter((f) => f.materialId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _weighbridgeTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MaterialsTableFilterComposer
    extends Composer<_$AppDatabase, $MaterialsTable> {
  $$MaterialsTableFilterComposer({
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

  ColumnFilters<String> get materialCode => $composableBuilder(
    column: $table.materialCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get materialName => $composableBuilder(
    column: $table.materialName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hsnSacCode => $composableBuilder(
    column: $table.hsnSacCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ratePerUnit => $composableBuilder(
    column: $table.ratePerUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> weighbridgeTransactionsRefs(
    Expression<bool> Function($$WeighbridgeTransactionsTableFilterComposer f) f,
  ) {
    final $$WeighbridgeTransactionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.weighbridgeTransactions,
          getReferencedColumn: (t) => t.materialId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WeighbridgeTransactionsTableFilterComposer(
                $db: $db,
                $table: $db.weighbridgeTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MaterialsTableOrderingComposer
    extends Composer<_$AppDatabase, $MaterialsTable> {
  $$MaterialsTableOrderingComposer({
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

  ColumnOrderings<String> get materialCode => $composableBuilder(
    column: $table.materialCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get materialName => $composableBuilder(
    column: $table.materialName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hsnSacCode => $composableBuilder(
    column: $table.hsnSacCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ratePerUnit => $composableBuilder(
    column: $table.ratePerUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MaterialsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MaterialsTable> {
  $$MaterialsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get materialCode => $composableBuilder(
    column: $table.materialCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get materialName => $composableBuilder(
    column: $table.materialName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get hsnSacCode => $composableBuilder(
    column: $table.hsnSacCode,
    builder: (column) => column,
  );

  GeneratedColumn<double> get ratePerUnit => $composableBuilder(
    column: $table.ratePerUnit,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> weighbridgeTransactionsRefs<T extends Object>(
    Expression<T> Function($$WeighbridgeTransactionsTableAnnotationComposer a)
    f,
  ) {
    final $$WeighbridgeTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.weighbridgeTransactions,
          getReferencedColumn: (t) => t.materialId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WeighbridgeTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.weighbridgeTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MaterialsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MaterialsTable,
          Material,
          $$MaterialsTableFilterComposer,
          $$MaterialsTableOrderingComposer,
          $$MaterialsTableAnnotationComposer,
          $$MaterialsTableCreateCompanionBuilder,
          $$MaterialsTableUpdateCompanionBuilder,
          (Material, $$MaterialsTableReferences),
          Material,
          PrefetchHooks Function({bool weighbridgeTransactionsRefs})
        > {
  $$MaterialsTableTableManager(_$AppDatabase db, $MaterialsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MaterialsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MaterialsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MaterialsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> materialCode = const Value.absent(),
                Value<String> materialName = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> hsnSacCode = const Value.absent(),
                Value<double?> ratePerUnit = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => MaterialsCompanion(
                id: id,
                materialCode: materialCode,
                materialName: materialName,
                category: category,
                hsnSacCode: hsnSacCode,
                ratePerUnit: ratePerUnit,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String materialCode,
                required String materialName,
                Value<String?> category = const Value.absent(),
                Value<String?> hsnSacCode = const Value.absent(),
                Value<double?> ratePerUnit = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => MaterialsCompanion.insert(
                id: id,
                materialCode: materialCode,
                materialName: materialName,
                category: category,
                hsnSacCode: hsnSacCode,
                ratePerUnit: ratePerUnit,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MaterialsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({weighbridgeTransactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (weighbridgeTransactionsRefs) db.weighbridgeTransactions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (weighbridgeTransactionsRefs)
                    await $_getPrefetchedData<
                      Material,
                      $MaterialsTable,
                      WeighbridgeTransaction
                    >(
                      currentTable: table,
                      referencedTable: $$MaterialsTableReferences
                          ._weighbridgeTransactionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MaterialsTableReferences(
                            db,
                            table,
                            p0,
                          ).weighbridgeTransactionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.materialId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MaterialsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MaterialsTable,
      Material,
      $$MaterialsTableFilterComposer,
      $$MaterialsTableOrderingComposer,
      $$MaterialsTableAnnotationComposer,
      $$MaterialsTableCreateCompanionBuilder,
      $$MaterialsTableUpdateCompanionBuilder,
      (Material, $$MaterialsTableReferences),
      Material,
      PrefetchHooks Function({bool weighbridgeTransactionsRefs})
    >;
typedef $$CustomersTableCreateCompanionBuilder =
    CustomersCompanion Function({
      Value<int> id,
      required String customerCode,
      required String customerName,
      Value<String?> contactPerson,
      Value<String?> phoneNumber,
      Value<String?> email,
      Value<String?> address,
      Value<String?> cityState,
      Value<String?> gstNumber,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$CustomersTableUpdateCompanionBuilder =
    CustomersCompanion Function({
      Value<int> id,
      Value<String> customerCode,
      Value<String> customerName,
      Value<String?> contactPerson,
      Value<String?> phoneNumber,
      Value<String?> email,
      Value<String?> address,
      Value<String?> cityState,
      Value<String?> gstNumber,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$CustomersTableReferences
    extends BaseReferences<_$AppDatabase, $CustomersTable, Customer> {
  $$CustomersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $WeighbridgeTransactionsTable,
    List<WeighbridgeTransaction>
  >
  _weighbridgeTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.weighbridgeTransactions,
        aliasName: $_aliasNameGenerator(
          db.customers.id,
          db.weighbridgeTransactions.customerId,
        ),
      );

  $$WeighbridgeTransactionsTableProcessedTableManager
  get weighbridgeTransactionsRefs {
    final manager = $$WeighbridgeTransactionsTableTableManager(
      $_db,
      $_db.weighbridgeTransactions,
    ).filter((f) => f.customerId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _weighbridgeTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CustomersTableFilterComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableFilterComposer({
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

  ColumnFilters<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactPerson => $composableBuilder(
    column: $table.contactPerson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cityState => $composableBuilder(
    column: $table.cityState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gstNumber => $composableBuilder(
    column: $table.gstNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> weighbridgeTransactionsRefs(
    Expression<bool> Function($$WeighbridgeTransactionsTableFilterComposer f) f,
  ) {
    final $$WeighbridgeTransactionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.weighbridgeTransactions,
          getReferencedColumn: (t) => t.customerId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WeighbridgeTransactionsTableFilterComposer(
                $db: $db,
                $table: $db.weighbridgeTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CustomersTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableOrderingComposer({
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

  ColumnOrderings<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactPerson => $composableBuilder(
    column: $table.contactPerson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cityState => $composableBuilder(
    column: $table.cityState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gstNumber => $composableBuilder(
    column: $table.gstNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CustomersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contactPerson => $composableBuilder(
    column: $table.contactPerson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get cityState =>
      $composableBuilder(column: $table.cityState, builder: (column) => column);

  GeneratedColumn<String> get gstNumber =>
      $composableBuilder(column: $table.gstNumber, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> weighbridgeTransactionsRefs<T extends Object>(
    Expression<T> Function($$WeighbridgeTransactionsTableAnnotationComposer a)
    f,
  ) {
    final $$WeighbridgeTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.weighbridgeTransactions,
          getReferencedColumn: (t) => t.customerId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WeighbridgeTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.weighbridgeTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CustomersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomersTable,
          Customer,
          $$CustomersTableFilterComposer,
          $$CustomersTableOrderingComposer,
          $$CustomersTableAnnotationComposer,
          $$CustomersTableCreateCompanionBuilder,
          $$CustomersTableUpdateCompanionBuilder,
          (Customer, $$CustomersTableReferences),
          Customer,
          PrefetchHooks Function({bool weighbridgeTransactionsRefs})
        > {
  $$CustomersTableTableManager(_$AppDatabase db, $CustomersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> customerCode = const Value.absent(),
                Value<String> customerName = const Value.absent(),
                Value<String?> contactPerson = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> cityState = const Value.absent(),
                Value<String?> gstNumber = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => CustomersCompanion(
                id: id,
                customerCode: customerCode,
                customerName: customerName,
                contactPerson: contactPerson,
                phoneNumber: phoneNumber,
                email: email,
                address: address,
                cityState: cityState,
                gstNumber: gstNumber,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String customerCode,
                required String customerName,
                Value<String?> contactPerson = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> cityState = const Value.absent(),
                Value<String?> gstNumber = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => CustomersCompanion.insert(
                id: id,
                customerCode: customerCode,
                customerName: customerName,
                contactPerson: contactPerson,
                phoneNumber: phoneNumber,
                email: email,
                address: address,
                cityState: cityState,
                gstNumber: gstNumber,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CustomersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({weighbridgeTransactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (weighbridgeTransactionsRefs) db.weighbridgeTransactions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (weighbridgeTransactionsRefs)
                    await $_getPrefetchedData<
                      Customer,
                      $CustomersTable,
                      WeighbridgeTransaction
                    >(
                      currentTable: table,
                      referencedTable: $$CustomersTableReferences
                          ._weighbridgeTransactionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CustomersTableReferences(
                            db,
                            table,
                            p0,
                          ).weighbridgeTransactionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.customerId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CustomersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomersTable,
      Customer,
      $$CustomersTableFilterComposer,
      $$CustomersTableOrderingComposer,
      $$CustomersTableAnnotationComposer,
      $$CustomersTableCreateCompanionBuilder,
      $$CustomersTableUpdateCompanionBuilder,
      (Customer, $$CustomersTableReferences),
      Customer,
      PrefetchHooks Function({bool weighbridgeTransactionsRefs})
    >;
typedef $$SuppliersTableCreateCompanionBuilder =
    SuppliersCompanion Function({
      Value<int> id,
      required String supplierCode,
      required String supplierName,
      Value<String?> contactPerson,
      Value<String?> phoneNumber,
      Value<String?> email,
      Value<String?> address,
      Value<String?> cityState,
      Value<String?> gstNumber,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$SuppliersTableUpdateCompanionBuilder =
    SuppliersCompanion Function({
      Value<int> id,
      Value<String> supplierCode,
      Value<String> supplierName,
      Value<String?> contactPerson,
      Value<String?> phoneNumber,
      Value<String?> email,
      Value<String?> address,
      Value<String?> cityState,
      Value<String?> gstNumber,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$SuppliersTableReferences
    extends BaseReferences<_$AppDatabase, $SuppliersTable, Supplier> {
  $$SuppliersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $WeighbridgeTransactionsTable,
    List<WeighbridgeTransaction>
  >
  _weighbridgeTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.weighbridgeTransactions,
        aliasName: $_aliasNameGenerator(
          db.suppliers.id,
          db.weighbridgeTransactions.supplierId,
        ),
      );

  $$WeighbridgeTransactionsTableProcessedTableManager
  get weighbridgeTransactionsRefs {
    final manager = $$WeighbridgeTransactionsTableTableManager(
      $_db,
      $_db.weighbridgeTransactions,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _weighbridgeTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SuppliersTableFilterComposer
    extends Composer<_$AppDatabase, $SuppliersTable> {
  $$SuppliersTableFilterComposer({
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

  ColumnFilters<String> get supplierCode => $composableBuilder(
    column: $table.supplierCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get supplierName => $composableBuilder(
    column: $table.supplierName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactPerson => $composableBuilder(
    column: $table.contactPerson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cityState => $composableBuilder(
    column: $table.cityState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gstNumber => $composableBuilder(
    column: $table.gstNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> weighbridgeTransactionsRefs(
    Expression<bool> Function($$WeighbridgeTransactionsTableFilterComposer f) f,
  ) {
    final $$WeighbridgeTransactionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.weighbridgeTransactions,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WeighbridgeTransactionsTableFilterComposer(
                $db: $db,
                $table: $db.weighbridgeTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SuppliersTableOrderingComposer
    extends Composer<_$AppDatabase, $SuppliersTable> {
  $$SuppliersTableOrderingComposer({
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

  ColumnOrderings<String> get supplierCode => $composableBuilder(
    column: $table.supplierCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get supplierName => $composableBuilder(
    column: $table.supplierName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactPerson => $composableBuilder(
    column: $table.contactPerson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cityState => $composableBuilder(
    column: $table.cityState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gstNumber => $composableBuilder(
    column: $table.gstNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SuppliersTableAnnotationComposer
    extends Composer<_$AppDatabase, $SuppliersTable> {
  $$SuppliersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get supplierCode => $composableBuilder(
    column: $table.supplierCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get supplierName => $composableBuilder(
    column: $table.supplierName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contactPerson => $composableBuilder(
    column: $table.contactPerson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get cityState =>
      $composableBuilder(column: $table.cityState, builder: (column) => column);

  GeneratedColumn<String> get gstNumber =>
      $composableBuilder(column: $table.gstNumber, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> weighbridgeTransactionsRefs<T extends Object>(
    Expression<T> Function($$WeighbridgeTransactionsTableAnnotationComposer a)
    f,
  ) {
    final $$WeighbridgeTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.weighbridgeTransactions,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WeighbridgeTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.weighbridgeTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SuppliersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SuppliersTable,
          Supplier,
          $$SuppliersTableFilterComposer,
          $$SuppliersTableOrderingComposer,
          $$SuppliersTableAnnotationComposer,
          $$SuppliersTableCreateCompanionBuilder,
          $$SuppliersTableUpdateCompanionBuilder,
          (Supplier, $$SuppliersTableReferences),
          Supplier,
          PrefetchHooks Function({bool weighbridgeTransactionsRefs})
        > {
  $$SuppliersTableTableManager(_$AppDatabase db, $SuppliersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SuppliersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SuppliersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SuppliersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> supplierCode = const Value.absent(),
                Value<String> supplierName = const Value.absent(),
                Value<String?> contactPerson = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> cityState = const Value.absent(),
                Value<String?> gstNumber = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SuppliersCompanion(
                id: id,
                supplierCode: supplierCode,
                supplierName: supplierName,
                contactPerson: contactPerson,
                phoneNumber: phoneNumber,
                email: email,
                address: address,
                cityState: cityState,
                gstNumber: gstNumber,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String supplierCode,
                required String supplierName,
                Value<String?> contactPerson = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> cityState = const Value.absent(),
                Value<String?> gstNumber = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SuppliersCompanion.insert(
                id: id,
                supplierCode: supplierCode,
                supplierName: supplierName,
                contactPerson: contactPerson,
                phoneNumber: phoneNumber,
                email: email,
                address: address,
                cityState: cityState,
                gstNumber: gstNumber,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SuppliersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({weighbridgeTransactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (weighbridgeTransactionsRefs) db.weighbridgeTransactions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (weighbridgeTransactionsRefs)
                    await $_getPrefetchedData<
                      Supplier,
                      $SuppliersTable,
                      WeighbridgeTransaction
                    >(
                      currentTable: table,
                      referencedTable: $$SuppliersTableReferences
                          ._weighbridgeTransactionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SuppliersTableReferences(
                            db,
                            table,
                            p0,
                          ).weighbridgeTransactionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.supplierId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SuppliersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SuppliersTable,
      Supplier,
      $$SuppliersTableFilterComposer,
      $$SuppliersTableOrderingComposer,
      $$SuppliersTableAnnotationComposer,
      $$SuppliersTableCreateCompanionBuilder,
      $$SuppliersTableUpdateCompanionBuilder,
      (Supplier, $$SuppliersTableReferences),
      Supplier,
      PrefetchHooks Function({bool weighbridgeTransactionsRefs})
    >;
typedef $$LocationsTableCreateCompanionBuilder =
    LocationsCompanion Function({
      Value<int> id,
      required String branchCode,
      required String branchName,
      Value<String?> address,
      Value<double?> weighbridgeCapacity,
      Value<String?> contactPerson,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$LocationsTableUpdateCompanionBuilder =
    LocationsCompanion Function({
      Value<int> id,
      Value<String> branchCode,
      Value<String> branchName,
      Value<String?> address,
      Value<double?> weighbridgeCapacity,
      Value<String?> contactPerson,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$LocationsTableFilterComposer
    extends Composer<_$AppDatabase, $LocationsTable> {
  $$LocationsTableFilterComposer({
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

  ColumnFilters<String> get branchCode => $composableBuilder(
    column: $table.branchCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get branchName => $composableBuilder(
    column: $table.branchName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weighbridgeCapacity => $composableBuilder(
    column: $table.weighbridgeCapacity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactPerson => $composableBuilder(
    column: $table.contactPerson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocationsTable> {
  $$LocationsTableOrderingComposer({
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

  ColumnOrderings<String> get branchCode => $composableBuilder(
    column: $table.branchCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get branchName => $composableBuilder(
    column: $table.branchName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weighbridgeCapacity => $composableBuilder(
    column: $table.weighbridgeCapacity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactPerson => $composableBuilder(
    column: $table.contactPerson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocationsTable> {
  $$LocationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get branchCode => $composableBuilder(
    column: $table.branchCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get branchName => $composableBuilder(
    column: $table.branchName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<double> get weighbridgeCapacity => $composableBuilder(
    column: $table.weighbridgeCapacity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contactPerson => $composableBuilder(
    column: $table.contactPerson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocationsTable,
          Location,
          $$LocationsTableFilterComposer,
          $$LocationsTableOrderingComposer,
          $$LocationsTableAnnotationComposer,
          $$LocationsTableCreateCompanionBuilder,
          $$LocationsTableUpdateCompanionBuilder,
          (Location, BaseReferences<_$AppDatabase, $LocationsTable, Location>),
          Location,
          PrefetchHooks Function()
        > {
  $$LocationsTableTableManager(_$AppDatabase db, $LocationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> branchCode = const Value.absent(),
                Value<String> branchName = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<double?> weighbridgeCapacity = const Value.absent(),
                Value<String?> contactPerson = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => LocationsCompanion(
                id: id,
                branchCode: branchCode,
                branchName: branchName,
                address: address,
                weighbridgeCapacity: weighbridgeCapacity,
                contactPerson: contactPerson,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String branchCode,
                required String branchName,
                Value<String?> address = const Value.absent(),
                Value<double?> weighbridgeCapacity = const Value.absent(),
                Value<String?> contactPerson = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => LocationsCompanion.insert(
                id: id,
                branchCode: branchCode,
                branchName: branchName,
                address: address,
                weighbridgeCapacity: weighbridgeCapacity,
                contactPerson: contactPerson,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocationsTable,
      Location,
      $$LocationsTableFilterComposer,
      $$LocationsTableOrderingComposer,
      $$LocationsTableAnnotationComposer,
      $$LocationsTableCreateCompanionBuilder,
      $$LocationsTableUpdateCompanionBuilder,
      (Location, BaseReferences<_$AppDatabase, $LocationsTable, Location>),
      Location,
      PrefetchHooks Function()
    >;
typedef $$TransportersTableCreateCompanionBuilder =
    TransportersCompanion Function({
      Value<int> id,
      required String transporterCode,
      required String transporterName,
      Value<String?> contactPerson,
      Value<String?> phoneEmail,
      Value<String?> address,
      Value<String?> gstNumber,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$TransportersTableUpdateCompanionBuilder =
    TransportersCompanion Function({
      Value<int> id,
      Value<String> transporterCode,
      Value<String> transporterName,
      Value<String?> contactPerson,
      Value<String?> phoneEmail,
      Value<String?> address,
      Value<String?> gstNumber,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$TransportersTableReferences
    extends BaseReferences<_$AppDatabase, $TransportersTable, Transporter> {
  $$TransportersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $WeighbridgeTransactionsTable,
    List<WeighbridgeTransaction>
  >
  _weighbridgeTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.weighbridgeTransactions,
        aliasName: $_aliasNameGenerator(
          db.transporters.id,
          db.weighbridgeTransactions.transporterId,
        ),
      );

  $$WeighbridgeTransactionsTableProcessedTableManager
  get weighbridgeTransactionsRefs {
    final manager = $$WeighbridgeTransactionsTableTableManager(
      $_db,
      $_db.weighbridgeTransactions,
    ).filter((f) => f.transporterId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _weighbridgeTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TransportersTableFilterComposer
    extends Composer<_$AppDatabase, $TransportersTable> {
  $$TransportersTableFilterComposer({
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

  ColumnFilters<String> get transporterCode => $composableBuilder(
    column: $table.transporterCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transporterName => $composableBuilder(
    column: $table.transporterName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactPerson => $composableBuilder(
    column: $table.contactPerson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneEmail => $composableBuilder(
    column: $table.phoneEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gstNumber => $composableBuilder(
    column: $table.gstNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> weighbridgeTransactionsRefs(
    Expression<bool> Function($$WeighbridgeTransactionsTableFilterComposer f) f,
  ) {
    final $$WeighbridgeTransactionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.weighbridgeTransactions,
          getReferencedColumn: (t) => t.transporterId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WeighbridgeTransactionsTableFilterComposer(
                $db: $db,
                $table: $db.weighbridgeTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TransportersTableOrderingComposer
    extends Composer<_$AppDatabase, $TransportersTable> {
  $$TransportersTableOrderingComposer({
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

  ColumnOrderings<String> get transporterCode => $composableBuilder(
    column: $table.transporterCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transporterName => $composableBuilder(
    column: $table.transporterName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactPerson => $composableBuilder(
    column: $table.contactPerson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneEmail => $composableBuilder(
    column: $table.phoneEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gstNumber => $composableBuilder(
    column: $table.gstNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TransportersTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransportersTable> {
  $$TransportersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get transporterCode => $composableBuilder(
    column: $table.transporterCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transporterName => $composableBuilder(
    column: $table.transporterName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contactPerson => $composableBuilder(
    column: $table.contactPerson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phoneEmail => $composableBuilder(
    column: $table.phoneEmail,
    builder: (column) => column,
  );

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get gstNumber =>
      $composableBuilder(column: $table.gstNumber, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> weighbridgeTransactionsRefs<T extends Object>(
    Expression<T> Function($$WeighbridgeTransactionsTableAnnotationComposer a)
    f,
  ) {
    final $$WeighbridgeTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.weighbridgeTransactions,
          getReferencedColumn: (t) => t.transporterId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WeighbridgeTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.weighbridgeTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TransportersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransportersTable,
          Transporter,
          $$TransportersTableFilterComposer,
          $$TransportersTableOrderingComposer,
          $$TransportersTableAnnotationComposer,
          $$TransportersTableCreateCompanionBuilder,
          $$TransportersTableUpdateCompanionBuilder,
          (Transporter, $$TransportersTableReferences),
          Transporter,
          PrefetchHooks Function({bool weighbridgeTransactionsRefs})
        > {
  $$TransportersTableTableManager(_$AppDatabase db, $TransportersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransportersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransportersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransportersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> transporterCode = const Value.absent(),
                Value<String> transporterName = const Value.absent(),
                Value<String?> contactPerson = const Value.absent(),
                Value<String?> phoneEmail = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> gstNumber = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => TransportersCompanion(
                id: id,
                transporterCode: transporterCode,
                transporterName: transporterName,
                contactPerson: contactPerson,
                phoneEmail: phoneEmail,
                address: address,
                gstNumber: gstNumber,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String transporterCode,
                required String transporterName,
                Value<String?> contactPerson = const Value.absent(),
                Value<String?> phoneEmail = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> gstNumber = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => TransportersCompanion.insert(
                id: id,
                transporterCode: transporterCode,
                transporterName: transporterName,
                contactPerson: contactPerson,
                phoneEmail: phoneEmail,
                address: address,
                gstNumber: gstNumber,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TransportersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({weighbridgeTransactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (weighbridgeTransactionsRefs) db.weighbridgeTransactions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (weighbridgeTransactionsRefs)
                    await $_getPrefetchedData<
                      Transporter,
                      $TransportersTable,
                      WeighbridgeTransaction
                    >(
                      currentTable: table,
                      referencedTable: $$TransportersTableReferences
                          ._weighbridgeTransactionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TransportersTableReferences(
                            db,
                            table,
                            p0,
                          ).weighbridgeTransactionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.transporterId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TransportersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransportersTable,
      Transporter,
      $$TransportersTableFilterComposer,
      $$TransportersTableOrderingComposer,
      $$TransportersTableAnnotationComposer,
      $$TransportersTableCreateCompanionBuilder,
      $$TransportersTableUpdateCompanionBuilder,
      (Transporter, $$TransportersTableReferences),
      Transporter,
      PrefetchHooks Function({bool weighbridgeTransactionsRefs})
    >;
typedef $$UsersTableCreateCompanionBuilder =
    UsersCompanion Function({
      Value<int> id,
      required String username,
      required String password,
      required String fullName,
      required String role,
      Value<String?> email,
      Value<String?> phoneNumber,
      Value<String?> assignedBranch,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$UsersTableUpdateCompanionBuilder =
    UsersCompanion Function({
      Value<int> id,
      Value<String> username,
      Value<String> password,
      Value<String> fullName,
      Value<String> role,
      Value<String?> email,
      Value<String?> phoneNumber,
      Value<String?> assignedBranch,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$UsersTableFilterComposer extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableFilterComposer({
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

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assignedBranch => $composableBuilder(
    column: $table.assignedBranch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UsersTableOrderingComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableOrderingComposer({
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

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assignedBranch => $composableBuilder(
    column: $table.assignedBranch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsersTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get password =>
      $composableBuilder(column: $table.password, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get assignedBranch => $composableBuilder(
    column: $table.assignedBranch,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UsersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsersTable,
          User,
          $$UsersTableFilterComposer,
          $$UsersTableOrderingComposer,
          $$UsersTableAnnotationComposer,
          $$UsersTableCreateCompanionBuilder,
          $$UsersTableUpdateCompanionBuilder,
          (User, BaseReferences<_$AppDatabase, $UsersTable, User>),
          User,
          PrefetchHooks Function()
        > {
  $$UsersTableTableManager(_$AppDatabase db, $UsersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String> password = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> assignedBranch = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => UsersCompanion(
                id: id,
                username: username,
                password: password,
                fullName: fullName,
                role: role,
                email: email,
                phoneNumber: phoneNumber,
                assignedBranch: assignedBranch,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String username,
                required String password,
                required String fullName,
                required String role,
                Value<String?> email = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> assignedBranch = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => UsersCompanion.insert(
                id: id,
                username: username,
                password: password,
                fullName: fullName,
                role: role,
                email: email,
                phoneNumber: phoneNumber,
                assignedBranch: assignedBranch,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UsersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsersTable,
      User,
      $$UsersTableFilterComposer,
      $$UsersTableOrderingComposer,
      $$UsersTableAnnotationComposer,
      $$UsersTableCreateCompanionBuilder,
      $$UsersTableUpdateCompanionBuilder,
      (User, BaseReferences<_$AppDatabase, $UsersTable, User>),
      User,
      PrefetchHooks Function()
    >;
typedef $$CompanySettingsTableCreateCompanionBuilder =
    CompanySettingsCompanion Function({
      Value<int> id,
      required String companyName,
      Value<String?> address,
      Value<String?> phoneEmail,
      Value<String?> gstNumber,
      Value<double?> weighbridgeCapacity,
      Value<String?> ticketPrefixFormat,
      Value<String?> financialYearStart,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$CompanySettingsTableUpdateCompanionBuilder =
    CompanySettingsCompanion Function({
      Value<int> id,
      Value<String> companyName,
      Value<String?> address,
      Value<String?> phoneEmail,
      Value<String?> gstNumber,
      Value<double?> weighbridgeCapacity,
      Value<String?> ticketPrefixFormat,
      Value<String?> financialYearStart,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$CompanySettingsTableFilterComposer
    extends Composer<_$AppDatabase, $CompanySettingsTable> {
  $$CompanySettingsTableFilterComposer({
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

  ColumnFilters<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneEmail => $composableBuilder(
    column: $table.phoneEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gstNumber => $composableBuilder(
    column: $table.gstNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weighbridgeCapacity => $composableBuilder(
    column: $table.weighbridgeCapacity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ticketPrefixFormat => $composableBuilder(
    column: $table.ticketPrefixFormat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get financialYearStart => $composableBuilder(
    column: $table.financialYearStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CompanySettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $CompanySettingsTable> {
  $$CompanySettingsTableOrderingComposer({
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

  ColumnOrderings<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneEmail => $composableBuilder(
    column: $table.phoneEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gstNumber => $composableBuilder(
    column: $table.gstNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weighbridgeCapacity => $composableBuilder(
    column: $table.weighbridgeCapacity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ticketPrefixFormat => $composableBuilder(
    column: $table.ticketPrefixFormat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get financialYearStart => $composableBuilder(
    column: $table.financialYearStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CompanySettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CompanySettingsTable> {
  $$CompanySettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get phoneEmail => $composableBuilder(
    column: $table.phoneEmail,
    builder: (column) => column,
  );

  GeneratedColumn<String> get gstNumber =>
      $composableBuilder(column: $table.gstNumber, builder: (column) => column);

  GeneratedColumn<double> get weighbridgeCapacity => $composableBuilder(
    column: $table.weighbridgeCapacity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ticketPrefixFormat => $composableBuilder(
    column: $table.ticketPrefixFormat,
    builder: (column) => column,
  );

  GeneratedColumn<String> get financialYearStart => $composableBuilder(
    column: $table.financialYearStart,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CompanySettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CompanySettingsTable,
          CompanySetting,
          $$CompanySettingsTableFilterComposer,
          $$CompanySettingsTableOrderingComposer,
          $$CompanySettingsTableAnnotationComposer,
          $$CompanySettingsTableCreateCompanionBuilder,
          $$CompanySettingsTableUpdateCompanionBuilder,
          (
            CompanySetting,
            BaseReferences<
              _$AppDatabase,
              $CompanySettingsTable,
              CompanySetting
            >,
          ),
          CompanySetting,
          PrefetchHooks Function()
        > {
  $$CompanySettingsTableTableManager(
    _$AppDatabase db,
    $CompanySettingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CompanySettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CompanySettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CompanySettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> companyName = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> phoneEmail = const Value.absent(),
                Value<String?> gstNumber = const Value.absent(),
                Value<double?> weighbridgeCapacity = const Value.absent(),
                Value<String?> ticketPrefixFormat = const Value.absent(),
                Value<String?> financialYearStart = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => CompanySettingsCompanion(
                id: id,
                companyName: companyName,
                address: address,
                phoneEmail: phoneEmail,
                gstNumber: gstNumber,
                weighbridgeCapacity: weighbridgeCapacity,
                ticketPrefixFormat: ticketPrefixFormat,
                financialYearStart: financialYearStart,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String companyName,
                Value<String?> address = const Value.absent(),
                Value<String?> phoneEmail = const Value.absent(),
                Value<String?> gstNumber = const Value.absent(),
                Value<double?> weighbridgeCapacity = const Value.absent(),
                Value<String?> ticketPrefixFormat = const Value.absent(),
                Value<String?> financialYearStart = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => CompanySettingsCompanion.insert(
                id: id,
                companyName: companyName,
                address: address,
                phoneEmail: phoneEmail,
                gstNumber: gstNumber,
                weighbridgeCapacity: weighbridgeCapacity,
                ticketPrefixFormat: ticketPrefixFormat,
                financialYearStart: financialYearStart,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CompanySettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CompanySettingsTable,
      CompanySetting,
      $$CompanySettingsTableFilterComposer,
      $$CompanySettingsTableOrderingComposer,
      $$CompanySettingsTableAnnotationComposer,
      $$CompanySettingsTableCreateCompanionBuilder,
      $$CompanySettingsTableUpdateCompanionBuilder,
      (
        CompanySetting,
        BaseReferences<_$AppDatabase, $CompanySettingsTable, CompanySetting>,
      ),
      CompanySetting,
      PrefetchHooks Function()
    >;
typedef $$TicketConfigurationsTableCreateCompanionBuilder =
    TicketConfigurationsCompanion Function({
      Value<int> id,
      Value<String?> headerText,
      Value<String?> footerText,
      Value<int> numberOfCopies,
      Value<bool> barcodeQrEnabled,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$TicketConfigurationsTableUpdateCompanionBuilder =
    TicketConfigurationsCompanion Function({
      Value<int> id,
      Value<String?> headerText,
      Value<String?> footerText,
      Value<int> numberOfCopies,
      Value<bool> barcodeQrEnabled,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$TicketConfigurationsTableFilterComposer
    extends Composer<_$AppDatabase, $TicketConfigurationsTable> {
  $$TicketConfigurationsTableFilterComposer({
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

  ColumnFilters<String> get headerText => $composableBuilder(
    column: $table.headerText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get footerText => $composableBuilder(
    column: $table.footerText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numberOfCopies => $composableBuilder(
    column: $table.numberOfCopies,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get barcodeQrEnabled => $composableBuilder(
    column: $table.barcodeQrEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TicketConfigurationsTableOrderingComposer
    extends Composer<_$AppDatabase, $TicketConfigurationsTable> {
  $$TicketConfigurationsTableOrderingComposer({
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

  ColumnOrderings<String> get headerText => $composableBuilder(
    column: $table.headerText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get footerText => $composableBuilder(
    column: $table.footerText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numberOfCopies => $composableBuilder(
    column: $table.numberOfCopies,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get barcodeQrEnabled => $composableBuilder(
    column: $table.barcodeQrEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TicketConfigurationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TicketConfigurationsTable> {
  $$TicketConfigurationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get headerText => $composableBuilder(
    column: $table.headerText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get footerText => $composableBuilder(
    column: $table.footerText,
    builder: (column) => column,
  );

  GeneratedColumn<int> get numberOfCopies => $composableBuilder(
    column: $table.numberOfCopies,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get barcodeQrEnabled => $composableBuilder(
    column: $table.barcodeQrEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$TicketConfigurationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TicketConfigurationsTable,
          TicketConfiguration,
          $$TicketConfigurationsTableFilterComposer,
          $$TicketConfigurationsTableOrderingComposer,
          $$TicketConfigurationsTableAnnotationComposer,
          $$TicketConfigurationsTableCreateCompanionBuilder,
          $$TicketConfigurationsTableUpdateCompanionBuilder,
          (
            TicketConfiguration,
            BaseReferences<
              _$AppDatabase,
              $TicketConfigurationsTable,
              TicketConfiguration
            >,
          ),
          TicketConfiguration,
          PrefetchHooks Function()
        > {
  $$TicketConfigurationsTableTableManager(
    _$AppDatabase db,
    $TicketConfigurationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TicketConfigurationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TicketConfigurationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TicketConfigurationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> headerText = const Value.absent(),
                Value<String?> footerText = const Value.absent(),
                Value<int> numberOfCopies = const Value.absent(),
                Value<bool> barcodeQrEnabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => TicketConfigurationsCompanion(
                id: id,
                headerText: headerText,
                footerText: footerText,
                numberOfCopies: numberOfCopies,
                barcodeQrEnabled: barcodeQrEnabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> headerText = const Value.absent(),
                Value<String?> footerText = const Value.absent(),
                Value<int> numberOfCopies = const Value.absent(),
                Value<bool> barcodeQrEnabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => TicketConfigurationsCompanion.insert(
                id: id,
                headerText: headerText,
                footerText: footerText,
                numberOfCopies: numberOfCopies,
                barcodeQrEnabled: barcodeQrEnabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TicketConfigurationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TicketConfigurationsTable,
      TicketConfiguration,
      $$TicketConfigurationsTableFilterComposer,
      $$TicketConfigurationsTableOrderingComposer,
      $$TicketConfigurationsTableAnnotationComposer,
      $$TicketConfigurationsTableCreateCompanionBuilder,
      $$TicketConfigurationsTableUpdateCompanionBuilder,
      (
        TicketConfiguration,
        BaseReferences<
          _$AppDatabase,
          $TicketConfigurationsTable,
          TicketConfiguration
        >,
      ),
      TicketConfiguration,
      PrefetchHooks Function()
    >;
typedef $$WeighbridgesTableCreateCompanionBuilder =
    WeighbridgesCompanion Function({
      Value<int> id,
      required String weighbridgeId,
      required String weighbridgeName,
      Value<String?> location,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$WeighbridgesTableUpdateCompanionBuilder =
    WeighbridgesCompanion Function({
      Value<int> id,
      Value<String> weighbridgeId,
      Value<String> weighbridgeName,
      Value<String?> location,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$WeighbridgesTableFilterComposer
    extends Composer<_$AppDatabase, $WeighbridgesTable> {
  $$WeighbridgesTableFilterComposer({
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

  ColumnFilters<String> get weighbridgeId => $composableBuilder(
    column: $table.weighbridgeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weighbridgeName => $composableBuilder(
    column: $table.weighbridgeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WeighbridgesTableOrderingComposer
    extends Composer<_$AppDatabase, $WeighbridgesTable> {
  $$WeighbridgesTableOrderingComposer({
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

  ColumnOrderings<String> get weighbridgeId => $composableBuilder(
    column: $table.weighbridgeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weighbridgeName => $composableBuilder(
    column: $table.weighbridgeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WeighbridgesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WeighbridgesTable> {
  $$WeighbridgesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get weighbridgeId => $composableBuilder(
    column: $table.weighbridgeId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get weighbridgeName => $composableBuilder(
    column: $table.weighbridgeName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$WeighbridgesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WeighbridgesTable,
          Weighbridge,
          $$WeighbridgesTableFilterComposer,
          $$WeighbridgesTableOrderingComposer,
          $$WeighbridgesTableAnnotationComposer,
          $$WeighbridgesTableCreateCompanionBuilder,
          $$WeighbridgesTableUpdateCompanionBuilder,
          (
            Weighbridge,
            BaseReferences<_$AppDatabase, $WeighbridgesTable, Weighbridge>,
          ),
          Weighbridge,
          PrefetchHooks Function()
        > {
  $$WeighbridgesTableTableManager(_$AppDatabase db, $WeighbridgesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeighbridgesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeighbridgesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeighbridgesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> weighbridgeId = const Value.absent(),
                Value<String> weighbridgeName = const Value.absent(),
                Value<String?> location = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => WeighbridgesCompanion(
                id: id,
                weighbridgeId: weighbridgeId,
                weighbridgeName: weighbridgeName,
                location: location,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String weighbridgeId,
                required String weighbridgeName,
                Value<String?> location = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => WeighbridgesCompanion.insert(
                id: id,
                weighbridgeId: weighbridgeId,
                weighbridgeName: weighbridgeName,
                location: location,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WeighbridgesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WeighbridgesTable,
      Weighbridge,
      $$WeighbridgesTableFilterComposer,
      $$WeighbridgesTableOrderingComposer,
      $$WeighbridgesTableAnnotationComposer,
      $$WeighbridgesTableCreateCompanionBuilder,
      $$WeighbridgesTableUpdateCompanionBuilder,
      (
        Weighbridge,
        BaseReferences<_$AppDatabase, $WeighbridgesTable, Weighbridge>,
      ),
      Weighbridge,
      PrefetchHooks Function()
    >;
typedef $$WeighbridgeTransactionsTableCreateCompanionBuilder =
    WeighbridgeTransactionsCompanion Function({
      Value<int> id,
      required String ticketNumber,
      Value<DateTime> ticketDate,
      Value<int?> vehicleId,
      Value<String?> vehicleNumber,
      Value<String?> driverName,
      Value<String?> weighbridgeNo,
      Value<String?> companyName,
      Value<String?> partyName,
      Value<String?> owner,
      Value<int?> customerId,
      Value<int?> supplierId,
      Value<int?> transporterId,
      Value<int?> materialId,
      Value<String?> materialName,
      Value<int?> loadingLocationId,
      Value<String?> loadingPlace,
      Value<int?> unloadingLocationId,
      Value<String?> unloadingPlace,
      Value<double?> grossWeight,
      Value<DateTime?> grossWeightTime,
      Value<double?> tareWeight,
      Value<DateTime?> tareWeightTime,
      Value<double?> netWeight,
      Value<String?> remarks,
      Value<String> status,
      Value<String?> grossWeightImage,
      Value<String?> tareWeightImage,
      Value<int?> createdByUserId,
      Value<int?> updatedByUserId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$WeighbridgeTransactionsTableUpdateCompanionBuilder =
    WeighbridgeTransactionsCompanion Function({
      Value<int> id,
      Value<String> ticketNumber,
      Value<DateTime> ticketDate,
      Value<int?> vehicleId,
      Value<String?> vehicleNumber,
      Value<String?> driverName,
      Value<String?> weighbridgeNo,
      Value<String?> companyName,
      Value<String?> partyName,
      Value<String?> owner,
      Value<int?> customerId,
      Value<int?> supplierId,
      Value<int?> transporterId,
      Value<int?> materialId,
      Value<String?> materialName,
      Value<int?> loadingLocationId,
      Value<String?> loadingPlace,
      Value<int?> unloadingLocationId,
      Value<String?> unloadingPlace,
      Value<double?> grossWeight,
      Value<DateTime?> grossWeightTime,
      Value<double?> tareWeight,
      Value<DateTime?> tareWeightTime,
      Value<double?> netWeight,
      Value<String?> remarks,
      Value<String> status,
      Value<String?> grossWeightImage,
      Value<String?> tareWeightImage,
      Value<int?> createdByUserId,
      Value<int?> updatedByUserId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$WeighbridgeTransactionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $WeighbridgeTransactionsTable,
          WeighbridgeTransaction
        > {
  $$WeighbridgeTransactionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias(
        $_aliasNameGenerator(
          db.weighbridgeTransactions.vehicleId,
          db.vehicles.id,
        ),
      );

  $$VehiclesTableProcessedTableManager? get vehicleId {
    final $_column = $_itemColumn<int>('vehicle_id');
    if ($_column == null) return null;
    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CustomersTable _customerIdTable(_$AppDatabase db) =>
      db.customers.createAlias(
        $_aliasNameGenerator(
          db.weighbridgeTransactions.customerId,
          db.customers.id,
        ),
      );

  $$CustomersTableProcessedTableManager? get customerId {
    final $_column = $_itemColumn<int>('customer_id');
    if ($_column == null) return null;
    final manager = $$CustomersTableTableManager(
      $_db,
      $_db.customers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SuppliersTable _supplierIdTable(_$AppDatabase db) =>
      db.suppliers.createAlias(
        $_aliasNameGenerator(
          db.weighbridgeTransactions.supplierId,
          db.suppliers.id,
        ),
      );

  $$SuppliersTableProcessedTableManager? get supplierId {
    final $_column = $_itemColumn<int>('supplier_id');
    if ($_column == null) return null;
    final manager = $$SuppliersTableTableManager(
      $_db,
      $_db.suppliers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TransportersTable _transporterIdTable(_$AppDatabase db) =>
      db.transporters.createAlias(
        $_aliasNameGenerator(
          db.weighbridgeTransactions.transporterId,
          db.transporters.id,
        ),
      );

  $$TransportersTableProcessedTableManager? get transporterId {
    final $_column = $_itemColumn<int>('transporter_id');
    if ($_column == null) return null;
    final manager = $$TransportersTableTableManager(
      $_db,
      $_db.transporters,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_transporterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MaterialsTable _materialIdTable(_$AppDatabase db) =>
      db.materials.createAlias(
        $_aliasNameGenerator(
          db.weighbridgeTransactions.materialId,
          db.materials.id,
        ),
      );

  $$MaterialsTableProcessedTableManager? get materialId {
    final $_column = $_itemColumn<int>('material_id');
    if ($_column == null) return null;
    final manager = $$MaterialsTableTableManager(
      $_db,
      $_db.materials,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_materialIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LocationsTable _loadingLocationIdTable(_$AppDatabase db) =>
      db.locations.createAlias(
        $_aliasNameGenerator(
          db.weighbridgeTransactions.loadingLocationId,
          db.locations.id,
        ),
      );

  $$LocationsTableProcessedTableManager? get loadingLocationId {
    final $_column = $_itemColumn<int>('loading_location_id');
    if ($_column == null) return null;
    final manager = $$LocationsTableTableManager(
      $_db,
      $_db.locations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loadingLocationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LocationsTable _unloadingLocationIdTable(_$AppDatabase db) =>
      db.locations.createAlias(
        $_aliasNameGenerator(
          db.weighbridgeTransactions.unloadingLocationId,
          db.locations.id,
        ),
      );

  $$LocationsTableProcessedTableManager? get unloadingLocationId {
    final $_column = $_itemColumn<int>('unloading_location_id');
    if ($_column == null) return null;
    final manager = $$LocationsTableTableManager(
      $_db,
      $_db.locations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_unloadingLocationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _createdByUserIdTable(_$AppDatabase db) =>
      db.users.createAlias(
        $_aliasNameGenerator(
          db.weighbridgeTransactions.createdByUserId,
          db.users.id,
        ),
      );

  $$UsersTableProcessedTableManager? get createdByUserId {
    final $_column = $_itemColumn<int>('created_by_user_id');
    if ($_column == null) return null;
    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_createdByUserIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _updatedByUserIdTable(_$AppDatabase db) =>
      db.users.createAlias(
        $_aliasNameGenerator(
          db.weighbridgeTransactions.updatedByUserId,
          db.users.id,
        ),
      );

  $$UsersTableProcessedTableManager? get updatedByUserId {
    final $_column = $_itemColumn<int>('updated_by_user_id');
    if ($_column == null) return null;
    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_updatedByUserIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WeighbridgeTransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $WeighbridgeTransactionsTable> {
  $$WeighbridgeTransactionsTableFilterComposer({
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

  ColumnFilters<String> get ticketNumber => $composableBuilder(
    column: $table.ticketNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get ticketDate => $composableBuilder(
    column: $table.ticketDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vehicleNumber => $composableBuilder(
    column: $table.vehicleNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weighbridgeNo => $composableBuilder(
    column: $table.weighbridgeNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partyName => $composableBuilder(
    column: $table.partyName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get owner => $composableBuilder(
    column: $table.owner,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get materialName => $composableBuilder(
    column: $table.materialName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loadingPlace => $composableBuilder(
    column: $table.loadingPlace,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unloadingPlace => $composableBuilder(
    column: $table.unloadingPlace,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get grossWeight => $composableBuilder(
    column: $table.grossWeight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get grossWeightTime => $composableBuilder(
    column: $table.grossWeightTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tareWeight => $composableBuilder(
    column: $table.tareWeight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tareWeightTime => $composableBuilder(
    column: $table.tareWeightTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get netWeight => $composableBuilder(
    column: $table.netWeight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grossWeightImage => $composableBuilder(
    column: $table.grossWeightImage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tareWeightImage => $composableBuilder(
    column: $table.tareWeightImage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomersTableFilterComposer get customerId {
    final $$CustomersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableFilterComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableFilterComposer get supplierId {
    final $$SuppliersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableFilterComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransportersTableFilterComposer get transporterId {
    final $$TransportersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transporterId,
      referencedTable: $db.transporters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransportersTableFilterComposer(
            $db: $db,
            $table: $db.transporters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaterialsTableFilterComposer get materialId {
    final $$MaterialsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materials,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableFilterComposer(
            $db: $db,
            $table: $db.materials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LocationsTableFilterComposer get loadingLocationId {
    final $$LocationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loadingLocationId,
      referencedTable: $db.locations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocationsTableFilterComposer(
            $db: $db,
            $table: $db.locations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LocationsTableFilterComposer get unloadingLocationId {
    final $$LocationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.unloadingLocationId,
      referencedTable: $db.locations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocationsTableFilterComposer(
            $db: $db,
            $table: $db.locations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get createdByUserId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdByUserId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get updatedByUserId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.updatedByUserId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WeighbridgeTransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $WeighbridgeTransactionsTable> {
  $$WeighbridgeTransactionsTableOrderingComposer({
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

  ColumnOrderings<String> get ticketNumber => $composableBuilder(
    column: $table.ticketNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get ticketDate => $composableBuilder(
    column: $table.ticketDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vehicleNumber => $composableBuilder(
    column: $table.vehicleNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weighbridgeNo => $composableBuilder(
    column: $table.weighbridgeNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partyName => $composableBuilder(
    column: $table.partyName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get owner => $composableBuilder(
    column: $table.owner,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get materialName => $composableBuilder(
    column: $table.materialName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loadingPlace => $composableBuilder(
    column: $table.loadingPlace,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unloadingPlace => $composableBuilder(
    column: $table.unloadingPlace,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get grossWeight => $composableBuilder(
    column: $table.grossWeight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get grossWeightTime => $composableBuilder(
    column: $table.grossWeightTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tareWeight => $composableBuilder(
    column: $table.tareWeight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tareWeightTime => $composableBuilder(
    column: $table.tareWeightTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get netWeight => $composableBuilder(
    column: $table.netWeight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grossWeightImage => $composableBuilder(
    column: $table.grossWeightImage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tareWeightImage => $composableBuilder(
    column: $table.tareWeightImage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomersTableOrderingComposer get customerId {
    final $$CustomersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableOrderingComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableOrderingComposer get supplierId {
    final $$SuppliersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableOrderingComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransportersTableOrderingComposer get transporterId {
    final $$TransportersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transporterId,
      referencedTable: $db.transporters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransportersTableOrderingComposer(
            $db: $db,
            $table: $db.transporters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaterialsTableOrderingComposer get materialId {
    final $$MaterialsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materials,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableOrderingComposer(
            $db: $db,
            $table: $db.materials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LocationsTableOrderingComposer get loadingLocationId {
    final $$LocationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loadingLocationId,
      referencedTable: $db.locations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocationsTableOrderingComposer(
            $db: $db,
            $table: $db.locations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LocationsTableOrderingComposer get unloadingLocationId {
    final $$LocationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.unloadingLocationId,
      referencedTable: $db.locations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocationsTableOrderingComposer(
            $db: $db,
            $table: $db.locations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get createdByUserId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdByUserId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get updatedByUserId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.updatedByUserId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WeighbridgeTransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WeighbridgeTransactionsTable> {
  $$WeighbridgeTransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ticketNumber => $composableBuilder(
    column: $table.ticketNumber,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get ticketDate => $composableBuilder(
    column: $table.ticketDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get vehicleNumber => $composableBuilder(
    column: $table.vehicleNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get driverName => $composableBuilder(
    column: $table.driverName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get weighbridgeNo => $composableBuilder(
    column: $table.weighbridgeNo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get partyName =>
      $composableBuilder(column: $table.partyName, builder: (column) => column);

  GeneratedColumn<String> get owner =>
      $composableBuilder(column: $table.owner, builder: (column) => column);

  GeneratedColumn<String> get materialName => $composableBuilder(
    column: $table.materialName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get loadingPlace => $composableBuilder(
    column: $table.loadingPlace,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unloadingPlace => $composableBuilder(
    column: $table.unloadingPlace,
    builder: (column) => column,
  );

  GeneratedColumn<double> get grossWeight => $composableBuilder(
    column: $table.grossWeight,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get grossWeightTime => $composableBuilder(
    column: $table.grossWeightTime,
    builder: (column) => column,
  );

  GeneratedColumn<double> get tareWeight => $composableBuilder(
    column: $table.tareWeight,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get tareWeightTime => $composableBuilder(
    column: $table.tareWeightTime,
    builder: (column) => column,
  );

  GeneratedColumn<double> get netWeight =>
      $composableBuilder(column: $table.netWeight, builder: (column) => column);

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get grossWeightImage => $composableBuilder(
    column: $table.grossWeightImage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tareWeightImage => $composableBuilder(
    column: $table.tareWeightImage,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomersTableAnnotationComposer get customerId {
    final $$CustomersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableAnnotationComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableAnnotationComposer get supplierId {
    final $$SuppliersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransportersTableAnnotationComposer get transporterId {
    final $$TransportersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.transporterId,
      referencedTable: $db.transporters,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransportersTableAnnotationComposer(
            $db: $db,
            $table: $db.transporters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaterialsTableAnnotationComposer get materialId {
    final $$MaterialsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materials,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialsTableAnnotationComposer(
            $db: $db,
            $table: $db.materials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LocationsTableAnnotationComposer get loadingLocationId {
    final $$LocationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loadingLocationId,
      referencedTable: $db.locations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocationsTableAnnotationComposer(
            $db: $db,
            $table: $db.locations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LocationsTableAnnotationComposer get unloadingLocationId {
    final $$LocationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.unloadingLocationId,
      referencedTable: $db.locations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocationsTableAnnotationComposer(
            $db: $db,
            $table: $db.locations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get createdByUserId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdByUserId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get updatedByUserId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.updatedByUserId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WeighbridgeTransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WeighbridgeTransactionsTable,
          WeighbridgeTransaction,
          $$WeighbridgeTransactionsTableFilterComposer,
          $$WeighbridgeTransactionsTableOrderingComposer,
          $$WeighbridgeTransactionsTableAnnotationComposer,
          $$WeighbridgeTransactionsTableCreateCompanionBuilder,
          $$WeighbridgeTransactionsTableUpdateCompanionBuilder,
          (WeighbridgeTransaction, $$WeighbridgeTransactionsTableReferences),
          WeighbridgeTransaction,
          PrefetchHooks Function({
            bool vehicleId,
            bool customerId,
            bool supplierId,
            bool transporterId,
            bool materialId,
            bool loadingLocationId,
            bool unloadingLocationId,
            bool createdByUserId,
            bool updatedByUserId,
          })
        > {
  $$WeighbridgeTransactionsTableTableManager(
    _$AppDatabase db,
    $WeighbridgeTransactionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeighbridgeTransactionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$WeighbridgeTransactionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$WeighbridgeTransactionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> ticketNumber = const Value.absent(),
                Value<DateTime> ticketDate = const Value.absent(),
                Value<int?> vehicleId = const Value.absent(),
                Value<String?> vehicleNumber = const Value.absent(),
                Value<String?> driverName = const Value.absent(),
                Value<String?> weighbridgeNo = const Value.absent(),
                Value<String?> companyName = const Value.absent(),
                Value<String?> partyName = const Value.absent(),
                Value<String?> owner = const Value.absent(),
                Value<int?> customerId = const Value.absent(),
                Value<int?> supplierId = const Value.absent(),
                Value<int?> transporterId = const Value.absent(),
                Value<int?> materialId = const Value.absent(),
                Value<String?> materialName = const Value.absent(),
                Value<int?> loadingLocationId = const Value.absent(),
                Value<String?> loadingPlace = const Value.absent(),
                Value<int?> unloadingLocationId = const Value.absent(),
                Value<String?> unloadingPlace = const Value.absent(),
                Value<double?> grossWeight = const Value.absent(),
                Value<DateTime?> grossWeightTime = const Value.absent(),
                Value<double?> tareWeight = const Value.absent(),
                Value<DateTime?> tareWeightTime = const Value.absent(),
                Value<double?> netWeight = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> grossWeightImage = const Value.absent(),
                Value<String?> tareWeightImage = const Value.absent(),
                Value<int?> createdByUserId = const Value.absent(),
                Value<int?> updatedByUserId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => WeighbridgeTransactionsCompanion(
                id: id,
                ticketNumber: ticketNumber,
                ticketDate: ticketDate,
                vehicleId: vehicleId,
                vehicleNumber: vehicleNumber,
                driverName: driverName,
                weighbridgeNo: weighbridgeNo,
                companyName: companyName,
                partyName: partyName,
                owner: owner,
                customerId: customerId,
                supplierId: supplierId,
                transporterId: transporterId,
                materialId: materialId,
                materialName: materialName,
                loadingLocationId: loadingLocationId,
                loadingPlace: loadingPlace,
                unloadingLocationId: unloadingLocationId,
                unloadingPlace: unloadingPlace,
                grossWeight: grossWeight,
                grossWeightTime: grossWeightTime,
                tareWeight: tareWeight,
                tareWeightTime: tareWeightTime,
                netWeight: netWeight,
                remarks: remarks,
                status: status,
                grossWeightImage: grossWeightImage,
                tareWeightImage: tareWeightImage,
                createdByUserId: createdByUserId,
                updatedByUserId: updatedByUserId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String ticketNumber,
                Value<DateTime> ticketDate = const Value.absent(),
                Value<int?> vehicleId = const Value.absent(),
                Value<String?> vehicleNumber = const Value.absent(),
                Value<String?> driverName = const Value.absent(),
                Value<String?> weighbridgeNo = const Value.absent(),
                Value<String?> companyName = const Value.absent(),
                Value<String?> partyName = const Value.absent(),
                Value<String?> owner = const Value.absent(),
                Value<int?> customerId = const Value.absent(),
                Value<int?> supplierId = const Value.absent(),
                Value<int?> transporterId = const Value.absent(),
                Value<int?> materialId = const Value.absent(),
                Value<String?> materialName = const Value.absent(),
                Value<int?> loadingLocationId = const Value.absent(),
                Value<String?> loadingPlace = const Value.absent(),
                Value<int?> unloadingLocationId = const Value.absent(),
                Value<String?> unloadingPlace = const Value.absent(),
                Value<double?> grossWeight = const Value.absent(),
                Value<DateTime?> grossWeightTime = const Value.absent(),
                Value<double?> tareWeight = const Value.absent(),
                Value<DateTime?> tareWeightTime = const Value.absent(),
                Value<double?> netWeight = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> grossWeightImage = const Value.absent(),
                Value<String?> tareWeightImage = const Value.absent(),
                Value<int?> createdByUserId = const Value.absent(),
                Value<int?> updatedByUserId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => WeighbridgeTransactionsCompanion.insert(
                id: id,
                ticketNumber: ticketNumber,
                ticketDate: ticketDate,
                vehicleId: vehicleId,
                vehicleNumber: vehicleNumber,
                driverName: driverName,
                weighbridgeNo: weighbridgeNo,
                companyName: companyName,
                partyName: partyName,
                owner: owner,
                customerId: customerId,
                supplierId: supplierId,
                transporterId: transporterId,
                materialId: materialId,
                materialName: materialName,
                loadingLocationId: loadingLocationId,
                loadingPlace: loadingPlace,
                unloadingLocationId: unloadingLocationId,
                unloadingPlace: unloadingPlace,
                grossWeight: grossWeight,
                grossWeightTime: grossWeightTime,
                tareWeight: tareWeight,
                tareWeightTime: tareWeightTime,
                netWeight: netWeight,
                remarks: remarks,
                status: status,
                grossWeightImage: grossWeightImage,
                tareWeightImage: tareWeightImage,
                createdByUserId: createdByUserId,
                updatedByUserId: updatedByUserId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$WeighbridgeTransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                vehicleId = false,
                customerId = false,
                supplierId = false,
                transporterId = false,
                materialId = false,
                loadingLocationId = false,
                unloadingLocationId = false,
                createdByUserId = false,
                updatedByUserId = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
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
                        if (vehicleId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.vehicleId,
                                    referencedTable:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._vehicleIdTable(db),
                                    referencedColumn:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._vehicleIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (customerId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.customerId,
                                    referencedTable:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._customerIdTable(db),
                                    referencedColumn:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._customerIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (supplierId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.supplierId,
                                    referencedTable:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._supplierIdTable(db),
                                    referencedColumn:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._supplierIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (transporterId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.transporterId,
                                    referencedTable:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._transporterIdTable(db),
                                    referencedColumn:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._transporterIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (materialId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.materialId,
                                    referencedTable:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._materialIdTable(db),
                                    referencedColumn:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._materialIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (loadingLocationId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.loadingLocationId,
                                    referencedTable:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._loadingLocationIdTable(db),
                                    referencedColumn:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._loadingLocationIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (unloadingLocationId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.unloadingLocationId,
                                    referencedTable:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._unloadingLocationIdTable(db),
                                    referencedColumn:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._unloadingLocationIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (createdByUserId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.createdByUserId,
                                    referencedTable:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._createdByUserIdTable(db),
                                    referencedColumn:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._createdByUserIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (updatedByUserId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.updatedByUserId,
                                    referencedTable:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._updatedByUserIdTable(db),
                                    referencedColumn:
                                        $$WeighbridgeTransactionsTableReferences
                                            ._updatedByUserIdTable(db)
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

typedef $$WeighbridgeTransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WeighbridgeTransactionsTable,
      WeighbridgeTransaction,
      $$WeighbridgeTransactionsTableFilterComposer,
      $$WeighbridgeTransactionsTableOrderingComposer,
      $$WeighbridgeTransactionsTableAnnotationComposer,
      $$WeighbridgeTransactionsTableCreateCompanionBuilder,
      $$WeighbridgeTransactionsTableUpdateCompanionBuilder,
      (WeighbridgeTransaction, $$WeighbridgeTransactionsTableReferences),
      WeighbridgeTransaction,
      PrefetchHooks Function({
        bool vehicleId,
        bool customerId,
        bool supplierId,
        bool transporterId,
        bool materialId,
        bool loadingLocationId,
        bool unloadingLocationId,
        bool createdByUserId,
        bool updatedByUserId,
      })
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$VehicleTypesTableTableManager get vehicleTypes =>
      $$VehicleTypesTableTableManager(_db, _db.vehicleTypes);
  $$DriversTableTableManager get drivers =>
      $$DriversTableTableManager(_db, _db.drivers);
  $$VehiclesTableTableManager get vehicles =>
      $$VehiclesTableTableManager(_db, _db.vehicles);
  $$MaterialsTableTableManager get materials =>
      $$MaterialsTableTableManager(_db, _db.materials);
  $$CustomersTableTableManager get customers =>
      $$CustomersTableTableManager(_db, _db.customers);
  $$SuppliersTableTableManager get suppliers =>
      $$SuppliersTableTableManager(_db, _db.suppliers);
  $$LocationsTableTableManager get locations =>
      $$LocationsTableTableManager(_db, _db.locations);
  $$TransportersTableTableManager get transporters =>
      $$TransportersTableTableManager(_db, _db.transporters);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db, _db.users);
  $$CompanySettingsTableTableManager get companySettings =>
      $$CompanySettingsTableTableManager(_db, _db.companySettings);
  $$TicketConfigurationsTableTableManager get ticketConfigurations =>
      $$TicketConfigurationsTableTableManager(_db, _db.ticketConfigurations);
  $$WeighbridgesTableTableManager get weighbridges =>
      $$WeighbridgesTableTableManager(_db, _db.weighbridges);
  $$WeighbridgeTransactionsTableTableManager get weighbridgeTransactions =>
      $$WeighbridgeTransactionsTableTableManager(
        _db,
        _db.weighbridgeTransactions,
      );
}
