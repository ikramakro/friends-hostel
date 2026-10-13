// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $StudentsTable extends Students with TableInfo<$StudentsTable, Student> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentsTable(this.attachedDatabase, [this._alias]);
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
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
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
  static const VerificationMeta _fatherNameMeta = const VerificationMeta(
    'fatherName',
  );
  @override
  late final GeneratedColumn<String> fatherName = GeneratedColumn<String>(
    'father_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cnicMeta = const VerificationMeta('cnic');
  @override
  late final GeneratedColumn<String> cnic = GeneratedColumn<String>(
    'cnic',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contactMeta = const VerificationMeta(
    'contact',
  );
  @override
  late final GeneratedColumn<String> contact = GeneratedColumn<String>(
    'contact',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _guardianContactMeta = const VerificationMeta(
    'guardianContact',
  );
  @override
  late final GeneratedColumn<String> guardianContact = GeneratedColumn<String>(
    'guardian_contact',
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
  static const VerificationMeta _presentAddressMeta = const VerificationMeta(
    'presentAddress',
  );
  @override
  late final GeneratedColumn<String> presentAddress = GeneratedColumn<String>(
    'present_address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _institutionMeta = const VerificationMeta(
    'institution',
  );
  @override
  late final GeneratedColumn<String> institution = GeneratedColumn<String>(
    'institution',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nationalityMeta = const VerificationMeta(
    'nationality',
  );
  @override
  late final GeneratedColumn<String> nationality = GeneratedColumn<String>(
    'nationality',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _educationTypeMeta = const VerificationMeta(
    'educationType',
  );
  @override
  late final GeneratedColumn<String> educationType = GeneratedColumn<String>(
    'education_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _semesterMeta = const VerificationMeta(
    'semester',
  );
  @override
  late final GeneratedColumn<String> semester = GeneratedColumn<String>(
    'semester',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roomNoMeta = const VerificationMeta('roomNo');
  @override
  late final GeneratedColumn<String> roomNo = GeneratedColumn<String>(
    'room_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bedNoMeta = const VerificationMeta('bedNo');
  @override
  late final GeneratedColumn<String> bedNo = GeneratedColumn<String>(
    'bed_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _joiningDateMeta = const VerificationMeta(
    'joiningDate',
  );
  @override
  late final GeneratedColumn<DateTime> joiningDate = GeneratedColumn<DateTime>(
    'joining_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _leavingDateMeta = const VerificationMeta(
    'leavingDate',
  );
  @override
  late final GeneratedColumn<DateTime> leavingDate = GeneratedColumn<DateTime>(
    'leaving_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<StudentStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('active'),
      ).withConverter<StudentStatus>($StudentsTable.$converterstatus);
  static const VerificationMeta _monthlyRentMeta = const VerificationMeta(
    'monthlyRent',
  );
  @override
  late final GeneratedColumn<double> monthlyRent = GeneratedColumn<double>(
    'monthly_rent',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _foodFeeMeta = const VerificationMeta(
    'foodFee',
  );
  @override
  late final GeneratedColumn<double> foodFee = GeneratedColumn<double>(
    'food_fee',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _securityDepositMeta = const VerificationMeta(
    'securityDeposit',
  );
  @override
  late final GeneratedColumn<double> securityDeposit = GeneratedColumn<double>(
    'security_deposit',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DepositStatus, String>
  securityDepositStatus =
      GeneratedColumn<String>(
        'security_deposit_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('pending'),
      ).withConverter<DepositStatus>(
        $StudentsTable.$convertersecurityDepositStatus,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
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
    studentId,
    name,
    fatherName,
    cnic,
    contact,
    guardianContact,
    address,
    presentAddress,
    institution,
    nationality,
    educationType,
    semester,
    roomNo,
    bedNo,
    joiningDate,
    leavingDate,
    status,
    monthlyRent,
    foodFee,
    securityDeposit,
    securityDepositStatus,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'students';
  @override
  VerificationContext validateIntegrity(
    Insertable<Student> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('father_name')) {
      context.handle(
        _fatherNameMeta,
        fatherName.isAcceptableOrUnknown(data['father_name']!, _fatherNameMeta),
      );
    }
    if (data.containsKey('cnic')) {
      context.handle(
        _cnicMeta,
        cnic.isAcceptableOrUnknown(data['cnic']!, _cnicMeta),
      );
    }
    if (data.containsKey('contact')) {
      context.handle(
        _contactMeta,
        contact.isAcceptableOrUnknown(data['contact']!, _contactMeta),
      );
    }
    if (data.containsKey('guardian_contact')) {
      context.handle(
        _guardianContactMeta,
        guardianContact.isAcceptableOrUnknown(
          data['guardian_contact']!,
          _guardianContactMeta,
        ),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('present_address')) {
      context.handle(
        _presentAddressMeta,
        presentAddress.isAcceptableOrUnknown(
          data['present_address']!,
          _presentAddressMeta,
        ),
      );
    }
    if (data.containsKey('institution')) {
      context.handle(
        _institutionMeta,
        institution.isAcceptableOrUnknown(
          data['institution']!,
          _institutionMeta,
        ),
      );
    }
    if (data.containsKey('nationality')) {
      context.handle(
        _nationalityMeta,
        nationality.isAcceptableOrUnknown(
          data['nationality']!,
          _nationalityMeta,
        ),
      );
    }
    if (data.containsKey('education_type')) {
      context.handle(
        _educationTypeMeta,
        educationType.isAcceptableOrUnknown(
          data['education_type']!,
          _educationTypeMeta,
        ),
      );
    }
    if (data.containsKey('semester')) {
      context.handle(
        _semesterMeta,
        semester.isAcceptableOrUnknown(data['semester']!, _semesterMeta),
      );
    }
    if (data.containsKey('room_no')) {
      context.handle(
        _roomNoMeta,
        roomNo.isAcceptableOrUnknown(data['room_no']!, _roomNoMeta),
      );
    }
    if (data.containsKey('bed_no')) {
      context.handle(
        _bedNoMeta,
        bedNo.isAcceptableOrUnknown(data['bed_no']!, _bedNoMeta),
      );
    }
    if (data.containsKey('joining_date')) {
      context.handle(
        _joiningDateMeta,
        joiningDate.isAcceptableOrUnknown(
          data['joining_date']!,
          _joiningDateMeta,
        ),
      );
    }
    if (data.containsKey('leaving_date')) {
      context.handle(
        _leavingDateMeta,
        leavingDate.isAcceptableOrUnknown(
          data['leaving_date']!,
          _leavingDateMeta,
        ),
      );
    }
    if (data.containsKey('monthly_rent')) {
      context.handle(
        _monthlyRentMeta,
        monthlyRent.isAcceptableOrUnknown(
          data['monthly_rent']!,
          _monthlyRentMeta,
        ),
      );
    }
    if (data.containsKey('food_fee')) {
      context.handle(
        _foodFeeMeta,
        foodFee.isAcceptableOrUnknown(data['food_fee']!, _foodFeeMeta),
      );
    }
    if (data.containsKey('security_deposit')) {
      context.handle(
        _securityDepositMeta,
        securityDeposit.isAcceptableOrUnknown(
          data['security_deposit']!,
          _securityDepositMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
  Student map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Student(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      fatherName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}father_name'],
      ),
      cnic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cnic'],
      ),
      contact: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact'],
      ),
      guardianContact: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}guardian_contact'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      presentAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}present_address'],
      ),
      institution: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}institution'],
      ),
      nationality: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nationality'],
      ),
      educationType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}education_type'],
      ),
      semester: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}semester'],
      ),
      roomNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_no'],
      ),
      bedNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bed_no'],
      ),
      joiningDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}joining_date'],
      ),
      leavingDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}leaving_date'],
      ),
      status: $StudentsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      monthlyRent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monthly_rent'],
      )!,
      foodFee: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}food_fee'],
      )!,
      securityDeposit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}security_deposit'],
      )!,
      securityDepositStatus: $StudentsTable.$convertersecurityDepositStatus
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}security_deposit_status'],
            )!,
          ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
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
  $StudentsTable createAlias(String alias) {
    return $StudentsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<StudentStatus, String, String> $converterstatus =
      const EnumNameConverter<StudentStatus>(StudentStatus.values);
  static JsonTypeConverter2<DepositStatus, String, String>
  $convertersecurityDepositStatus = const EnumNameConverter<DepositStatus>(
    DepositStatus.values,
  );
}

class Student extends DataClass implements Insertable<Student> {
  final int id;
  final String studentId;
  final String name;
  final String? fatherName;
  final String? cnic;
  final String? contact;
  final String? guardianContact;
  final String? address;
  final String? presentAddress;
  final String? institution;
  final String? nationality;
  final String? educationType;
  final String? semester;
  final String? roomNo;
  final String? bedNo;
  final DateTime? joiningDate;
  final DateTime? leavingDate;
  final StudentStatus status;
  final double monthlyRent;
  final double foodFee;
  final double securityDeposit;
  final DepositStatus securityDepositStatus;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Student({
    required this.id,
    required this.studentId,
    required this.name,
    this.fatherName,
    this.cnic,
    this.contact,
    this.guardianContact,
    this.address,
    this.presentAddress,
    this.institution,
    this.nationality,
    this.educationType,
    this.semester,
    this.roomNo,
    this.bedNo,
    this.joiningDate,
    this.leavingDate,
    required this.status,
    required this.monthlyRent,
    required this.foodFee,
    required this.securityDeposit,
    required this.securityDepositStatus,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['student_id'] = Variable<String>(studentId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || fatherName != null) {
      map['father_name'] = Variable<String>(fatherName);
    }
    if (!nullToAbsent || cnic != null) {
      map['cnic'] = Variable<String>(cnic);
    }
    if (!nullToAbsent || contact != null) {
      map['contact'] = Variable<String>(contact);
    }
    if (!nullToAbsent || guardianContact != null) {
      map['guardian_contact'] = Variable<String>(guardianContact);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || presentAddress != null) {
      map['present_address'] = Variable<String>(presentAddress);
    }
    if (!nullToAbsent || institution != null) {
      map['institution'] = Variable<String>(institution);
    }
    if (!nullToAbsent || nationality != null) {
      map['nationality'] = Variable<String>(nationality);
    }
    if (!nullToAbsent || educationType != null) {
      map['education_type'] = Variable<String>(educationType);
    }
    if (!nullToAbsent || semester != null) {
      map['semester'] = Variable<String>(semester);
    }
    if (!nullToAbsent || roomNo != null) {
      map['room_no'] = Variable<String>(roomNo);
    }
    if (!nullToAbsent || bedNo != null) {
      map['bed_no'] = Variable<String>(bedNo);
    }
    if (!nullToAbsent || joiningDate != null) {
      map['joining_date'] = Variable<DateTime>(joiningDate);
    }
    if (!nullToAbsent || leavingDate != null) {
      map['leaving_date'] = Variable<DateTime>(leavingDate);
    }
    {
      map['status'] = Variable<String>(
        $StudentsTable.$converterstatus.toSql(status),
      );
    }
    map['monthly_rent'] = Variable<double>(monthlyRent);
    map['food_fee'] = Variable<double>(foodFee);
    map['security_deposit'] = Variable<double>(securityDeposit);
    {
      map['security_deposit_status'] = Variable<String>(
        $StudentsTable.$convertersecurityDepositStatus.toSql(
          securityDepositStatus,
        ),
      );
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  StudentsCompanion toCompanion(bool nullToAbsent) {
    return StudentsCompanion(
      id: Value(id),
      studentId: Value(studentId),
      name: Value(name),
      fatherName: fatherName == null && nullToAbsent
          ? const Value.absent()
          : Value(fatherName),
      cnic: cnic == null && nullToAbsent ? const Value.absent() : Value(cnic),
      contact: contact == null && nullToAbsent
          ? const Value.absent()
          : Value(contact),
      guardianContact: guardianContact == null && nullToAbsent
          ? const Value.absent()
          : Value(guardianContact),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      presentAddress: presentAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(presentAddress),
      institution: institution == null && nullToAbsent
          ? const Value.absent()
          : Value(institution),
      nationality: nationality == null && nullToAbsent
          ? const Value.absent()
          : Value(nationality),
      educationType: educationType == null && nullToAbsent
          ? const Value.absent()
          : Value(educationType),
      semester: semester == null && nullToAbsent
          ? const Value.absent()
          : Value(semester),
      roomNo: roomNo == null && nullToAbsent
          ? const Value.absent()
          : Value(roomNo),
      bedNo: bedNo == null && nullToAbsent
          ? const Value.absent()
          : Value(bedNo),
      joiningDate: joiningDate == null && nullToAbsent
          ? const Value.absent()
          : Value(joiningDate),
      leavingDate: leavingDate == null && nullToAbsent
          ? const Value.absent()
          : Value(leavingDate),
      status: Value(status),
      monthlyRent: Value(monthlyRent),
      foodFee: Value(foodFee),
      securityDeposit: Value(securityDeposit),
      securityDepositStatus: Value(securityDepositStatus),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Student.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Student(
      id: serializer.fromJson<int>(json['id']),
      studentId: serializer.fromJson<String>(json['studentId']),
      name: serializer.fromJson<String>(json['name']),
      fatherName: serializer.fromJson<String?>(json['fatherName']),
      cnic: serializer.fromJson<String?>(json['cnic']),
      contact: serializer.fromJson<String?>(json['contact']),
      guardianContact: serializer.fromJson<String?>(json['guardianContact']),
      address: serializer.fromJson<String?>(json['address']),
      presentAddress: serializer.fromJson<String?>(json['presentAddress']),
      institution: serializer.fromJson<String?>(json['institution']),
      nationality: serializer.fromJson<String?>(json['nationality']),
      educationType: serializer.fromJson<String?>(json['educationType']),
      semester: serializer.fromJson<String?>(json['semester']),
      roomNo: serializer.fromJson<String?>(json['roomNo']),
      bedNo: serializer.fromJson<String?>(json['bedNo']),
      joiningDate: serializer.fromJson<DateTime?>(json['joiningDate']),
      leavingDate: serializer.fromJson<DateTime?>(json['leavingDate']),
      status: $StudentsTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      monthlyRent: serializer.fromJson<double>(json['monthlyRent']),
      foodFee: serializer.fromJson<double>(json['foodFee']),
      securityDeposit: serializer.fromJson<double>(json['securityDeposit']),
      securityDepositStatus: $StudentsTable.$convertersecurityDepositStatus
          .fromJson(serializer.fromJson<String>(json['securityDepositStatus'])),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'studentId': serializer.toJson<String>(studentId),
      'name': serializer.toJson<String>(name),
      'fatherName': serializer.toJson<String?>(fatherName),
      'cnic': serializer.toJson<String?>(cnic),
      'contact': serializer.toJson<String?>(contact),
      'guardianContact': serializer.toJson<String?>(guardianContact),
      'address': serializer.toJson<String?>(address),
      'presentAddress': serializer.toJson<String?>(presentAddress),
      'institution': serializer.toJson<String?>(institution),
      'nationality': serializer.toJson<String?>(nationality),
      'educationType': serializer.toJson<String?>(educationType),
      'semester': serializer.toJson<String?>(semester),
      'roomNo': serializer.toJson<String?>(roomNo),
      'bedNo': serializer.toJson<String?>(bedNo),
      'joiningDate': serializer.toJson<DateTime?>(joiningDate),
      'leavingDate': serializer.toJson<DateTime?>(leavingDate),
      'status': serializer.toJson<String>(
        $StudentsTable.$converterstatus.toJson(status),
      ),
      'monthlyRent': serializer.toJson<double>(monthlyRent),
      'foodFee': serializer.toJson<double>(foodFee),
      'securityDeposit': serializer.toJson<double>(securityDeposit),
      'securityDepositStatus': serializer.toJson<String>(
        $StudentsTable.$convertersecurityDepositStatus.toJson(
          securityDepositStatus,
        ),
      ),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Student copyWith({
    int? id,
    String? studentId,
    String? name,
    Value<String?> fatherName = const Value.absent(),
    Value<String?> cnic = const Value.absent(),
    Value<String?> contact = const Value.absent(),
    Value<String?> guardianContact = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> presentAddress = const Value.absent(),
    Value<String?> institution = const Value.absent(),
    Value<String?> nationality = const Value.absent(),
    Value<String?> educationType = const Value.absent(),
    Value<String?> semester = const Value.absent(),
    Value<String?> roomNo = const Value.absent(),
    Value<String?> bedNo = const Value.absent(),
    Value<DateTime?> joiningDate = const Value.absent(),
    Value<DateTime?> leavingDate = const Value.absent(),
    StudentStatus? status,
    double? monthlyRent,
    double? foodFee,
    double? securityDeposit,
    DepositStatus? securityDepositStatus,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Student(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    name: name ?? this.name,
    fatherName: fatherName.present ? fatherName.value : this.fatherName,
    cnic: cnic.present ? cnic.value : this.cnic,
    contact: contact.present ? contact.value : this.contact,
    guardianContact: guardianContact.present
        ? guardianContact.value
        : this.guardianContact,
    address: address.present ? address.value : this.address,
    presentAddress: presentAddress.present
        ? presentAddress.value
        : this.presentAddress,
    institution: institution.present ? institution.value : this.institution,
    nationality: nationality.present ? nationality.value : this.nationality,
    educationType: educationType.present
        ? educationType.value
        : this.educationType,
    semester: semester.present ? semester.value : this.semester,
    roomNo: roomNo.present ? roomNo.value : this.roomNo,
    bedNo: bedNo.present ? bedNo.value : this.bedNo,
    joiningDate: joiningDate.present ? joiningDate.value : this.joiningDate,
    leavingDate: leavingDate.present ? leavingDate.value : this.leavingDate,
    status: status ?? this.status,
    monthlyRent: monthlyRent ?? this.monthlyRent,
    foodFee: foodFee ?? this.foodFee,
    securityDeposit: securityDeposit ?? this.securityDeposit,
    securityDepositStatus: securityDepositStatus ?? this.securityDepositStatus,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Student copyWithCompanion(StudentsCompanion data) {
    return Student(
      id: data.id.present ? data.id.value : this.id,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      name: data.name.present ? data.name.value : this.name,
      fatherName: data.fatherName.present
          ? data.fatherName.value
          : this.fatherName,
      cnic: data.cnic.present ? data.cnic.value : this.cnic,
      contact: data.contact.present ? data.contact.value : this.contact,
      guardianContact: data.guardianContact.present
          ? data.guardianContact.value
          : this.guardianContact,
      address: data.address.present ? data.address.value : this.address,
      presentAddress: data.presentAddress.present
          ? data.presentAddress.value
          : this.presentAddress,
      institution: data.institution.present
          ? data.institution.value
          : this.institution,
      nationality: data.nationality.present
          ? data.nationality.value
          : this.nationality,
      educationType: data.educationType.present
          ? data.educationType.value
          : this.educationType,
      semester: data.semester.present ? data.semester.value : this.semester,
      roomNo: data.roomNo.present ? data.roomNo.value : this.roomNo,
      bedNo: data.bedNo.present ? data.bedNo.value : this.bedNo,
      joiningDate: data.joiningDate.present
          ? data.joiningDate.value
          : this.joiningDate,
      leavingDate: data.leavingDate.present
          ? data.leavingDate.value
          : this.leavingDate,
      status: data.status.present ? data.status.value : this.status,
      monthlyRent: data.monthlyRent.present
          ? data.monthlyRent.value
          : this.monthlyRent,
      foodFee: data.foodFee.present ? data.foodFee.value : this.foodFee,
      securityDeposit: data.securityDeposit.present
          ? data.securityDeposit.value
          : this.securityDeposit,
      securityDepositStatus: data.securityDepositStatus.present
          ? data.securityDepositStatus.value
          : this.securityDepositStatus,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Student(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('name: $name, ')
          ..write('fatherName: $fatherName, ')
          ..write('cnic: $cnic, ')
          ..write('contact: $contact, ')
          ..write('guardianContact: $guardianContact, ')
          ..write('address: $address, ')
          ..write('presentAddress: $presentAddress, ')
          ..write('institution: $institution, ')
          ..write('nationality: $nationality, ')
          ..write('educationType: $educationType, ')
          ..write('semester: $semester, ')
          ..write('roomNo: $roomNo, ')
          ..write('bedNo: $bedNo, ')
          ..write('joiningDate: $joiningDate, ')
          ..write('leavingDate: $leavingDate, ')
          ..write('status: $status, ')
          ..write('monthlyRent: $monthlyRent, ')
          ..write('foodFee: $foodFee, ')
          ..write('securityDeposit: $securityDeposit, ')
          ..write('securityDepositStatus: $securityDepositStatus, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    studentId,
    name,
    fatherName,
    cnic,
    contact,
    guardianContact,
    address,
    presentAddress,
    institution,
    nationality,
    educationType,
    semester,
    roomNo,
    bedNo,
    joiningDate,
    leavingDate,
    status,
    monthlyRent,
    foodFee,
    securityDeposit,
    securityDepositStatus,
    notes,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Student &&
          other.id == this.id &&
          other.studentId == this.studentId &&
          other.name == this.name &&
          other.fatherName == this.fatherName &&
          other.cnic == this.cnic &&
          other.contact == this.contact &&
          other.guardianContact == this.guardianContact &&
          other.address == this.address &&
          other.presentAddress == this.presentAddress &&
          other.institution == this.institution &&
          other.nationality == this.nationality &&
          other.educationType == this.educationType &&
          other.semester == this.semester &&
          other.roomNo == this.roomNo &&
          other.bedNo == this.bedNo &&
          other.joiningDate == this.joiningDate &&
          other.leavingDate == this.leavingDate &&
          other.status == this.status &&
          other.monthlyRent == this.monthlyRent &&
          other.foodFee == this.foodFee &&
          other.securityDeposit == this.securityDeposit &&
          other.securityDepositStatus == this.securityDepositStatus &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class StudentsCompanion extends UpdateCompanion<Student> {
  final Value<int> id;
  final Value<String> studentId;
  final Value<String> name;
  final Value<String?> fatherName;
  final Value<String?> cnic;
  final Value<String?> contact;
  final Value<String?> guardianContact;
  final Value<String?> address;
  final Value<String?> presentAddress;
  final Value<String?> institution;
  final Value<String?> nationality;
  final Value<String?> educationType;
  final Value<String?> semester;
  final Value<String?> roomNo;
  final Value<String?> bedNo;
  final Value<DateTime?> joiningDate;
  final Value<DateTime?> leavingDate;
  final Value<StudentStatus> status;
  final Value<double> monthlyRent;
  final Value<double> foodFee;
  final Value<double> securityDeposit;
  final Value<DepositStatus> securityDepositStatus;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const StudentsCompanion({
    this.id = const Value.absent(),
    this.studentId = const Value.absent(),
    this.name = const Value.absent(),
    this.fatherName = const Value.absent(),
    this.cnic = const Value.absent(),
    this.contact = const Value.absent(),
    this.guardianContact = const Value.absent(),
    this.address = const Value.absent(),
    this.presentAddress = const Value.absent(),
    this.institution = const Value.absent(),
    this.nationality = const Value.absent(),
    this.educationType = const Value.absent(),
    this.semester = const Value.absent(),
    this.roomNo = const Value.absent(),
    this.bedNo = const Value.absent(),
    this.joiningDate = const Value.absent(),
    this.leavingDate = const Value.absent(),
    this.status = const Value.absent(),
    this.monthlyRent = const Value.absent(),
    this.foodFee = const Value.absent(),
    this.securityDeposit = const Value.absent(),
    this.securityDepositStatus = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  StudentsCompanion.insert({
    this.id = const Value.absent(),
    required String studentId,
    required String name,
    this.fatherName = const Value.absent(),
    this.cnic = const Value.absent(),
    this.contact = const Value.absent(),
    this.guardianContact = const Value.absent(),
    this.address = const Value.absent(),
    this.presentAddress = const Value.absent(),
    this.institution = const Value.absent(),
    this.nationality = const Value.absent(),
    this.educationType = const Value.absent(),
    this.semester = const Value.absent(),
    this.roomNo = const Value.absent(),
    this.bedNo = const Value.absent(),
    this.joiningDate = const Value.absent(),
    this.leavingDate = const Value.absent(),
    this.status = const Value.absent(),
    this.monthlyRent = const Value.absent(),
    this.foodFee = const Value.absent(),
    this.securityDeposit = const Value.absent(),
    this.securityDepositStatus = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : studentId = Value(studentId),
       name = Value(name);
  static Insertable<Student> custom({
    Expression<int>? id,
    Expression<String>? studentId,
    Expression<String>? name,
    Expression<String>? fatherName,
    Expression<String>? cnic,
    Expression<String>? contact,
    Expression<String>? guardianContact,
    Expression<String>? address,
    Expression<String>? presentAddress,
    Expression<String>? institution,
    Expression<String>? nationality,
    Expression<String>? educationType,
    Expression<String>? semester,
    Expression<String>? roomNo,
    Expression<String>? bedNo,
    Expression<DateTime>? joiningDate,
    Expression<DateTime>? leavingDate,
    Expression<String>? status,
    Expression<double>? monthlyRent,
    Expression<double>? foodFee,
    Expression<double>? securityDeposit,
    Expression<String>? securityDepositStatus,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentId != null) 'student_id': studentId,
      if (name != null) 'name': name,
      if (fatherName != null) 'father_name': fatherName,
      if (cnic != null) 'cnic': cnic,
      if (contact != null) 'contact': contact,
      if (guardianContact != null) 'guardian_contact': guardianContact,
      if (address != null) 'address': address,
      if (presentAddress != null) 'present_address': presentAddress,
      if (institution != null) 'institution': institution,
      if (nationality != null) 'nationality': nationality,
      if (educationType != null) 'education_type': educationType,
      if (semester != null) 'semester': semester,
      if (roomNo != null) 'room_no': roomNo,
      if (bedNo != null) 'bed_no': bedNo,
      if (joiningDate != null) 'joining_date': joiningDate,
      if (leavingDate != null) 'leaving_date': leavingDate,
      if (status != null) 'status': status,
      if (monthlyRent != null) 'monthly_rent': monthlyRent,
      if (foodFee != null) 'food_fee': foodFee,
      if (securityDeposit != null) 'security_deposit': securityDeposit,
      if (securityDepositStatus != null)
        'security_deposit_status': securityDepositStatus,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  StudentsCompanion copyWith({
    Value<int>? id,
    Value<String>? studentId,
    Value<String>? name,
    Value<String?>? fatherName,
    Value<String?>? cnic,
    Value<String?>? contact,
    Value<String?>? guardianContact,
    Value<String?>? address,
    Value<String?>? presentAddress,
    Value<String?>? institution,
    Value<String?>? nationality,
    Value<String?>? educationType,
    Value<String?>? semester,
    Value<String?>? roomNo,
    Value<String?>? bedNo,
    Value<DateTime?>? joiningDate,
    Value<DateTime?>? leavingDate,
    Value<StudentStatus>? status,
    Value<double>? monthlyRent,
    Value<double>? foodFee,
    Value<double>? securityDeposit,
    Value<DepositStatus>? securityDepositStatus,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return StudentsCompanion(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      name: name ?? this.name,
      fatherName: fatherName ?? this.fatherName,
      cnic: cnic ?? this.cnic,
      contact: contact ?? this.contact,
      guardianContact: guardianContact ?? this.guardianContact,
      address: address ?? this.address,
      presentAddress: presentAddress ?? this.presentAddress,
      institution: institution ?? this.institution,
      nationality: nationality ?? this.nationality,
      educationType: educationType ?? this.educationType,
      semester: semester ?? this.semester,
      roomNo: roomNo ?? this.roomNo,
      bedNo: bedNo ?? this.bedNo,
      joiningDate: joiningDate ?? this.joiningDate,
      leavingDate: leavingDate ?? this.leavingDate,
      status: status ?? this.status,
      monthlyRent: monthlyRent ?? this.monthlyRent,
      foodFee: foodFee ?? this.foodFee,
      securityDeposit: securityDeposit ?? this.securityDeposit,
      securityDepositStatus:
          securityDepositStatus ?? this.securityDepositStatus,
      notes: notes ?? this.notes,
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
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (fatherName.present) {
      map['father_name'] = Variable<String>(fatherName.value);
    }
    if (cnic.present) {
      map['cnic'] = Variable<String>(cnic.value);
    }
    if (contact.present) {
      map['contact'] = Variable<String>(contact.value);
    }
    if (guardianContact.present) {
      map['guardian_contact'] = Variable<String>(guardianContact.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (presentAddress.present) {
      map['present_address'] = Variable<String>(presentAddress.value);
    }
    if (institution.present) {
      map['institution'] = Variable<String>(institution.value);
    }
    if (nationality.present) {
      map['nationality'] = Variable<String>(nationality.value);
    }
    if (educationType.present) {
      map['education_type'] = Variable<String>(educationType.value);
    }
    if (semester.present) {
      map['semester'] = Variable<String>(semester.value);
    }
    if (roomNo.present) {
      map['room_no'] = Variable<String>(roomNo.value);
    }
    if (bedNo.present) {
      map['bed_no'] = Variable<String>(bedNo.value);
    }
    if (joiningDate.present) {
      map['joining_date'] = Variable<DateTime>(joiningDate.value);
    }
    if (leavingDate.present) {
      map['leaving_date'] = Variable<DateTime>(leavingDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $StudentsTable.$converterstatus.toSql(status.value),
      );
    }
    if (monthlyRent.present) {
      map['monthly_rent'] = Variable<double>(monthlyRent.value);
    }
    if (foodFee.present) {
      map['food_fee'] = Variable<double>(foodFee.value);
    }
    if (securityDeposit.present) {
      map['security_deposit'] = Variable<double>(securityDeposit.value);
    }
    if (securityDepositStatus.present) {
      map['security_deposit_status'] = Variable<String>(
        $StudentsTable.$convertersecurityDepositStatus.toSql(
          securityDepositStatus.value,
        ),
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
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
    return (StringBuffer('StudentsCompanion(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('name: $name, ')
          ..write('fatherName: $fatherName, ')
          ..write('cnic: $cnic, ')
          ..write('contact: $contact, ')
          ..write('guardianContact: $guardianContact, ')
          ..write('address: $address, ')
          ..write('presentAddress: $presentAddress, ')
          ..write('institution: $institution, ')
          ..write('nationality: $nationality, ')
          ..write('educationType: $educationType, ')
          ..write('semester: $semester, ')
          ..write('roomNo: $roomNo, ')
          ..write('bedNo: $bedNo, ')
          ..write('joiningDate: $joiningDate, ')
          ..write('leavingDate: $leavingDate, ')
          ..write('status: $status, ')
          ..write('monthlyRent: $monthlyRent, ')
          ..write('foodFee: $foodFee, ')
          ..write('securityDeposit: $securityDeposit, ')
          ..write('securityDepositStatus: $securityDepositStatus, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $RoomsTable extends Rooms with TableInfo<$RoomsTable, Room> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoomsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _roomNoMeta = const VerificationMeta('roomNo');
  @override
  late final GeneratedColumn<String> roomNo = GeneratedColumn<String>(
    'room_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _floorSectionMeta = const VerificationMeta(
    'floorSection',
  );
  @override
  late final GeneratedColumn<String> floorSection = GeneratedColumn<String>(
    'floor_section',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalBedsMeta = const VerificationMeta(
    'totalBeds',
  );
  @override
  late final GeneratedColumn<int> totalBeds = GeneratedColumn<int>(
    'total_beds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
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
    roomNo,
    floorSection,
    totalBeds,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rooms';
  @override
  VerificationContext validateIntegrity(
    Insertable<Room> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('room_no')) {
      context.handle(
        _roomNoMeta,
        roomNo.isAcceptableOrUnknown(data['room_no']!, _roomNoMeta),
      );
    } else if (isInserting) {
      context.missing(_roomNoMeta);
    }
    if (data.containsKey('floor_section')) {
      context.handle(
        _floorSectionMeta,
        floorSection.isAcceptableOrUnknown(
          data['floor_section']!,
          _floorSectionMeta,
        ),
      );
    }
    if (data.containsKey('total_beds')) {
      context.handle(
        _totalBedsMeta,
        totalBeds.isAcceptableOrUnknown(data['total_beds']!, _totalBedsMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
  Room map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Room(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      roomNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_no'],
      )!,
      floorSection: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}floor_section'],
      ),
      totalBeds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_beds'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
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
  $RoomsTable createAlias(String alias) {
    return $RoomsTable(attachedDatabase, alias);
  }
}

class Room extends DataClass implements Insertable<Room> {
  final int id;
  final String roomNo;
  final String? floorSection;
  final int totalBeds;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Room({
    required this.id,
    required this.roomNo,
    this.floorSection,
    required this.totalBeds,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['room_no'] = Variable<String>(roomNo);
    if (!nullToAbsent || floorSection != null) {
      map['floor_section'] = Variable<String>(floorSection);
    }
    map['total_beds'] = Variable<int>(totalBeds);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  RoomsCompanion toCompanion(bool nullToAbsent) {
    return RoomsCompanion(
      id: Value(id),
      roomNo: Value(roomNo),
      floorSection: floorSection == null && nullToAbsent
          ? const Value.absent()
          : Value(floorSection),
      totalBeds: Value(totalBeds),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Room.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Room(
      id: serializer.fromJson<int>(json['id']),
      roomNo: serializer.fromJson<String>(json['roomNo']),
      floorSection: serializer.fromJson<String?>(json['floorSection']),
      totalBeds: serializer.fromJson<int>(json['totalBeds']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'roomNo': serializer.toJson<String>(roomNo),
      'floorSection': serializer.toJson<String?>(floorSection),
      'totalBeds': serializer.toJson<int>(totalBeds),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Room copyWith({
    int? id,
    String? roomNo,
    Value<String?> floorSection = const Value.absent(),
    int? totalBeds,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Room(
    id: id ?? this.id,
    roomNo: roomNo ?? this.roomNo,
    floorSection: floorSection.present ? floorSection.value : this.floorSection,
    totalBeds: totalBeds ?? this.totalBeds,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Room copyWithCompanion(RoomsCompanion data) {
    return Room(
      id: data.id.present ? data.id.value : this.id,
      roomNo: data.roomNo.present ? data.roomNo.value : this.roomNo,
      floorSection: data.floorSection.present
          ? data.floorSection.value
          : this.floorSection,
      totalBeds: data.totalBeds.present ? data.totalBeds.value : this.totalBeds,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Room(')
          ..write('id: $id, ')
          ..write('roomNo: $roomNo, ')
          ..write('floorSection: $floorSection, ')
          ..write('totalBeds: $totalBeds, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    roomNo,
    floorSection,
    totalBeds,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Room &&
          other.id == this.id &&
          other.roomNo == this.roomNo &&
          other.floorSection == this.floorSection &&
          other.totalBeds == this.totalBeds &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class RoomsCompanion extends UpdateCompanion<Room> {
  final Value<int> id;
  final Value<String> roomNo;
  final Value<String?> floorSection;
  final Value<int> totalBeds;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const RoomsCompanion({
    this.id = const Value.absent(),
    this.roomNo = const Value.absent(),
    this.floorSection = const Value.absent(),
    this.totalBeds = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  RoomsCompanion.insert({
    this.id = const Value.absent(),
    required String roomNo,
    this.floorSection = const Value.absent(),
    this.totalBeds = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : roomNo = Value(roomNo);
  static Insertable<Room> custom({
    Expression<int>? id,
    Expression<String>? roomNo,
    Expression<String>? floorSection,
    Expression<int>? totalBeds,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (roomNo != null) 'room_no': roomNo,
      if (floorSection != null) 'floor_section': floorSection,
      if (totalBeds != null) 'total_beds': totalBeds,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  RoomsCompanion copyWith({
    Value<int>? id,
    Value<String>? roomNo,
    Value<String?>? floorSection,
    Value<int>? totalBeds,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return RoomsCompanion(
      id: id ?? this.id,
      roomNo: roomNo ?? this.roomNo,
      floorSection: floorSection ?? this.floorSection,
      totalBeds: totalBeds ?? this.totalBeds,
      notes: notes ?? this.notes,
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
    if (roomNo.present) {
      map['room_no'] = Variable<String>(roomNo.value);
    }
    if (floorSection.present) {
      map['floor_section'] = Variable<String>(floorSection.value);
    }
    if (totalBeds.present) {
      map['total_beds'] = Variable<int>(totalBeds.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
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
    return (StringBuffer('RoomsCompanion(')
          ..write('id: $id, ')
          ..write('roomNo: $roomNo, ')
          ..write('floorSection: $floorSection, ')
          ..write('totalBeds: $totalBeds, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $MonthlyBillsTable extends MonthlyBills
    with TableInfo<$MonthlyBillsTable, MonthlyBill> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MonthlyBillsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _billingIdMeta = const VerificationMeta(
    'billingId',
  );
  @override
  late final GeneratedColumn<String> billingId = GeneratedColumn<String>(
    'billing_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<DateTime> month = GeneratedColumn<DateTime>(
    'month',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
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
  );
  static const VerificationMeta _studentNameSnapshotMeta =
      const VerificationMeta('studentNameSnapshot');
  @override
  late final GeneratedColumn<String> studentNameSnapshot =
      GeneratedColumn<String>(
        'student_name_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _roomNoSnapshotMeta = const VerificationMeta(
    'roomNoSnapshot',
  );
  @override
  late final GeneratedColumn<String> roomNoSnapshot = GeneratedColumn<String>(
    'room_no_snapshot',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rentMeta = const VerificationMeta('rent');
  @override
  late final GeneratedColumn<double> rent = GeneratedColumn<double>(
    'rent',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _foodMeta = const VerificationMeta('food');
  @override
  late final GeneratedColumn<double> food = GeneratedColumn<double>(
    'food',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _othersMeta = const VerificationMeta('others');
  @override
  late final GeneratedColumn<double> others = GeneratedColumn<double>(
    'others',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _discountMeta = const VerificationMeta(
    'discount',
  );
  @override
  late final GeneratedColumn<double> discount = GeneratedColumn<double>(
    'discount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _previousBalanceMeta = const VerificationMeta(
    'previousBalance',
  );
  @override
  late final GeneratedColumn<double> previousBalance = GeneratedColumn<double>(
    'previous_balance',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalBillMeta = const VerificationMeta(
    'totalBill',
  );
  @override
  late final GeneratedColumn<double> totalBill = GeneratedColumn<double>(
    'total_bill',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _receivedMeta = const VerificationMeta(
    'received',
  );
  @override
  late final GeneratedColumn<double> received = GeneratedColumn<double>(
    'received',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _remainingMeta = const VerificationMeta(
    'remaining',
  );
  @override
  late final GeneratedColumn<double> remaining = GeneratedColumn<double>(
    'remaining',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<PaymentStatus, String>
  paymentStatus = GeneratedColumn<String>(
    'payment_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('unpaid'),
  ).withConverter<PaymentStatus>($MonthlyBillsTable.$converterpaymentStatus);
  static const VerificationMeta _slipNoMeta = const VerificationMeta('slipNo');
  @override
  late final GeneratedColumn<String> slipNo = GeneratedColumn<String>(
    'slip_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _billDateMeta = const VerificationMeta(
    'billDate',
  );
  @override
  late final GeneratedColumn<DateTime> billDate = GeneratedColumn<DateTime>(
    'bill_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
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
  static const VerificationMeta _promisedPayDateMeta = const VerificationMeta(
    'promisedPayDate',
  );
  @override
  late final GeneratedColumn<DateTime> promisedPayDate =
      GeneratedColumn<DateTime>(
        'promised_pay_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _promisedNoteMeta = const VerificationMeta(
    'promisedNote',
  );
  @override
  late final GeneratedColumn<String> promisedNote = GeneratedColumn<String>(
    'promised_note',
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
    billingId,
    month,
    studentId,
    studentNameSnapshot,
    roomNoSnapshot,
    rent,
    food,
    others,
    discount,
    previousBalance,
    totalBill,
    received,
    remaining,
    paymentStatus,
    slipNo,
    billDate,
    remarks,
    promisedPayDate,
    promisedNote,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'monthly_bills';
  @override
  VerificationContext validateIntegrity(
    Insertable<MonthlyBill> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('billing_id')) {
      context.handle(
        _billingIdMeta,
        billingId.isAcceptableOrUnknown(data['billing_id']!, _billingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_billingIdMeta);
    }
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    } else if (isInserting) {
      context.missing(_monthMeta);
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('student_name_snapshot')) {
      context.handle(
        _studentNameSnapshotMeta,
        studentNameSnapshot.isAcceptableOrUnknown(
          data['student_name_snapshot']!,
          _studentNameSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_studentNameSnapshotMeta);
    }
    if (data.containsKey('room_no_snapshot')) {
      context.handle(
        _roomNoSnapshotMeta,
        roomNoSnapshot.isAcceptableOrUnknown(
          data['room_no_snapshot']!,
          _roomNoSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('rent')) {
      context.handle(
        _rentMeta,
        rent.isAcceptableOrUnknown(data['rent']!, _rentMeta),
      );
    }
    if (data.containsKey('food')) {
      context.handle(
        _foodMeta,
        food.isAcceptableOrUnknown(data['food']!, _foodMeta),
      );
    }
    if (data.containsKey('others')) {
      context.handle(
        _othersMeta,
        others.isAcceptableOrUnknown(data['others']!, _othersMeta),
      );
    }
    if (data.containsKey('discount')) {
      context.handle(
        _discountMeta,
        discount.isAcceptableOrUnknown(data['discount']!, _discountMeta),
      );
    }
    if (data.containsKey('previous_balance')) {
      context.handle(
        _previousBalanceMeta,
        previousBalance.isAcceptableOrUnknown(
          data['previous_balance']!,
          _previousBalanceMeta,
        ),
      );
    }
    if (data.containsKey('total_bill')) {
      context.handle(
        _totalBillMeta,
        totalBill.isAcceptableOrUnknown(data['total_bill']!, _totalBillMeta),
      );
    }
    if (data.containsKey('received')) {
      context.handle(
        _receivedMeta,
        received.isAcceptableOrUnknown(data['received']!, _receivedMeta),
      );
    }
    if (data.containsKey('remaining')) {
      context.handle(
        _remainingMeta,
        remaining.isAcceptableOrUnknown(data['remaining']!, _remainingMeta),
      );
    }
    if (data.containsKey('slip_no')) {
      context.handle(
        _slipNoMeta,
        slipNo.isAcceptableOrUnknown(data['slip_no']!, _slipNoMeta),
      );
    }
    if (data.containsKey('bill_date')) {
      context.handle(
        _billDateMeta,
        billDate.isAcceptableOrUnknown(data['bill_date']!, _billDateMeta),
      );
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
      );
    }
    if (data.containsKey('promised_pay_date')) {
      context.handle(
        _promisedPayDateMeta,
        promisedPayDate.isAcceptableOrUnknown(
          data['promised_pay_date']!,
          _promisedPayDateMeta,
        ),
      );
    }
    if (data.containsKey('promised_note')) {
      context.handle(
        _promisedNoteMeta,
        promisedNote.isAcceptableOrUnknown(
          data['promised_note']!,
          _promisedNoteMeta,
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
  MonthlyBill map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MonthlyBill(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      billingId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}billing_id'],
      )!,
      month: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}month'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_id'],
      )!,
      studentNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_name_snapshot'],
      )!,
      roomNoSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_no_snapshot'],
      ),
      rent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rent'],
      )!,
      food: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}food'],
      )!,
      others: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}others'],
      )!,
      discount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}discount'],
      )!,
      previousBalance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}previous_balance'],
      )!,
      totalBill: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_bill'],
      )!,
      received: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}received'],
      )!,
      remaining: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}remaining'],
      )!,
      paymentStatus: $MonthlyBillsTable.$converterpaymentStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}payment_status'],
        )!,
      ),
      slipNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slip_no'],
      ),
      billDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}bill_date'],
      )!,
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
      ),
      promisedPayDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}promised_pay_date'],
      ),
      promisedNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}promised_note'],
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
  $MonthlyBillsTable createAlias(String alias) {
    return $MonthlyBillsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PaymentStatus, String, String>
  $converterpaymentStatus = const EnumNameConverter<PaymentStatus>(
    PaymentStatus.values,
  );
}

class MonthlyBill extends DataClass implements Insertable<MonthlyBill> {
  final int id;
  final String billingId;

  /// First day of the billing month (normalised) stored as a real date.
  final DateTime month;
  final String studentId;
  final String studentNameSnapshot;
  final String? roomNoSnapshot;
  final double rent;
  final double food;
  final double others;
  final double discount;
  final double previousBalance;
  final double totalBill;
  final double received;
  final double remaining;
  final PaymentStatus paymentStatus;
  final String? slipNo;
  final DateTime billDate;
  final String? remarks;

  /// Date the student said they will pay the remaining amount.
  final DateTime? promisedPayDate;
  final String? promisedNote;
  final DateTime createdAt;
  final DateTime updatedAt;
  const MonthlyBill({
    required this.id,
    required this.billingId,
    required this.month,
    required this.studentId,
    required this.studentNameSnapshot,
    this.roomNoSnapshot,
    required this.rent,
    required this.food,
    required this.others,
    required this.discount,
    required this.previousBalance,
    required this.totalBill,
    required this.received,
    required this.remaining,
    required this.paymentStatus,
    this.slipNo,
    required this.billDate,
    this.remarks,
    this.promisedPayDate,
    this.promisedNote,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['billing_id'] = Variable<String>(billingId);
    map['month'] = Variable<DateTime>(month);
    map['student_id'] = Variable<String>(studentId);
    map['student_name_snapshot'] = Variable<String>(studentNameSnapshot);
    if (!nullToAbsent || roomNoSnapshot != null) {
      map['room_no_snapshot'] = Variable<String>(roomNoSnapshot);
    }
    map['rent'] = Variable<double>(rent);
    map['food'] = Variable<double>(food);
    map['others'] = Variable<double>(others);
    map['discount'] = Variable<double>(discount);
    map['previous_balance'] = Variable<double>(previousBalance);
    map['total_bill'] = Variable<double>(totalBill);
    map['received'] = Variable<double>(received);
    map['remaining'] = Variable<double>(remaining);
    {
      map['payment_status'] = Variable<String>(
        $MonthlyBillsTable.$converterpaymentStatus.toSql(paymentStatus),
      );
    }
    if (!nullToAbsent || slipNo != null) {
      map['slip_no'] = Variable<String>(slipNo);
    }
    map['bill_date'] = Variable<DateTime>(billDate);
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    if (!nullToAbsent || promisedPayDate != null) {
      map['promised_pay_date'] = Variable<DateTime>(promisedPayDate);
    }
    if (!nullToAbsent || promisedNote != null) {
      map['promised_note'] = Variable<String>(promisedNote);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MonthlyBillsCompanion toCompanion(bool nullToAbsent) {
    return MonthlyBillsCompanion(
      id: Value(id),
      billingId: Value(billingId),
      month: Value(month),
      studentId: Value(studentId),
      studentNameSnapshot: Value(studentNameSnapshot),
      roomNoSnapshot: roomNoSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(roomNoSnapshot),
      rent: Value(rent),
      food: Value(food),
      others: Value(others),
      discount: Value(discount),
      previousBalance: Value(previousBalance),
      totalBill: Value(totalBill),
      received: Value(received),
      remaining: Value(remaining),
      paymentStatus: Value(paymentStatus),
      slipNo: slipNo == null && nullToAbsent
          ? const Value.absent()
          : Value(slipNo),
      billDate: Value(billDate),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
      promisedPayDate: promisedPayDate == null && nullToAbsent
          ? const Value.absent()
          : Value(promisedPayDate),
      promisedNote: promisedNote == null && nullToAbsent
          ? const Value.absent()
          : Value(promisedNote),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MonthlyBill.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MonthlyBill(
      id: serializer.fromJson<int>(json['id']),
      billingId: serializer.fromJson<String>(json['billingId']),
      month: serializer.fromJson<DateTime>(json['month']),
      studentId: serializer.fromJson<String>(json['studentId']),
      studentNameSnapshot: serializer.fromJson<String>(
        json['studentNameSnapshot'],
      ),
      roomNoSnapshot: serializer.fromJson<String?>(json['roomNoSnapshot']),
      rent: serializer.fromJson<double>(json['rent']),
      food: serializer.fromJson<double>(json['food']),
      others: serializer.fromJson<double>(json['others']),
      discount: serializer.fromJson<double>(json['discount']),
      previousBalance: serializer.fromJson<double>(json['previousBalance']),
      totalBill: serializer.fromJson<double>(json['totalBill']),
      received: serializer.fromJson<double>(json['received']),
      remaining: serializer.fromJson<double>(json['remaining']),
      paymentStatus: $MonthlyBillsTable.$converterpaymentStatus.fromJson(
        serializer.fromJson<String>(json['paymentStatus']),
      ),
      slipNo: serializer.fromJson<String?>(json['slipNo']),
      billDate: serializer.fromJson<DateTime>(json['billDate']),
      remarks: serializer.fromJson<String?>(json['remarks']),
      promisedPayDate: serializer.fromJson<DateTime?>(json['promisedPayDate']),
      promisedNote: serializer.fromJson<String?>(json['promisedNote']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'billingId': serializer.toJson<String>(billingId),
      'month': serializer.toJson<DateTime>(month),
      'studentId': serializer.toJson<String>(studentId),
      'studentNameSnapshot': serializer.toJson<String>(studentNameSnapshot),
      'roomNoSnapshot': serializer.toJson<String?>(roomNoSnapshot),
      'rent': serializer.toJson<double>(rent),
      'food': serializer.toJson<double>(food),
      'others': serializer.toJson<double>(others),
      'discount': serializer.toJson<double>(discount),
      'previousBalance': serializer.toJson<double>(previousBalance),
      'totalBill': serializer.toJson<double>(totalBill),
      'received': serializer.toJson<double>(received),
      'remaining': serializer.toJson<double>(remaining),
      'paymentStatus': serializer.toJson<String>(
        $MonthlyBillsTable.$converterpaymentStatus.toJson(paymentStatus),
      ),
      'slipNo': serializer.toJson<String?>(slipNo),
      'billDate': serializer.toJson<DateTime>(billDate),
      'remarks': serializer.toJson<String?>(remarks),
      'promisedPayDate': serializer.toJson<DateTime?>(promisedPayDate),
      'promisedNote': serializer.toJson<String?>(promisedNote),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  MonthlyBill copyWith({
    int? id,
    String? billingId,
    DateTime? month,
    String? studentId,
    String? studentNameSnapshot,
    Value<String?> roomNoSnapshot = const Value.absent(),
    double? rent,
    double? food,
    double? others,
    double? discount,
    double? previousBalance,
    double? totalBill,
    double? received,
    double? remaining,
    PaymentStatus? paymentStatus,
    Value<String?> slipNo = const Value.absent(),
    DateTime? billDate,
    Value<String?> remarks = const Value.absent(),
    Value<DateTime?> promisedPayDate = const Value.absent(),
    Value<String?> promisedNote = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => MonthlyBill(
    id: id ?? this.id,
    billingId: billingId ?? this.billingId,
    month: month ?? this.month,
    studentId: studentId ?? this.studentId,
    studentNameSnapshot: studentNameSnapshot ?? this.studentNameSnapshot,
    roomNoSnapshot: roomNoSnapshot.present
        ? roomNoSnapshot.value
        : this.roomNoSnapshot,
    rent: rent ?? this.rent,
    food: food ?? this.food,
    others: others ?? this.others,
    discount: discount ?? this.discount,
    previousBalance: previousBalance ?? this.previousBalance,
    totalBill: totalBill ?? this.totalBill,
    received: received ?? this.received,
    remaining: remaining ?? this.remaining,
    paymentStatus: paymentStatus ?? this.paymentStatus,
    slipNo: slipNo.present ? slipNo.value : this.slipNo,
    billDate: billDate ?? this.billDate,
    remarks: remarks.present ? remarks.value : this.remarks,
    promisedPayDate: promisedPayDate.present
        ? promisedPayDate.value
        : this.promisedPayDate,
    promisedNote: promisedNote.present ? promisedNote.value : this.promisedNote,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MonthlyBill copyWithCompanion(MonthlyBillsCompanion data) {
    return MonthlyBill(
      id: data.id.present ? data.id.value : this.id,
      billingId: data.billingId.present ? data.billingId.value : this.billingId,
      month: data.month.present ? data.month.value : this.month,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      studentNameSnapshot: data.studentNameSnapshot.present
          ? data.studentNameSnapshot.value
          : this.studentNameSnapshot,
      roomNoSnapshot: data.roomNoSnapshot.present
          ? data.roomNoSnapshot.value
          : this.roomNoSnapshot,
      rent: data.rent.present ? data.rent.value : this.rent,
      food: data.food.present ? data.food.value : this.food,
      others: data.others.present ? data.others.value : this.others,
      discount: data.discount.present ? data.discount.value : this.discount,
      previousBalance: data.previousBalance.present
          ? data.previousBalance.value
          : this.previousBalance,
      totalBill: data.totalBill.present ? data.totalBill.value : this.totalBill,
      received: data.received.present ? data.received.value : this.received,
      remaining: data.remaining.present ? data.remaining.value : this.remaining,
      paymentStatus: data.paymentStatus.present
          ? data.paymentStatus.value
          : this.paymentStatus,
      slipNo: data.slipNo.present ? data.slipNo.value : this.slipNo,
      billDate: data.billDate.present ? data.billDate.value : this.billDate,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
      promisedPayDate: data.promisedPayDate.present
          ? data.promisedPayDate.value
          : this.promisedPayDate,
      promisedNote: data.promisedNote.present
          ? data.promisedNote.value
          : this.promisedNote,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MonthlyBill(')
          ..write('id: $id, ')
          ..write('billingId: $billingId, ')
          ..write('month: $month, ')
          ..write('studentId: $studentId, ')
          ..write('studentNameSnapshot: $studentNameSnapshot, ')
          ..write('roomNoSnapshot: $roomNoSnapshot, ')
          ..write('rent: $rent, ')
          ..write('food: $food, ')
          ..write('others: $others, ')
          ..write('discount: $discount, ')
          ..write('previousBalance: $previousBalance, ')
          ..write('totalBill: $totalBill, ')
          ..write('received: $received, ')
          ..write('remaining: $remaining, ')
          ..write('paymentStatus: $paymentStatus, ')
          ..write('slipNo: $slipNo, ')
          ..write('billDate: $billDate, ')
          ..write('remarks: $remarks, ')
          ..write('promisedPayDate: $promisedPayDate, ')
          ..write('promisedNote: $promisedNote, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    billingId,
    month,
    studentId,
    studentNameSnapshot,
    roomNoSnapshot,
    rent,
    food,
    others,
    discount,
    previousBalance,
    totalBill,
    received,
    remaining,
    paymentStatus,
    slipNo,
    billDate,
    remarks,
    promisedPayDate,
    promisedNote,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MonthlyBill &&
          other.id == this.id &&
          other.billingId == this.billingId &&
          other.month == this.month &&
          other.studentId == this.studentId &&
          other.studentNameSnapshot == this.studentNameSnapshot &&
          other.roomNoSnapshot == this.roomNoSnapshot &&
          other.rent == this.rent &&
          other.food == this.food &&
          other.others == this.others &&
          other.discount == this.discount &&
          other.previousBalance == this.previousBalance &&
          other.totalBill == this.totalBill &&
          other.received == this.received &&
          other.remaining == this.remaining &&
          other.paymentStatus == this.paymentStatus &&
          other.slipNo == this.slipNo &&
          other.billDate == this.billDate &&
          other.remarks == this.remarks &&
          other.promisedPayDate == this.promisedPayDate &&
          other.promisedNote == this.promisedNote &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MonthlyBillsCompanion extends UpdateCompanion<MonthlyBill> {
  final Value<int> id;
  final Value<String> billingId;
  final Value<DateTime> month;
  final Value<String> studentId;
  final Value<String> studentNameSnapshot;
  final Value<String?> roomNoSnapshot;
  final Value<double> rent;
  final Value<double> food;
  final Value<double> others;
  final Value<double> discount;
  final Value<double> previousBalance;
  final Value<double> totalBill;
  final Value<double> received;
  final Value<double> remaining;
  final Value<PaymentStatus> paymentStatus;
  final Value<String?> slipNo;
  final Value<DateTime> billDate;
  final Value<String?> remarks;
  final Value<DateTime?> promisedPayDate;
  final Value<String?> promisedNote;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const MonthlyBillsCompanion({
    this.id = const Value.absent(),
    this.billingId = const Value.absent(),
    this.month = const Value.absent(),
    this.studentId = const Value.absent(),
    this.studentNameSnapshot = const Value.absent(),
    this.roomNoSnapshot = const Value.absent(),
    this.rent = const Value.absent(),
    this.food = const Value.absent(),
    this.others = const Value.absent(),
    this.discount = const Value.absent(),
    this.previousBalance = const Value.absent(),
    this.totalBill = const Value.absent(),
    this.received = const Value.absent(),
    this.remaining = const Value.absent(),
    this.paymentStatus = const Value.absent(),
    this.slipNo = const Value.absent(),
    this.billDate = const Value.absent(),
    this.remarks = const Value.absent(),
    this.promisedPayDate = const Value.absent(),
    this.promisedNote = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MonthlyBillsCompanion.insert({
    this.id = const Value.absent(),
    required String billingId,
    required DateTime month,
    required String studentId,
    required String studentNameSnapshot,
    this.roomNoSnapshot = const Value.absent(),
    this.rent = const Value.absent(),
    this.food = const Value.absent(),
    this.others = const Value.absent(),
    this.discount = const Value.absent(),
    this.previousBalance = const Value.absent(),
    this.totalBill = const Value.absent(),
    this.received = const Value.absent(),
    this.remaining = const Value.absent(),
    this.paymentStatus = const Value.absent(),
    this.slipNo = const Value.absent(),
    this.billDate = const Value.absent(),
    this.remarks = const Value.absent(),
    this.promisedPayDate = const Value.absent(),
    this.promisedNote = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : billingId = Value(billingId),
       month = Value(month),
       studentId = Value(studentId),
       studentNameSnapshot = Value(studentNameSnapshot);
  static Insertable<MonthlyBill> custom({
    Expression<int>? id,
    Expression<String>? billingId,
    Expression<DateTime>? month,
    Expression<String>? studentId,
    Expression<String>? studentNameSnapshot,
    Expression<String>? roomNoSnapshot,
    Expression<double>? rent,
    Expression<double>? food,
    Expression<double>? others,
    Expression<double>? discount,
    Expression<double>? previousBalance,
    Expression<double>? totalBill,
    Expression<double>? received,
    Expression<double>? remaining,
    Expression<String>? paymentStatus,
    Expression<String>? slipNo,
    Expression<DateTime>? billDate,
    Expression<String>? remarks,
    Expression<DateTime>? promisedPayDate,
    Expression<String>? promisedNote,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (billingId != null) 'billing_id': billingId,
      if (month != null) 'month': month,
      if (studentId != null) 'student_id': studentId,
      if (studentNameSnapshot != null)
        'student_name_snapshot': studentNameSnapshot,
      if (roomNoSnapshot != null) 'room_no_snapshot': roomNoSnapshot,
      if (rent != null) 'rent': rent,
      if (food != null) 'food': food,
      if (others != null) 'others': others,
      if (discount != null) 'discount': discount,
      if (previousBalance != null) 'previous_balance': previousBalance,
      if (totalBill != null) 'total_bill': totalBill,
      if (received != null) 'received': received,
      if (remaining != null) 'remaining': remaining,
      if (paymentStatus != null) 'payment_status': paymentStatus,
      if (slipNo != null) 'slip_no': slipNo,
      if (billDate != null) 'bill_date': billDate,
      if (remarks != null) 'remarks': remarks,
      if (promisedPayDate != null) 'promised_pay_date': promisedPayDate,
      if (promisedNote != null) 'promised_note': promisedNote,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MonthlyBillsCompanion copyWith({
    Value<int>? id,
    Value<String>? billingId,
    Value<DateTime>? month,
    Value<String>? studentId,
    Value<String>? studentNameSnapshot,
    Value<String?>? roomNoSnapshot,
    Value<double>? rent,
    Value<double>? food,
    Value<double>? others,
    Value<double>? discount,
    Value<double>? previousBalance,
    Value<double>? totalBill,
    Value<double>? received,
    Value<double>? remaining,
    Value<PaymentStatus>? paymentStatus,
    Value<String?>? slipNo,
    Value<DateTime>? billDate,
    Value<String?>? remarks,
    Value<DateTime?>? promisedPayDate,
    Value<String?>? promisedNote,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return MonthlyBillsCompanion(
      id: id ?? this.id,
      billingId: billingId ?? this.billingId,
      month: month ?? this.month,
      studentId: studentId ?? this.studentId,
      studentNameSnapshot: studentNameSnapshot ?? this.studentNameSnapshot,
      roomNoSnapshot: roomNoSnapshot ?? this.roomNoSnapshot,
      rent: rent ?? this.rent,
      food: food ?? this.food,
      others: others ?? this.others,
      discount: discount ?? this.discount,
      previousBalance: previousBalance ?? this.previousBalance,
      totalBill: totalBill ?? this.totalBill,
      received: received ?? this.received,
      remaining: remaining ?? this.remaining,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      slipNo: slipNo ?? this.slipNo,
      billDate: billDate ?? this.billDate,
      remarks: remarks ?? this.remarks,
      promisedPayDate: promisedPayDate ?? this.promisedPayDate,
      promisedNote: promisedNote ?? this.promisedNote,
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
    if (billingId.present) {
      map['billing_id'] = Variable<String>(billingId.value);
    }
    if (month.present) {
      map['month'] = Variable<DateTime>(month.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (studentNameSnapshot.present) {
      map['student_name_snapshot'] = Variable<String>(
        studentNameSnapshot.value,
      );
    }
    if (roomNoSnapshot.present) {
      map['room_no_snapshot'] = Variable<String>(roomNoSnapshot.value);
    }
    if (rent.present) {
      map['rent'] = Variable<double>(rent.value);
    }
    if (food.present) {
      map['food'] = Variable<double>(food.value);
    }
    if (others.present) {
      map['others'] = Variable<double>(others.value);
    }
    if (discount.present) {
      map['discount'] = Variable<double>(discount.value);
    }
    if (previousBalance.present) {
      map['previous_balance'] = Variable<double>(previousBalance.value);
    }
    if (totalBill.present) {
      map['total_bill'] = Variable<double>(totalBill.value);
    }
    if (received.present) {
      map['received'] = Variable<double>(received.value);
    }
    if (remaining.present) {
      map['remaining'] = Variable<double>(remaining.value);
    }
    if (paymentStatus.present) {
      map['payment_status'] = Variable<String>(
        $MonthlyBillsTable.$converterpaymentStatus.toSql(paymentStatus.value),
      );
    }
    if (slipNo.present) {
      map['slip_no'] = Variable<String>(slipNo.value);
    }
    if (billDate.present) {
      map['bill_date'] = Variable<DateTime>(billDate.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    if (promisedPayDate.present) {
      map['promised_pay_date'] = Variable<DateTime>(promisedPayDate.value);
    }
    if (promisedNote.present) {
      map['promised_note'] = Variable<String>(promisedNote.value);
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
    return (StringBuffer('MonthlyBillsCompanion(')
          ..write('id: $id, ')
          ..write('billingId: $billingId, ')
          ..write('month: $month, ')
          ..write('studentId: $studentId, ')
          ..write('studentNameSnapshot: $studentNameSnapshot, ')
          ..write('roomNoSnapshot: $roomNoSnapshot, ')
          ..write('rent: $rent, ')
          ..write('food: $food, ')
          ..write('others: $others, ')
          ..write('discount: $discount, ')
          ..write('previousBalance: $previousBalance, ')
          ..write('totalBill: $totalBill, ')
          ..write('received: $received, ')
          ..write('remaining: $remaining, ')
          ..write('paymentStatus: $paymentStatus, ')
          ..write('slipNo: $slipNo, ')
          ..write('billDate: $billDate, ')
          ..write('remarks: $remarks, ')
          ..write('promisedPayDate: $promisedPayDate, ')
          ..write('promisedNote: $promisedNote, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $PaymentsTable extends Payments with TableInfo<$PaymentsTable, Payment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _paymentIdMeta = const VerificationMeta(
    'paymentId',
  );
  @override
  late final GeneratedColumn<String> paymentId = GeneratedColumn<String>(
    'payment_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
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
  );
  static const VerificationMeta _studentNameSnapshotMeta =
      const VerificationMeta('studentNameSnapshot');
  @override
  late final GeneratedColumn<String> studentNameSnapshot =
      GeneratedColumn<String>(
        'student_name_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<DateTime> month = GeneratedColumn<DateTime>(
    'month',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountPaidMeta = const VerificationMeta(
    'amountPaid',
  );
  @override
  late final GeneratedColumn<double> amountPaid = GeneratedColumn<double>(
    'amount_paid',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<PaymentMethod, String>
  paymentMethod = GeneratedColumn<String>(
    'payment_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('cash'),
  ).withConverter<PaymentMethod>($PaymentsTable.$converterpaymentMethod);
  static const VerificationMeta _receivedByMeta = const VerificationMeta(
    'receivedBy',
  );
  @override
  late final GeneratedColumn<String> receivedBy = GeneratedColumn<String>(
    'received_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _receiptNoMeta = const VerificationMeta(
    'receiptNo',
  );
  @override
  late final GeneratedColumn<String> receiptNo = GeneratedColumn<String>(
    'receipt_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _sNoMeta = const VerificationMeta('sNo');
  @override
  late final GeneratedColumn<String> sNo = GeneratedColumn<String>(
    's_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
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
    paymentId,
    date,
    studentId,
    studentNameSnapshot,
    month,
    amountPaid,
    paymentMethod,
    receivedBy,
    receiptNo,
    sNo,
    remarks,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Payment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('payment_id')) {
      context.handle(
        _paymentIdMeta,
        paymentId.isAcceptableOrUnknown(data['payment_id']!, _paymentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_paymentIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('student_name_snapshot')) {
      context.handle(
        _studentNameSnapshotMeta,
        studentNameSnapshot.isAcceptableOrUnknown(
          data['student_name_snapshot']!,
          _studentNameSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_studentNameSnapshotMeta);
    }
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    } else if (isInserting) {
      context.missing(_monthMeta);
    }
    if (data.containsKey('amount_paid')) {
      context.handle(
        _amountPaidMeta,
        amountPaid.isAcceptableOrUnknown(data['amount_paid']!, _amountPaidMeta),
      );
    } else if (isInserting) {
      context.missing(_amountPaidMeta);
    }
    if (data.containsKey('received_by')) {
      context.handle(
        _receivedByMeta,
        receivedBy.isAcceptableOrUnknown(data['received_by']!, _receivedByMeta),
      );
    }
    if (data.containsKey('receipt_no')) {
      context.handle(
        _receiptNoMeta,
        receiptNo.isAcceptableOrUnknown(data['receipt_no']!, _receiptNoMeta),
      );
    } else if (isInserting) {
      context.missing(_receiptNoMeta);
    }
    if (data.containsKey('s_no')) {
      context.handle(
        _sNoMeta,
        sNo.isAcceptableOrUnknown(data['s_no']!, _sNoMeta),
      );
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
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
  Payment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Payment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      paymentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_id'],
      )!,
      studentNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_name_snapshot'],
      )!,
      month: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}month'],
      )!,
      amountPaid: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount_paid'],
      )!,
      paymentMethod: $PaymentsTable.$converterpaymentMethod.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}payment_method'],
        )!,
      ),
      receivedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}received_by'],
      ),
      receiptNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_no'],
      )!,
      sNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}s_no'],
      ),
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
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
  $PaymentsTable createAlias(String alias) {
    return $PaymentsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PaymentMethod, String, String>
  $converterpaymentMethod = const EnumNameConverter<PaymentMethod>(
    PaymentMethod.values,
  );
}

class Payment extends DataClass implements Insertable<Payment> {
  final int id;
  final String paymentId;
  final DateTime date;
  final String studentId;
  final String studentNameSnapshot;

  /// First day of the billing month this payment applies to.
  final DateTime month;
  final double amountPaid;
  final PaymentMethod paymentMethod;
  final String? receivedBy;
  final String receiptNo;

  /// Serial from the paper receipt book (S. No).
  final String? sNo;
  final String? remarks;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Payment({
    required this.id,
    required this.paymentId,
    required this.date,
    required this.studentId,
    required this.studentNameSnapshot,
    required this.month,
    required this.amountPaid,
    required this.paymentMethod,
    this.receivedBy,
    required this.receiptNo,
    this.sNo,
    this.remarks,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['payment_id'] = Variable<String>(paymentId);
    map['date'] = Variable<DateTime>(date);
    map['student_id'] = Variable<String>(studentId);
    map['student_name_snapshot'] = Variable<String>(studentNameSnapshot);
    map['month'] = Variable<DateTime>(month);
    map['amount_paid'] = Variable<double>(amountPaid);
    {
      map['payment_method'] = Variable<String>(
        $PaymentsTable.$converterpaymentMethod.toSql(paymentMethod),
      );
    }
    if (!nullToAbsent || receivedBy != null) {
      map['received_by'] = Variable<String>(receivedBy);
    }
    map['receipt_no'] = Variable<String>(receiptNo);
    if (!nullToAbsent || sNo != null) {
      map['s_no'] = Variable<String>(sNo);
    }
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PaymentsCompanion toCompanion(bool nullToAbsent) {
    return PaymentsCompanion(
      id: Value(id),
      paymentId: Value(paymentId),
      date: Value(date),
      studentId: Value(studentId),
      studentNameSnapshot: Value(studentNameSnapshot),
      month: Value(month),
      amountPaid: Value(amountPaid),
      paymentMethod: Value(paymentMethod),
      receivedBy: receivedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(receivedBy),
      receiptNo: Value(receiptNo),
      sNo: sNo == null && nullToAbsent ? const Value.absent() : Value(sNo),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Payment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Payment(
      id: serializer.fromJson<int>(json['id']),
      paymentId: serializer.fromJson<String>(json['paymentId']),
      date: serializer.fromJson<DateTime>(json['date']),
      studentId: serializer.fromJson<String>(json['studentId']),
      studentNameSnapshot: serializer.fromJson<String>(
        json['studentNameSnapshot'],
      ),
      month: serializer.fromJson<DateTime>(json['month']),
      amountPaid: serializer.fromJson<double>(json['amountPaid']),
      paymentMethod: $PaymentsTable.$converterpaymentMethod.fromJson(
        serializer.fromJson<String>(json['paymentMethod']),
      ),
      receivedBy: serializer.fromJson<String?>(json['receivedBy']),
      receiptNo: serializer.fromJson<String>(json['receiptNo']),
      sNo: serializer.fromJson<String?>(json['sNo']),
      remarks: serializer.fromJson<String?>(json['remarks']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'paymentId': serializer.toJson<String>(paymentId),
      'date': serializer.toJson<DateTime>(date),
      'studentId': serializer.toJson<String>(studentId),
      'studentNameSnapshot': serializer.toJson<String>(studentNameSnapshot),
      'month': serializer.toJson<DateTime>(month),
      'amountPaid': serializer.toJson<double>(amountPaid),
      'paymentMethod': serializer.toJson<String>(
        $PaymentsTable.$converterpaymentMethod.toJson(paymentMethod),
      ),
      'receivedBy': serializer.toJson<String?>(receivedBy),
      'receiptNo': serializer.toJson<String>(receiptNo),
      'sNo': serializer.toJson<String?>(sNo),
      'remarks': serializer.toJson<String?>(remarks),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Payment copyWith({
    int? id,
    String? paymentId,
    DateTime? date,
    String? studentId,
    String? studentNameSnapshot,
    DateTime? month,
    double? amountPaid,
    PaymentMethod? paymentMethod,
    Value<String?> receivedBy = const Value.absent(),
    String? receiptNo,
    Value<String?> sNo = const Value.absent(),
    Value<String?> remarks = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Payment(
    id: id ?? this.id,
    paymentId: paymentId ?? this.paymentId,
    date: date ?? this.date,
    studentId: studentId ?? this.studentId,
    studentNameSnapshot: studentNameSnapshot ?? this.studentNameSnapshot,
    month: month ?? this.month,
    amountPaid: amountPaid ?? this.amountPaid,
    paymentMethod: paymentMethod ?? this.paymentMethod,
    receivedBy: receivedBy.present ? receivedBy.value : this.receivedBy,
    receiptNo: receiptNo ?? this.receiptNo,
    sNo: sNo.present ? sNo.value : this.sNo,
    remarks: remarks.present ? remarks.value : this.remarks,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Payment copyWithCompanion(PaymentsCompanion data) {
    return Payment(
      id: data.id.present ? data.id.value : this.id,
      paymentId: data.paymentId.present ? data.paymentId.value : this.paymentId,
      date: data.date.present ? data.date.value : this.date,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      studentNameSnapshot: data.studentNameSnapshot.present
          ? data.studentNameSnapshot.value
          : this.studentNameSnapshot,
      month: data.month.present ? data.month.value : this.month,
      amountPaid: data.amountPaid.present
          ? data.amountPaid.value
          : this.amountPaid,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      receivedBy: data.receivedBy.present
          ? data.receivedBy.value
          : this.receivedBy,
      receiptNo: data.receiptNo.present ? data.receiptNo.value : this.receiptNo,
      sNo: data.sNo.present ? data.sNo.value : this.sNo,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Payment(')
          ..write('id: $id, ')
          ..write('paymentId: $paymentId, ')
          ..write('date: $date, ')
          ..write('studentId: $studentId, ')
          ..write('studentNameSnapshot: $studentNameSnapshot, ')
          ..write('month: $month, ')
          ..write('amountPaid: $amountPaid, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('receivedBy: $receivedBy, ')
          ..write('receiptNo: $receiptNo, ')
          ..write('sNo: $sNo, ')
          ..write('remarks: $remarks, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    paymentId,
    date,
    studentId,
    studentNameSnapshot,
    month,
    amountPaid,
    paymentMethod,
    receivedBy,
    receiptNo,
    sNo,
    remarks,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Payment &&
          other.id == this.id &&
          other.paymentId == this.paymentId &&
          other.date == this.date &&
          other.studentId == this.studentId &&
          other.studentNameSnapshot == this.studentNameSnapshot &&
          other.month == this.month &&
          other.amountPaid == this.amountPaid &&
          other.paymentMethod == this.paymentMethod &&
          other.receivedBy == this.receivedBy &&
          other.receiptNo == this.receiptNo &&
          other.sNo == this.sNo &&
          other.remarks == this.remarks &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PaymentsCompanion extends UpdateCompanion<Payment> {
  final Value<int> id;
  final Value<String> paymentId;
  final Value<DateTime> date;
  final Value<String> studentId;
  final Value<String> studentNameSnapshot;
  final Value<DateTime> month;
  final Value<double> amountPaid;
  final Value<PaymentMethod> paymentMethod;
  final Value<String?> receivedBy;
  final Value<String> receiptNo;
  final Value<String?> sNo;
  final Value<String?> remarks;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const PaymentsCompanion({
    this.id = const Value.absent(),
    this.paymentId = const Value.absent(),
    this.date = const Value.absent(),
    this.studentId = const Value.absent(),
    this.studentNameSnapshot = const Value.absent(),
    this.month = const Value.absent(),
    this.amountPaid = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.receivedBy = const Value.absent(),
    this.receiptNo = const Value.absent(),
    this.sNo = const Value.absent(),
    this.remarks = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  PaymentsCompanion.insert({
    this.id = const Value.absent(),
    required String paymentId,
    this.date = const Value.absent(),
    required String studentId,
    required String studentNameSnapshot,
    required DateTime month,
    required double amountPaid,
    this.paymentMethod = const Value.absent(),
    this.receivedBy = const Value.absent(),
    required String receiptNo,
    this.sNo = const Value.absent(),
    this.remarks = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : paymentId = Value(paymentId),
       studentId = Value(studentId),
       studentNameSnapshot = Value(studentNameSnapshot),
       month = Value(month),
       amountPaid = Value(amountPaid),
       receiptNo = Value(receiptNo);
  static Insertable<Payment> custom({
    Expression<int>? id,
    Expression<String>? paymentId,
    Expression<DateTime>? date,
    Expression<String>? studentId,
    Expression<String>? studentNameSnapshot,
    Expression<DateTime>? month,
    Expression<double>? amountPaid,
    Expression<String>? paymentMethod,
    Expression<String>? receivedBy,
    Expression<String>? receiptNo,
    Expression<String>? sNo,
    Expression<String>? remarks,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (paymentId != null) 'payment_id': paymentId,
      if (date != null) 'date': date,
      if (studentId != null) 'student_id': studentId,
      if (studentNameSnapshot != null)
        'student_name_snapshot': studentNameSnapshot,
      if (month != null) 'month': month,
      if (amountPaid != null) 'amount_paid': amountPaid,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (receivedBy != null) 'received_by': receivedBy,
      if (receiptNo != null) 'receipt_no': receiptNo,
      if (sNo != null) 's_no': sNo,
      if (remarks != null) 'remarks': remarks,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  PaymentsCompanion copyWith({
    Value<int>? id,
    Value<String>? paymentId,
    Value<DateTime>? date,
    Value<String>? studentId,
    Value<String>? studentNameSnapshot,
    Value<DateTime>? month,
    Value<double>? amountPaid,
    Value<PaymentMethod>? paymentMethod,
    Value<String?>? receivedBy,
    Value<String>? receiptNo,
    Value<String?>? sNo,
    Value<String?>? remarks,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return PaymentsCompanion(
      id: id ?? this.id,
      paymentId: paymentId ?? this.paymentId,
      date: date ?? this.date,
      studentId: studentId ?? this.studentId,
      studentNameSnapshot: studentNameSnapshot ?? this.studentNameSnapshot,
      month: month ?? this.month,
      amountPaid: amountPaid ?? this.amountPaid,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      receivedBy: receivedBy ?? this.receivedBy,
      receiptNo: receiptNo ?? this.receiptNo,
      sNo: sNo ?? this.sNo,
      remarks: remarks ?? this.remarks,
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
    if (paymentId.present) {
      map['payment_id'] = Variable<String>(paymentId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (studentNameSnapshot.present) {
      map['student_name_snapshot'] = Variable<String>(
        studentNameSnapshot.value,
      );
    }
    if (month.present) {
      map['month'] = Variable<DateTime>(month.value);
    }
    if (amountPaid.present) {
      map['amount_paid'] = Variable<double>(amountPaid.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(
        $PaymentsTable.$converterpaymentMethod.toSql(paymentMethod.value),
      );
    }
    if (receivedBy.present) {
      map['received_by'] = Variable<String>(receivedBy.value);
    }
    if (receiptNo.present) {
      map['receipt_no'] = Variable<String>(receiptNo.value);
    }
    if (sNo.present) {
      map['s_no'] = Variable<String>(sNo.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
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
    return (StringBuffer('PaymentsCompanion(')
          ..write('id: $id, ')
          ..write('paymentId: $paymentId, ')
          ..write('date: $date, ')
          ..write('studentId: $studentId, ')
          ..write('studentNameSnapshot: $studentNameSnapshot, ')
          ..write('month: $month, ')
          ..write('amountPaid: $amountPaid, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('receivedBy: $receivedBy, ')
          ..write('receiptNo: $receiptNo, ')
          ..write('sNo: $sNo, ')
          ..write('remarks: $remarks, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ExpensesTable extends Expenses with TableInfo<$ExpensesTable, Expense> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpensesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _expenseIdMeta = const VerificationMeta(
    'expenseId',
  );
  @override
  late final GeneratedColumn<String> expenseId = GeneratedColumn<String>(
    'expense_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidByMeta = const VerificationMeta('paidBy');
  @override
  late final GeneratedColumn<String> paidBy = GeneratedColumn<String>(
    'paid_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<PaymentMethod, String>
  paymentMethod = GeneratedColumn<String>(
    'payment_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('cash'),
  ).withConverter<PaymentMethod>($ExpensesTable.$converterpaymentMethod);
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
    expenseId,
    date,
    category,
    description,
    amount,
    paidBy,
    paymentMethod,
    remarks,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expenses';
  @override
  VerificationContext validateIntegrity(
    Insertable<Expense> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('expense_id')) {
      context.handle(
        _expenseIdMeta,
        expenseId.isAcceptableOrUnknown(data['expense_id']!, _expenseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_expenseIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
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
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('paid_by')) {
      context.handle(
        _paidByMeta,
        paidBy.isAcceptableOrUnknown(data['paid_by']!, _paidByMeta),
      );
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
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
  Expense map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Expense(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      expenseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expense_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      paidBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}paid_by'],
      ),
      paymentMethod: $ExpensesTable.$converterpaymentMethod.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}payment_method'],
        )!,
      ),
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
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
  $ExpensesTable createAlias(String alias) {
    return $ExpensesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PaymentMethod, String, String>
  $converterpaymentMethod = const EnumNameConverter<PaymentMethod>(
    PaymentMethod.values,
  );
}

class Expense extends DataClass implements Insertable<Expense> {
  final int id;
  final String expenseId;
  final DateTime date;
  final String category;
  final String? description;
  final double amount;
  final String? paidBy;
  final PaymentMethod paymentMethod;
  final String? remarks;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Expense({
    required this.id,
    required this.expenseId,
    required this.date,
    required this.category,
    this.description,
    required this.amount,
    this.paidBy,
    required this.paymentMethod,
    this.remarks,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['expense_id'] = Variable<String>(expenseId);
    map['date'] = Variable<DateTime>(date);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['amount'] = Variable<double>(amount);
    if (!nullToAbsent || paidBy != null) {
      map['paid_by'] = Variable<String>(paidBy);
    }
    {
      map['payment_method'] = Variable<String>(
        $ExpensesTable.$converterpaymentMethod.toSql(paymentMethod),
      );
    }
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ExpensesCompanion toCompanion(bool nullToAbsent) {
    return ExpensesCompanion(
      id: Value(id),
      expenseId: Value(expenseId),
      date: Value(date),
      category: Value(category),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      amount: Value(amount),
      paidBy: paidBy == null && nullToAbsent
          ? const Value.absent()
          : Value(paidBy),
      paymentMethod: Value(paymentMethod),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Expense.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Expense(
      id: serializer.fromJson<int>(json['id']),
      expenseId: serializer.fromJson<String>(json['expenseId']),
      date: serializer.fromJson<DateTime>(json['date']),
      category: serializer.fromJson<String>(json['category']),
      description: serializer.fromJson<String?>(json['description']),
      amount: serializer.fromJson<double>(json['amount']),
      paidBy: serializer.fromJson<String?>(json['paidBy']),
      paymentMethod: $ExpensesTable.$converterpaymentMethod.fromJson(
        serializer.fromJson<String>(json['paymentMethod']),
      ),
      remarks: serializer.fromJson<String?>(json['remarks']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'expenseId': serializer.toJson<String>(expenseId),
      'date': serializer.toJson<DateTime>(date),
      'category': serializer.toJson<String>(category),
      'description': serializer.toJson<String?>(description),
      'amount': serializer.toJson<double>(amount),
      'paidBy': serializer.toJson<String?>(paidBy),
      'paymentMethod': serializer.toJson<String>(
        $ExpensesTable.$converterpaymentMethod.toJson(paymentMethod),
      ),
      'remarks': serializer.toJson<String?>(remarks),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Expense copyWith({
    int? id,
    String? expenseId,
    DateTime? date,
    String? category,
    Value<String?> description = const Value.absent(),
    double? amount,
    Value<String?> paidBy = const Value.absent(),
    PaymentMethod? paymentMethod,
    Value<String?> remarks = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Expense(
    id: id ?? this.id,
    expenseId: expenseId ?? this.expenseId,
    date: date ?? this.date,
    category: category ?? this.category,
    description: description.present ? description.value : this.description,
    amount: amount ?? this.amount,
    paidBy: paidBy.present ? paidBy.value : this.paidBy,
    paymentMethod: paymentMethod ?? this.paymentMethod,
    remarks: remarks.present ? remarks.value : this.remarks,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Expense copyWithCompanion(ExpensesCompanion data) {
    return Expense(
      id: data.id.present ? data.id.value : this.id,
      expenseId: data.expenseId.present ? data.expenseId.value : this.expenseId,
      date: data.date.present ? data.date.value : this.date,
      category: data.category.present ? data.category.value : this.category,
      description: data.description.present
          ? data.description.value
          : this.description,
      amount: data.amount.present ? data.amount.value : this.amount,
      paidBy: data.paidBy.present ? data.paidBy.value : this.paidBy,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Expense(')
          ..write('id: $id, ')
          ..write('expenseId: $expenseId, ')
          ..write('date: $date, ')
          ..write('category: $category, ')
          ..write('description: $description, ')
          ..write('amount: $amount, ')
          ..write('paidBy: $paidBy, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('remarks: $remarks, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    expenseId,
    date,
    category,
    description,
    amount,
    paidBy,
    paymentMethod,
    remarks,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Expense &&
          other.id == this.id &&
          other.expenseId == this.expenseId &&
          other.date == this.date &&
          other.category == this.category &&
          other.description == this.description &&
          other.amount == this.amount &&
          other.paidBy == this.paidBy &&
          other.paymentMethod == this.paymentMethod &&
          other.remarks == this.remarks &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ExpensesCompanion extends UpdateCompanion<Expense> {
  final Value<int> id;
  final Value<String> expenseId;
  final Value<DateTime> date;
  final Value<String> category;
  final Value<String?> description;
  final Value<double> amount;
  final Value<String?> paidBy;
  final Value<PaymentMethod> paymentMethod;
  final Value<String?> remarks;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ExpensesCompanion({
    this.id = const Value.absent(),
    this.expenseId = const Value.absent(),
    this.date = const Value.absent(),
    this.category = const Value.absent(),
    this.description = const Value.absent(),
    this.amount = const Value.absent(),
    this.paidBy = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.remarks = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ExpensesCompanion.insert({
    this.id = const Value.absent(),
    required String expenseId,
    this.date = const Value.absent(),
    required String category,
    this.description = const Value.absent(),
    required double amount,
    this.paidBy = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.remarks = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : expenseId = Value(expenseId),
       category = Value(category),
       amount = Value(amount);
  static Insertable<Expense> custom({
    Expression<int>? id,
    Expression<String>? expenseId,
    Expression<DateTime>? date,
    Expression<String>? category,
    Expression<String>? description,
    Expression<double>? amount,
    Expression<String>? paidBy,
    Expression<String>? paymentMethod,
    Expression<String>? remarks,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (expenseId != null) 'expense_id': expenseId,
      if (date != null) 'date': date,
      if (category != null) 'category': category,
      if (description != null) 'description': description,
      if (amount != null) 'amount': amount,
      if (paidBy != null) 'paid_by': paidBy,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (remarks != null) 'remarks': remarks,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ExpensesCompanion copyWith({
    Value<int>? id,
    Value<String>? expenseId,
    Value<DateTime>? date,
    Value<String>? category,
    Value<String?>? description,
    Value<double>? amount,
    Value<String?>? paidBy,
    Value<PaymentMethod>? paymentMethod,
    Value<String?>? remarks,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ExpensesCompanion(
      id: id ?? this.id,
      expenseId: expenseId ?? this.expenseId,
      date: date ?? this.date,
      category: category ?? this.category,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      paidBy: paidBy ?? this.paidBy,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      remarks: remarks ?? this.remarks,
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
    if (expenseId.present) {
      map['expense_id'] = Variable<String>(expenseId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (paidBy.present) {
      map['paid_by'] = Variable<String>(paidBy.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(
        $ExpensesTable.$converterpaymentMethod.toSql(paymentMethod.value),
      );
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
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
    return (StringBuffer('ExpensesCompanion(')
          ..write('id: $id, ')
          ..write('expenseId: $expenseId, ')
          ..write('date: $date, ')
          ..write('category: $category, ')
          ..write('description: $description, ')
          ..write('amount: $amount, ')
          ..write('paidBy: $paidBy, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('remarks: $remarks, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $StaffUsersTable extends StaffUsers
    with TableInfo<$StaffUsersTable, StaffUser> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StaffUsersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _passwordHashMeta = const VerificationMeta(
    'passwordHash',
  );
  @override
  late final GeneratedColumn<String> passwordHash = GeneratedColumn<String>(
    'password_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saltMeta = const VerificationMeta('salt');
  @override
  late final GeneratedColumn<String> salt = GeneratedColumn<String>(
    'salt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<UserRole, String> role =
      GeneratedColumn<String>(
        'role',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('viewer'),
      ).withConverter<UserRole>($StaffUsersTable.$converterrole);
  @override
  late final GeneratedColumnWithTypeConverter<UserStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('active'),
      ).withConverter<UserStatus>($StaffUsersTable.$converterstatus);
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
    name,
    email,
    phone,
    username,
    passwordHash,
    salt,
    role,
    status,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'staff_users';
  @override
  VerificationContext validateIntegrity(
    Insertable<StaffUser> instance, {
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
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('password_hash')) {
      context.handle(
        _passwordHashMeta,
        passwordHash.isAcceptableOrUnknown(
          data['password_hash']!,
          _passwordHashMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_passwordHashMeta);
    }
    if (data.containsKey('salt')) {
      context.handle(
        _saltMeta,
        salt.isAcceptableOrUnknown(data['salt']!, _saltMeta),
      );
    } else if (isInserting) {
      context.missing(_saltMeta);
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
  StaffUser map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StaffUser(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      passwordHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password_hash'],
      )!,
      salt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}salt'],
      )!,
      role: $StaffUsersTable.$converterrole.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}role'],
        )!,
      ),
      status: $StaffUsersTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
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
  $StaffUsersTable createAlias(String alias) {
    return $StaffUsersTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<UserRole, String, String> $converterrole =
      const EnumNameConverter<UserRole>(UserRole.values);
  static JsonTypeConverter2<UserStatus, String, String> $converterstatus =
      const EnumNameConverter<UserStatus>(UserStatus.values);
}

class StaffUser extends DataClass implements Insertable<StaffUser> {
  final int id;
  final String name;
  final String? email;
  final String? phone;
  final String username;
  final String passwordHash;
  final String salt;
  final UserRole role;
  final UserStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;
  const StaffUser({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    required this.username,
    required this.passwordHash,
    required this.salt,
    required this.role,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    map['username'] = Variable<String>(username);
    map['password_hash'] = Variable<String>(passwordHash);
    map['salt'] = Variable<String>(salt);
    {
      map['role'] = Variable<String>(
        $StaffUsersTable.$converterrole.toSql(role),
      );
    }
    {
      map['status'] = Variable<String>(
        $StaffUsersTable.$converterstatus.toSql(status),
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  StaffUsersCompanion toCompanion(bool nullToAbsent) {
    return StaffUsersCompanion(
      id: Value(id),
      name: Value(name),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      username: Value(username),
      passwordHash: Value(passwordHash),
      salt: Value(salt),
      role: Value(role),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory StaffUser.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StaffUser(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      email: serializer.fromJson<String?>(json['email']),
      phone: serializer.fromJson<String?>(json['phone']),
      username: serializer.fromJson<String>(json['username']),
      passwordHash: serializer.fromJson<String>(json['passwordHash']),
      salt: serializer.fromJson<String>(json['salt']),
      role: $StaffUsersTable.$converterrole.fromJson(
        serializer.fromJson<String>(json['role']),
      ),
      status: $StaffUsersTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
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
      'name': serializer.toJson<String>(name),
      'email': serializer.toJson<String?>(email),
      'phone': serializer.toJson<String?>(phone),
      'username': serializer.toJson<String>(username),
      'passwordHash': serializer.toJson<String>(passwordHash),
      'salt': serializer.toJson<String>(salt),
      'role': serializer.toJson<String>(
        $StaffUsersTable.$converterrole.toJson(role),
      ),
      'status': serializer.toJson<String>(
        $StaffUsersTable.$converterstatus.toJson(status),
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  StaffUser copyWith({
    int? id,
    String? name,
    Value<String?> email = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    String? username,
    String? passwordHash,
    String? salt,
    UserRole? role,
    UserStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => StaffUser(
    id: id ?? this.id,
    name: name ?? this.name,
    email: email.present ? email.value : this.email,
    phone: phone.present ? phone.value : this.phone,
    username: username ?? this.username,
    passwordHash: passwordHash ?? this.passwordHash,
    salt: salt ?? this.salt,
    role: role ?? this.role,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  StaffUser copyWithCompanion(StaffUsersCompanion data) {
    return StaffUser(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      email: data.email.present ? data.email.value : this.email,
      phone: data.phone.present ? data.phone.value : this.phone,
      username: data.username.present ? data.username.value : this.username,
      passwordHash: data.passwordHash.present
          ? data.passwordHash.value
          : this.passwordHash,
      salt: data.salt.present ? data.salt.value : this.salt,
      role: data.role.present ? data.role.value : this.role,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StaffUser(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('username: $username, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('salt: $salt, ')
          ..write('role: $role, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    email,
    phone,
    username,
    passwordHash,
    salt,
    role,
    status,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StaffUser &&
          other.id == this.id &&
          other.name == this.name &&
          other.email == this.email &&
          other.phone == this.phone &&
          other.username == this.username &&
          other.passwordHash == this.passwordHash &&
          other.salt == this.salt &&
          other.role == this.role &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class StaffUsersCompanion extends UpdateCompanion<StaffUser> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> email;
  final Value<String?> phone;
  final Value<String> username;
  final Value<String> passwordHash;
  final Value<String> salt;
  final Value<UserRole> role;
  final Value<UserStatus> status;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const StaffUsersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    this.username = const Value.absent(),
    this.passwordHash = const Value.absent(),
    this.salt = const Value.absent(),
    this.role = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  StaffUsersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    required String username,
    required String passwordHash,
    required String salt,
    this.role = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name),
       username = Value(username),
       passwordHash = Value(passwordHash),
       salt = Value(salt);
  static Insertable<StaffUser> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? email,
    Expression<String>? phone,
    Expression<String>? username,
    Expression<String>? passwordHash,
    Expression<String>? salt,
    Expression<String>? role,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      if (username != null) 'username': username,
      if (passwordHash != null) 'password_hash': passwordHash,
      if (salt != null) 'salt': salt,
      if (role != null) 'role': role,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  StaffUsersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? email,
    Value<String?>? phone,
    Value<String>? username,
    Value<String>? passwordHash,
    Value<String>? salt,
    Value<UserRole>? role,
    Value<UserStatus>? status,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return StaffUsersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      username: username ?? this.username,
      passwordHash: passwordHash ?? this.passwordHash,
      salt: salt ?? this.salt,
      role: role ?? this.role,
      status: status ?? this.status,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (passwordHash.present) {
      map['password_hash'] = Variable<String>(passwordHash.value);
    }
    if (salt.present) {
      map['salt'] = Variable<String>(salt.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(
        $StaffUsersTable.$converterrole.toSql(role.value),
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $StaffUsersTable.$converterstatus.toSql(status.value),
      );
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
    return (StringBuffer('StaffUsersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('username: $username, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('salt: $salt, ')
          ..write('role: $role, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $StudentDocumentsTable extends StudentDocuments
    with TableInfo<$StudentDocumentsTable, StudentDocument> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentDocumentsTable(this.attachedDatabase, [this._alias]);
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
  );
  @override
  late final GeneratedColumnWithTypeConverter<DocumentType, String>
  documentType = GeneratedColumn<String>(
    'document_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<DocumentType>($StudentDocumentsTable.$converterdocumentType);
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    studentId,
    documentType,
    fileName,
    filePath,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'student_documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudentDocument> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudentDocument map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentDocument(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_id'],
      )!,
      documentType: $StudentDocumentsTable.$converterdocumentType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}document_type'],
        )!,
      ),
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $StudentDocumentsTable createAlias(String alias) {
    return $StudentDocumentsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<DocumentType, String, String>
  $converterdocumentType = const EnumNameConverter<DocumentType>(
    DocumentType.values,
  );
}

class StudentDocument extends DataClass implements Insertable<StudentDocument> {
  final int id;
  final String studentId;
  final DocumentType documentType;
  final String fileName;
  final String filePath;
  final String? notes;
  final DateTime createdAt;
  const StudentDocument({
    required this.id,
    required this.studentId,
    required this.documentType,
    required this.fileName,
    required this.filePath,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['student_id'] = Variable<String>(studentId);
    {
      map['document_type'] = Variable<String>(
        $StudentDocumentsTable.$converterdocumentType.toSql(documentType),
      );
    }
    map['file_name'] = Variable<String>(fileName);
    map['file_path'] = Variable<String>(filePath);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  StudentDocumentsCompanion toCompanion(bool nullToAbsent) {
    return StudentDocumentsCompanion(
      id: Value(id),
      studentId: Value(studentId),
      documentType: Value(documentType),
      fileName: Value(fileName),
      filePath: Value(filePath),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory StudentDocument.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentDocument(
      id: serializer.fromJson<int>(json['id']),
      studentId: serializer.fromJson<String>(json['studentId']),
      documentType: $StudentDocumentsTable.$converterdocumentType.fromJson(
        serializer.fromJson<String>(json['documentType']),
      ),
      fileName: serializer.fromJson<String>(json['fileName']),
      filePath: serializer.fromJson<String>(json['filePath']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'studentId': serializer.toJson<String>(studentId),
      'documentType': serializer.toJson<String>(
        $StudentDocumentsTable.$converterdocumentType.toJson(documentType),
      ),
      'fileName': serializer.toJson<String>(fileName),
      'filePath': serializer.toJson<String>(filePath),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  StudentDocument copyWith({
    int? id,
    String? studentId,
    DocumentType? documentType,
    String? fileName,
    String? filePath,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => StudentDocument(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    documentType: documentType ?? this.documentType,
    fileName: fileName ?? this.fileName,
    filePath: filePath ?? this.filePath,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  StudentDocument copyWithCompanion(StudentDocumentsCompanion data) {
    return StudentDocument(
      id: data.id.present ? data.id.value : this.id,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      documentType: data.documentType.present
          ? data.documentType.value
          : this.documentType,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudentDocument(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('documentType: $documentType, ')
          ..write('fileName: $fileName, ')
          ..write('filePath: $filePath, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    studentId,
    documentType,
    fileName,
    filePath,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentDocument &&
          other.id == this.id &&
          other.studentId == this.studentId &&
          other.documentType == this.documentType &&
          other.fileName == this.fileName &&
          other.filePath == this.filePath &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class StudentDocumentsCompanion extends UpdateCompanion<StudentDocument> {
  final Value<int> id;
  final Value<String> studentId;
  final Value<DocumentType> documentType;
  final Value<String> fileName;
  final Value<String> filePath;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const StudentDocumentsCompanion({
    this.id = const Value.absent(),
    this.studentId = const Value.absent(),
    this.documentType = const Value.absent(),
    this.fileName = const Value.absent(),
    this.filePath = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  StudentDocumentsCompanion.insert({
    this.id = const Value.absent(),
    required String studentId,
    required DocumentType documentType,
    required String fileName,
    required String filePath,
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : studentId = Value(studentId),
       documentType = Value(documentType),
       fileName = Value(fileName),
       filePath = Value(filePath);
  static Insertable<StudentDocument> custom({
    Expression<int>? id,
    Expression<String>? studentId,
    Expression<String>? documentType,
    Expression<String>? fileName,
    Expression<String>? filePath,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentId != null) 'student_id': studentId,
      if (documentType != null) 'document_type': documentType,
      if (fileName != null) 'file_name': fileName,
      if (filePath != null) 'file_path': filePath,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  StudentDocumentsCompanion copyWith({
    Value<int>? id,
    Value<String>? studentId,
    Value<DocumentType>? documentType,
    Value<String>? fileName,
    Value<String>? filePath,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
  }) {
    return StudentDocumentsCompanion(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      documentType: documentType ?? this.documentType,
      fileName: fileName ?? this.fileName,
      filePath: filePath ?? this.filePath,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (documentType.present) {
      map['document_type'] = Variable<String>(
        $StudentDocumentsTable.$converterdocumentType.toSql(documentType.value),
      );
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentDocumentsCompanion(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('documentType: $documentType, ')
          ..write('fileName: $fileName, ')
          ..write('filePath: $filePath, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ComplaintsTable extends Complaints
    with TableInfo<$ComplaintsTable, Complaint> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ComplaintsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _complaintIdMeta = const VerificationMeta(
    'complaintId',
  );
  @override
  late final GeneratedColumn<String> complaintId = GeneratedColumn<String>(
    'complaint_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<String> studentId = GeneratedColumn<String>(
    'student_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roomNoMeta = const VerificationMeta('roomNo');
  @override
  late final GeneratedColumn<String> roomNo = GeneratedColumn<String>(
    'room_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  @override
  late final GeneratedColumnWithTypeConverter<ComplaintPriority, String>
  priority = GeneratedColumn<String>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('medium'),
  ).withConverter<ComplaintPriority>($ComplaintsTable.$converterpriority);
  @override
  late final GeneratedColumnWithTypeConverter<ComplaintStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('open'),
      ).withConverter<ComplaintStatus>($ComplaintsTable.$converterstatus);
  static const VerificationMeta _assignedToMeta = const VerificationMeta(
    'assignedTo',
  );
  @override
  late final GeneratedColumn<String> assignedTo = GeneratedColumn<String>(
    'assigned_to',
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
  static const VerificationMeta _resolvedAtMeta = const VerificationMeta(
    'resolvedAt',
  );
  @override
  late final GeneratedColumn<DateTime> resolvedAt = GeneratedColumn<DateTime>(
    'resolved_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    complaintId,
    studentId,
    roomNo,
    title,
    description,
    priority,
    status,
    assignedTo,
    createdAt,
    resolvedAt,
    remarks,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'complaints';
  @override
  VerificationContext validateIntegrity(
    Insertable<Complaint> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('complaint_id')) {
      context.handle(
        _complaintIdMeta,
        complaintId.isAcceptableOrUnknown(
          data['complaint_id']!,
          _complaintIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_complaintIdMeta);
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    }
    if (data.containsKey('room_no')) {
      context.handle(
        _roomNoMeta,
        roomNo.isAcceptableOrUnknown(data['room_no']!, _roomNoMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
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
    if (data.containsKey('assigned_to')) {
      context.handle(
        _assignedToMeta,
        assignedTo.isAcceptableOrUnknown(data['assigned_to']!, _assignedToMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('resolved_at')) {
      context.handle(
        _resolvedAtMeta,
        resolvedAt.isAcceptableOrUnknown(data['resolved_at']!, _resolvedAtMeta),
      );
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Complaint map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Complaint(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      complaintId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}complaint_id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_id'],
      ),
      roomNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_no'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      priority: $ComplaintsTable.$converterpriority.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}priority'],
        )!,
      ),
      status: $ComplaintsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      assignedTo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}assigned_to'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      resolvedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}resolved_at'],
      ),
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
      ),
    );
  }

  @override
  $ComplaintsTable createAlias(String alias) {
    return $ComplaintsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ComplaintPriority, String, String>
  $converterpriority = const EnumNameConverter<ComplaintPriority>(
    ComplaintPriority.values,
  );
  static JsonTypeConverter2<ComplaintStatus, String, String> $converterstatus =
      const EnumNameConverter<ComplaintStatus>(ComplaintStatus.values);
}

class Complaint extends DataClass implements Insertable<Complaint> {
  final int id;
  final String complaintId;
  final String? studentId;
  final String? roomNo;
  final String title;
  final String? description;
  final ComplaintPriority priority;
  final ComplaintStatus status;
  final String? assignedTo;
  final DateTime createdAt;
  final DateTime? resolvedAt;
  final String? remarks;
  const Complaint({
    required this.id,
    required this.complaintId,
    this.studentId,
    this.roomNo,
    required this.title,
    this.description,
    required this.priority,
    required this.status,
    this.assignedTo,
    required this.createdAt,
    this.resolvedAt,
    this.remarks,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['complaint_id'] = Variable<String>(complaintId);
    if (!nullToAbsent || studentId != null) {
      map['student_id'] = Variable<String>(studentId);
    }
    if (!nullToAbsent || roomNo != null) {
      map['room_no'] = Variable<String>(roomNo);
    }
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    {
      map['priority'] = Variable<String>(
        $ComplaintsTable.$converterpriority.toSql(priority),
      );
    }
    {
      map['status'] = Variable<String>(
        $ComplaintsTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || assignedTo != null) {
      map['assigned_to'] = Variable<String>(assignedTo);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || resolvedAt != null) {
      map['resolved_at'] = Variable<DateTime>(resolvedAt);
    }
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    return map;
  }

  ComplaintsCompanion toCompanion(bool nullToAbsent) {
    return ComplaintsCompanion(
      id: Value(id),
      complaintId: Value(complaintId),
      studentId: studentId == null && nullToAbsent
          ? const Value.absent()
          : Value(studentId),
      roomNo: roomNo == null && nullToAbsent
          ? const Value.absent()
          : Value(roomNo),
      title: Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      priority: Value(priority),
      status: Value(status),
      assignedTo: assignedTo == null && nullToAbsent
          ? const Value.absent()
          : Value(assignedTo),
      createdAt: Value(createdAt),
      resolvedAt: resolvedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(resolvedAt),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
    );
  }

  factory Complaint.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Complaint(
      id: serializer.fromJson<int>(json['id']),
      complaintId: serializer.fromJson<String>(json['complaintId']),
      studentId: serializer.fromJson<String?>(json['studentId']),
      roomNo: serializer.fromJson<String?>(json['roomNo']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
      priority: $ComplaintsTable.$converterpriority.fromJson(
        serializer.fromJson<String>(json['priority']),
      ),
      status: $ComplaintsTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      assignedTo: serializer.fromJson<String?>(json['assignedTo']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      resolvedAt: serializer.fromJson<DateTime?>(json['resolvedAt']),
      remarks: serializer.fromJson<String?>(json['remarks']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'complaintId': serializer.toJson<String>(complaintId),
      'studentId': serializer.toJson<String?>(studentId),
      'roomNo': serializer.toJson<String?>(roomNo),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String?>(description),
      'priority': serializer.toJson<String>(
        $ComplaintsTable.$converterpriority.toJson(priority),
      ),
      'status': serializer.toJson<String>(
        $ComplaintsTable.$converterstatus.toJson(status),
      ),
      'assignedTo': serializer.toJson<String?>(assignedTo),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'resolvedAt': serializer.toJson<DateTime?>(resolvedAt),
      'remarks': serializer.toJson<String?>(remarks),
    };
  }

  Complaint copyWith({
    int? id,
    String? complaintId,
    Value<String?> studentId = const Value.absent(),
    Value<String?> roomNo = const Value.absent(),
    String? title,
    Value<String?> description = const Value.absent(),
    ComplaintPriority? priority,
    ComplaintStatus? status,
    Value<String?> assignedTo = const Value.absent(),
    DateTime? createdAt,
    Value<DateTime?> resolvedAt = const Value.absent(),
    Value<String?> remarks = const Value.absent(),
  }) => Complaint(
    id: id ?? this.id,
    complaintId: complaintId ?? this.complaintId,
    studentId: studentId.present ? studentId.value : this.studentId,
    roomNo: roomNo.present ? roomNo.value : this.roomNo,
    title: title ?? this.title,
    description: description.present ? description.value : this.description,
    priority: priority ?? this.priority,
    status: status ?? this.status,
    assignedTo: assignedTo.present ? assignedTo.value : this.assignedTo,
    createdAt: createdAt ?? this.createdAt,
    resolvedAt: resolvedAt.present ? resolvedAt.value : this.resolvedAt,
    remarks: remarks.present ? remarks.value : this.remarks,
  );
  Complaint copyWithCompanion(ComplaintsCompanion data) {
    return Complaint(
      id: data.id.present ? data.id.value : this.id,
      complaintId: data.complaintId.present
          ? data.complaintId.value
          : this.complaintId,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      roomNo: data.roomNo.present ? data.roomNo.value : this.roomNo,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      priority: data.priority.present ? data.priority.value : this.priority,
      status: data.status.present ? data.status.value : this.status,
      assignedTo: data.assignedTo.present
          ? data.assignedTo.value
          : this.assignedTo,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      resolvedAt: data.resolvedAt.present
          ? data.resolvedAt.value
          : this.resolvedAt,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Complaint(')
          ..write('id: $id, ')
          ..write('complaintId: $complaintId, ')
          ..write('studentId: $studentId, ')
          ..write('roomNo: $roomNo, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('priority: $priority, ')
          ..write('status: $status, ')
          ..write('assignedTo: $assignedTo, ')
          ..write('createdAt: $createdAt, ')
          ..write('resolvedAt: $resolvedAt, ')
          ..write('remarks: $remarks')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    complaintId,
    studentId,
    roomNo,
    title,
    description,
    priority,
    status,
    assignedTo,
    createdAt,
    resolvedAt,
    remarks,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Complaint &&
          other.id == this.id &&
          other.complaintId == this.complaintId &&
          other.studentId == this.studentId &&
          other.roomNo == this.roomNo &&
          other.title == this.title &&
          other.description == this.description &&
          other.priority == this.priority &&
          other.status == this.status &&
          other.assignedTo == this.assignedTo &&
          other.createdAt == this.createdAt &&
          other.resolvedAt == this.resolvedAt &&
          other.remarks == this.remarks);
}

class ComplaintsCompanion extends UpdateCompanion<Complaint> {
  final Value<int> id;
  final Value<String> complaintId;
  final Value<String?> studentId;
  final Value<String?> roomNo;
  final Value<String> title;
  final Value<String?> description;
  final Value<ComplaintPriority> priority;
  final Value<ComplaintStatus> status;
  final Value<String?> assignedTo;
  final Value<DateTime> createdAt;
  final Value<DateTime?> resolvedAt;
  final Value<String?> remarks;
  const ComplaintsCompanion({
    this.id = const Value.absent(),
    this.complaintId = const Value.absent(),
    this.studentId = const Value.absent(),
    this.roomNo = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.priority = const Value.absent(),
    this.status = const Value.absent(),
    this.assignedTo = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.resolvedAt = const Value.absent(),
    this.remarks = const Value.absent(),
  });
  ComplaintsCompanion.insert({
    this.id = const Value.absent(),
    required String complaintId,
    this.studentId = const Value.absent(),
    this.roomNo = const Value.absent(),
    required String title,
    this.description = const Value.absent(),
    this.priority = const Value.absent(),
    this.status = const Value.absent(),
    this.assignedTo = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.resolvedAt = const Value.absent(),
    this.remarks = const Value.absent(),
  }) : complaintId = Value(complaintId),
       title = Value(title);
  static Insertable<Complaint> custom({
    Expression<int>? id,
    Expression<String>? complaintId,
    Expression<String>? studentId,
    Expression<String>? roomNo,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? priority,
    Expression<String>? status,
    Expression<String>? assignedTo,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? resolvedAt,
    Expression<String>? remarks,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (complaintId != null) 'complaint_id': complaintId,
      if (studentId != null) 'student_id': studentId,
      if (roomNo != null) 'room_no': roomNo,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (priority != null) 'priority': priority,
      if (status != null) 'status': status,
      if (assignedTo != null) 'assigned_to': assignedTo,
      if (createdAt != null) 'created_at': createdAt,
      if (resolvedAt != null) 'resolved_at': resolvedAt,
      if (remarks != null) 'remarks': remarks,
    });
  }

  ComplaintsCompanion copyWith({
    Value<int>? id,
    Value<String>? complaintId,
    Value<String?>? studentId,
    Value<String?>? roomNo,
    Value<String>? title,
    Value<String?>? description,
    Value<ComplaintPriority>? priority,
    Value<ComplaintStatus>? status,
    Value<String?>? assignedTo,
    Value<DateTime>? createdAt,
    Value<DateTime?>? resolvedAt,
    Value<String?>? remarks,
  }) {
    return ComplaintsCompanion(
      id: id ?? this.id,
      complaintId: complaintId ?? this.complaintId,
      studentId: studentId ?? this.studentId,
      roomNo: roomNo ?? this.roomNo,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      assignedTo: assignedTo ?? this.assignedTo,
      createdAt: createdAt ?? this.createdAt,
      resolvedAt: resolvedAt ?? this.resolvedAt,
      remarks: remarks ?? this.remarks,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (complaintId.present) {
      map['complaint_id'] = Variable<String>(complaintId.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (roomNo.present) {
      map['room_no'] = Variable<String>(roomNo.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(
        $ComplaintsTable.$converterpriority.toSql(priority.value),
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $ComplaintsTable.$converterstatus.toSql(status.value),
      );
    }
    if (assignedTo.present) {
      map['assigned_to'] = Variable<String>(assignedTo.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (resolvedAt.present) {
      map['resolved_at'] = Variable<DateTime>(resolvedAt.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ComplaintsCompanion(')
          ..write('id: $id, ')
          ..write('complaintId: $complaintId, ')
          ..write('studentId: $studentId, ')
          ..write('roomNo: $roomNo, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('priority: $priority, ')
          ..write('status: $status, ')
          ..write('assignedTo: $assignedTo, ')
          ..write('createdAt: $createdAt, ')
          ..write('resolvedAt: $resolvedAt, ')
          ..write('remarks: $remarks')
          ..write(')'))
        .toString();
  }
}

class $InventoryItemsTable extends InventoryItems
    with TableInfo<$InventoryItemsTable, InventoryItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoryItemsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  late final GeneratedColumnWithTypeConverter<AssetCondition, String>
  condition = GeneratedColumn<String>(
    'condition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('good'),
  ).withConverter<AssetCondition>($InventoryItemsTable.$convertercondition);
  static const VerificationMeta _assignedRoomNoMeta = const VerificationMeta(
    'assignedRoomNo',
  );
  @override
  late final GeneratedColumn<String> assignedRoomNo = GeneratedColumn<String>(
    'assigned_room_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _purchaseDateMeta = const VerificationMeta(
    'purchaseDate',
  );
  @override
  late final GeneratedColumn<DateTime> purchaseDate = GeneratedColumn<DateTime>(
    'purchase_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _purchasePriceMeta = const VerificationMeta(
    'purchasePrice',
  );
  @override
  late final GeneratedColumn<double> purchasePrice = GeneratedColumn<double>(
    'purchase_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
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
    itemId,
    itemName,
    category,
    quantity,
    condition,
    assignedRoomNo,
    purchaseDate,
    purchasePrice,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inventory_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<InventoryItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    }
    if (data.containsKey('assigned_room_no')) {
      context.handle(
        _assignedRoomNoMeta,
        assignedRoomNo.isAcceptableOrUnknown(
          data['assigned_room_no']!,
          _assignedRoomNoMeta,
        ),
      );
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
        _purchaseDateMeta,
        purchaseDate.isAcceptableOrUnknown(
          data['purchase_date']!,
          _purchaseDateMeta,
        ),
      );
    }
    if (data.containsKey('purchase_price')) {
      context.handle(
        _purchasePriceMeta,
        purchasePrice.isAcceptableOrUnknown(
          data['purchase_price']!,
          _purchasePriceMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
  InventoryItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      condition: $InventoryItemsTable.$convertercondition.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}condition'],
        )!,
      ),
      assignedRoomNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}assigned_room_no'],
      ),
      purchaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}purchase_date'],
      ),
      purchasePrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}purchase_price'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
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
  $InventoryItemsTable createAlias(String alias) {
    return $InventoryItemsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<AssetCondition, String, String>
  $convertercondition = const EnumNameConverter<AssetCondition>(
    AssetCondition.values,
  );
}

class InventoryItem extends DataClass implements Insertable<InventoryItem> {
  final int id;
  final String itemId;
  final String itemName;
  final String category;
  final int quantity;
  final AssetCondition condition;
  final String? assignedRoomNo;
  final DateTime? purchaseDate;
  final double? purchasePrice;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const InventoryItem({
    required this.id,
    required this.itemId,
    required this.itemName,
    required this.category,
    required this.quantity,
    required this.condition,
    this.assignedRoomNo,
    this.purchaseDate,
    this.purchasePrice,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['category'] = Variable<String>(category);
    map['quantity'] = Variable<int>(quantity);
    {
      map['condition'] = Variable<String>(
        $InventoryItemsTable.$convertercondition.toSql(condition),
      );
    }
    if (!nullToAbsent || assignedRoomNo != null) {
      map['assigned_room_no'] = Variable<String>(assignedRoomNo);
    }
    if (!nullToAbsent || purchaseDate != null) {
      map['purchase_date'] = Variable<DateTime>(purchaseDate);
    }
    if (!nullToAbsent || purchasePrice != null) {
      map['purchase_price'] = Variable<double>(purchasePrice);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  InventoryItemsCompanion toCompanion(bool nullToAbsent) {
    return InventoryItemsCompanion(
      id: Value(id),
      itemId: Value(itemId),
      itemName: Value(itemName),
      category: Value(category),
      quantity: Value(quantity),
      condition: Value(condition),
      assignedRoomNo: assignedRoomNo == null && nullToAbsent
          ? const Value.absent()
          : Value(assignedRoomNo),
      purchaseDate: purchaseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(purchaseDate),
      purchasePrice: purchasePrice == null && nullToAbsent
          ? const Value.absent()
          : Value(purchasePrice),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory InventoryItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryItem(
      id: serializer.fromJson<int>(json['id']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      category: serializer.fromJson<String>(json['category']),
      quantity: serializer.fromJson<int>(json['quantity']),
      condition: $InventoryItemsTable.$convertercondition.fromJson(
        serializer.fromJson<String>(json['condition']),
      ),
      assignedRoomNo: serializer.fromJson<String?>(json['assignedRoomNo']),
      purchaseDate: serializer.fromJson<DateTime?>(json['purchaseDate']),
      purchasePrice: serializer.fromJson<double?>(json['purchasePrice']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'category': serializer.toJson<String>(category),
      'quantity': serializer.toJson<int>(quantity),
      'condition': serializer.toJson<String>(
        $InventoryItemsTable.$convertercondition.toJson(condition),
      ),
      'assignedRoomNo': serializer.toJson<String?>(assignedRoomNo),
      'purchaseDate': serializer.toJson<DateTime?>(purchaseDate),
      'purchasePrice': serializer.toJson<double?>(purchasePrice),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  InventoryItem copyWith({
    int? id,
    String? itemId,
    String? itemName,
    String? category,
    int? quantity,
    AssetCondition? condition,
    Value<String?> assignedRoomNo = const Value.absent(),
    Value<DateTime?> purchaseDate = const Value.absent(),
    Value<double?> purchasePrice = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => InventoryItem(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    category: category ?? this.category,
    quantity: quantity ?? this.quantity,
    condition: condition ?? this.condition,
    assignedRoomNo: assignedRoomNo.present
        ? assignedRoomNo.value
        : this.assignedRoomNo,
    purchaseDate: purchaseDate.present ? purchaseDate.value : this.purchaseDate,
    purchasePrice: purchasePrice.present
        ? purchasePrice.value
        : this.purchasePrice,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  InventoryItem copyWithCompanion(InventoryItemsCompanion data) {
    return InventoryItem(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      category: data.category.present ? data.category.value : this.category,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      condition: data.condition.present ? data.condition.value : this.condition,
      assignedRoomNo: data.assignedRoomNo.present
          ? data.assignedRoomNo.value
          : this.assignedRoomNo,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      purchasePrice: data.purchasePrice.present
          ? data.purchasePrice.value
          : this.purchasePrice,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryItem(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('category: $category, ')
          ..write('quantity: $quantity, ')
          ..write('condition: $condition, ')
          ..write('assignedRoomNo: $assignedRoomNo, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    itemId,
    itemName,
    category,
    quantity,
    condition,
    assignedRoomNo,
    purchaseDate,
    purchasePrice,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryItem &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.category == this.category &&
          other.quantity == this.quantity &&
          other.condition == this.condition &&
          other.assignedRoomNo == this.assignedRoomNo &&
          other.purchaseDate == this.purchaseDate &&
          other.purchasePrice == this.purchasePrice &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class InventoryItemsCompanion extends UpdateCompanion<InventoryItem> {
  final Value<int> id;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<String> category;
  final Value<int> quantity;
  final Value<AssetCondition> condition;
  final Value<String?> assignedRoomNo;
  final Value<DateTime?> purchaseDate;
  final Value<double?> purchasePrice;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const InventoryItemsCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.category = const Value.absent(),
    this.quantity = const Value.absent(),
    this.condition = const Value.absent(),
    this.assignedRoomNo = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.purchasePrice = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  InventoryItemsCompanion.insert({
    this.id = const Value.absent(),
    required String itemId,
    required String itemName,
    required String category,
    this.quantity = const Value.absent(),
    this.condition = const Value.absent(),
    this.assignedRoomNo = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.purchasePrice = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : itemId = Value(itemId),
       itemName = Value(itemName),
       category = Value(category);
  static Insertable<InventoryItem> custom({
    Expression<int>? id,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<String>? category,
    Expression<int>? quantity,
    Expression<String>? condition,
    Expression<String>? assignedRoomNo,
    Expression<DateTime>? purchaseDate,
    Expression<double>? purchasePrice,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (category != null) 'category': category,
      if (quantity != null) 'quantity': quantity,
      if (condition != null) 'condition': condition,
      if (assignedRoomNo != null) 'assigned_room_no': assignedRoomNo,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (purchasePrice != null) 'purchase_price': purchasePrice,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  InventoryItemsCompanion copyWith({
    Value<int>? id,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<String>? category,
    Value<int>? quantity,
    Value<AssetCondition>? condition,
    Value<String?>? assignedRoomNo,
    Value<DateTime?>? purchaseDate,
    Value<double?>? purchasePrice,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return InventoryItemsCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity,
      condition: condition ?? this.condition,
      assignedRoomNo: assignedRoomNo ?? this.assignedRoomNo,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      notes: notes ?? this.notes,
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
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(
        $InventoryItemsTable.$convertercondition.toSql(condition.value),
      );
    }
    if (assignedRoomNo.present) {
      map['assigned_room_no'] = Variable<String>(assignedRoomNo.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<DateTime>(purchaseDate.value);
    }
    if (purchasePrice.present) {
      map['purchase_price'] = Variable<double>(purchasePrice.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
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
    return (StringBuffer('InventoryItemsCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('category: $category, ')
          ..write('quantity: $quantity, ')
          ..write('condition: $condition, ')
          ..write('assignedRoomNo: $assignedRoomNo, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $VisitorLogsTable extends VisitorLogs
    with TableInfo<$VisitorLogsTable, VisitorLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VisitorLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _visitorNameMeta = const VerificationMeta(
    'visitorName',
  );
  @override
  late final GeneratedColumn<String> visitorName = GeneratedColumn<String>(
    'visitor_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _visitorContactMeta = const VerificationMeta(
    'visitorContact',
  );
  @override
  late final GeneratedColumn<String> visitorContact = GeneratedColumn<String>(
    'visitor_contact',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _studentIdMeta = const VerificationMeta(
    'studentId',
  );
  @override
  late final GeneratedColumn<String> studentId = GeneratedColumn<String>(
    'student_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _purposeMeta = const VerificationMeta(
    'purpose',
  );
  @override
  late final GeneratedColumn<String> purpose = GeneratedColumn<String>(
    'purpose',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _checkInTimeMeta = const VerificationMeta(
    'checkInTime',
  );
  @override
  late final GeneratedColumn<DateTime> checkInTime = GeneratedColumn<DateTime>(
    'check_in_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _checkOutTimeMeta = const VerificationMeta(
    'checkOutTime',
  );
  @override
  late final GeneratedColumn<DateTime> checkOutTime = GeneratedColumn<DateTime>(
    'check_out_time',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    visitorName,
    visitorContact,
    studentId,
    purpose,
    checkInTime,
    checkOutTime,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'visitor_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<VisitorLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('visitor_name')) {
      context.handle(
        _visitorNameMeta,
        visitorName.isAcceptableOrUnknown(
          data['visitor_name']!,
          _visitorNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_visitorNameMeta);
    }
    if (data.containsKey('visitor_contact')) {
      context.handle(
        _visitorContactMeta,
        visitorContact.isAcceptableOrUnknown(
          data['visitor_contact']!,
          _visitorContactMeta,
        ),
      );
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    }
    if (data.containsKey('purpose')) {
      context.handle(
        _purposeMeta,
        purpose.isAcceptableOrUnknown(data['purpose']!, _purposeMeta),
      );
    }
    if (data.containsKey('check_in_time')) {
      context.handle(
        _checkInTimeMeta,
        checkInTime.isAcceptableOrUnknown(
          data['check_in_time']!,
          _checkInTimeMeta,
        ),
      );
    }
    if (data.containsKey('check_out_time')) {
      context.handle(
        _checkOutTimeMeta,
        checkOutTime.isAcceptableOrUnknown(
          data['check_out_time']!,
          _checkOutTimeMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VisitorLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VisitorLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      visitorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}visitor_name'],
      )!,
      visitorContact: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}visitor_contact'],
      ),
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_id'],
      ),
      purpose: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purpose'],
      ),
      checkInTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}check_in_time'],
      )!,
      checkOutTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}check_out_time'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $VisitorLogsTable createAlias(String alias) {
    return $VisitorLogsTable(attachedDatabase, alias);
  }
}

class VisitorLog extends DataClass implements Insertable<VisitorLog> {
  final int id;
  final String visitorName;
  final String? visitorContact;
  final String? studentId;
  final String? purpose;
  final DateTime checkInTime;
  final DateTime? checkOutTime;
  final String? notes;
  final DateTime createdAt;
  const VisitorLog({
    required this.id,
    required this.visitorName,
    this.visitorContact,
    this.studentId,
    this.purpose,
    required this.checkInTime,
    this.checkOutTime,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['visitor_name'] = Variable<String>(visitorName);
    if (!nullToAbsent || visitorContact != null) {
      map['visitor_contact'] = Variable<String>(visitorContact);
    }
    if (!nullToAbsent || studentId != null) {
      map['student_id'] = Variable<String>(studentId);
    }
    if (!nullToAbsent || purpose != null) {
      map['purpose'] = Variable<String>(purpose);
    }
    map['check_in_time'] = Variable<DateTime>(checkInTime);
    if (!nullToAbsent || checkOutTime != null) {
      map['check_out_time'] = Variable<DateTime>(checkOutTime);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  VisitorLogsCompanion toCompanion(bool nullToAbsent) {
    return VisitorLogsCompanion(
      id: Value(id),
      visitorName: Value(visitorName),
      visitorContact: visitorContact == null && nullToAbsent
          ? const Value.absent()
          : Value(visitorContact),
      studentId: studentId == null && nullToAbsent
          ? const Value.absent()
          : Value(studentId),
      purpose: purpose == null && nullToAbsent
          ? const Value.absent()
          : Value(purpose),
      checkInTime: Value(checkInTime),
      checkOutTime: checkOutTime == null && nullToAbsent
          ? const Value.absent()
          : Value(checkOutTime),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory VisitorLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VisitorLog(
      id: serializer.fromJson<int>(json['id']),
      visitorName: serializer.fromJson<String>(json['visitorName']),
      visitorContact: serializer.fromJson<String?>(json['visitorContact']),
      studentId: serializer.fromJson<String?>(json['studentId']),
      purpose: serializer.fromJson<String?>(json['purpose']),
      checkInTime: serializer.fromJson<DateTime>(json['checkInTime']),
      checkOutTime: serializer.fromJson<DateTime?>(json['checkOutTime']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'visitorName': serializer.toJson<String>(visitorName),
      'visitorContact': serializer.toJson<String?>(visitorContact),
      'studentId': serializer.toJson<String?>(studentId),
      'purpose': serializer.toJson<String?>(purpose),
      'checkInTime': serializer.toJson<DateTime>(checkInTime),
      'checkOutTime': serializer.toJson<DateTime?>(checkOutTime),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  VisitorLog copyWith({
    int? id,
    String? visitorName,
    Value<String?> visitorContact = const Value.absent(),
    Value<String?> studentId = const Value.absent(),
    Value<String?> purpose = const Value.absent(),
    DateTime? checkInTime,
    Value<DateTime?> checkOutTime = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => VisitorLog(
    id: id ?? this.id,
    visitorName: visitorName ?? this.visitorName,
    visitorContact: visitorContact.present
        ? visitorContact.value
        : this.visitorContact,
    studentId: studentId.present ? studentId.value : this.studentId,
    purpose: purpose.present ? purpose.value : this.purpose,
    checkInTime: checkInTime ?? this.checkInTime,
    checkOutTime: checkOutTime.present ? checkOutTime.value : this.checkOutTime,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  VisitorLog copyWithCompanion(VisitorLogsCompanion data) {
    return VisitorLog(
      id: data.id.present ? data.id.value : this.id,
      visitorName: data.visitorName.present
          ? data.visitorName.value
          : this.visitorName,
      visitorContact: data.visitorContact.present
          ? data.visitorContact.value
          : this.visitorContact,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      purpose: data.purpose.present ? data.purpose.value : this.purpose,
      checkInTime: data.checkInTime.present
          ? data.checkInTime.value
          : this.checkInTime,
      checkOutTime: data.checkOutTime.present
          ? data.checkOutTime.value
          : this.checkOutTime,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VisitorLog(')
          ..write('id: $id, ')
          ..write('visitorName: $visitorName, ')
          ..write('visitorContact: $visitorContact, ')
          ..write('studentId: $studentId, ')
          ..write('purpose: $purpose, ')
          ..write('checkInTime: $checkInTime, ')
          ..write('checkOutTime: $checkOutTime, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    visitorName,
    visitorContact,
    studentId,
    purpose,
    checkInTime,
    checkOutTime,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VisitorLog &&
          other.id == this.id &&
          other.visitorName == this.visitorName &&
          other.visitorContact == this.visitorContact &&
          other.studentId == this.studentId &&
          other.purpose == this.purpose &&
          other.checkInTime == this.checkInTime &&
          other.checkOutTime == this.checkOutTime &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class VisitorLogsCompanion extends UpdateCompanion<VisitorLog> {
  final Value<int> id;
  final Value<String> visitorName;
  final Value<String?> visitorContact;
  final Value<String?> studentId;
  final Value<String?> purpose;
  final Value<DateTime> checkInTime;
  final Value<DateTime?> checkOutTime;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const VisitorLogsCompanion({
    this.id = const Value.absent(),
    this.visitorName = const Value.absent(),
    this.visitorContact = const Value.absent(),
    this.studentId = const Value.absent(),
    this.purpose = const Value.absent(),
    this.checkInTime = const Value.absent(),
    this.checkOutTime = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  VisitorLogsCompanion.insert({
    this.id = const Value.absent(),
    required String visitorName,
    this.visitorContact = const Value.absent(),
    this.studentId = const Value.absent(),
    this.purpose = const Value.absent(),
    this.checkInTime = const Value.absent(),
    this.checkOutTime = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : visitorName = Value(visitorName);
  static Insertable<VisitorLog> custom({
    Expression<int>? id,
    Expression<String>? visitorName,
    Expression<String>? visitorContact,
    Expression<String>? studentId,
    Expression<String>? purpose,
    Expression<DateTime>? checkInTime,
    Expression<DateTime>? checkOutTime,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (visitorName != null) 'visitor_name': visitorName,
      if (visitorContact != null) 'visitor_contact': visitorContact,
      if (studentId != null) 'student_id': studentId,
      if (purpose != null) 'purpose': purpose,
      if (checkInTime != null) 'check_in_time': checkInTime,
      if (checkOutTime != null) 'check_out_time': checkOutTime,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  VisitorLogsCompanion copyWith({
    Value<int>? id,
    Value<String>? visitorName,
    Value<String?>? visitorContact,
    Value<String?>? studentId,
    Value<String?>? purpose,
    Value<DateTime>? checkInTime,
    Value<DateTime?>? checkOutTime,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
  }) {
    return VisitorLogsCompanion(
      id: id ?? this.id,
      visitorName: visitorName ?? this.visitorName,
      visitorContact: visitorContact ?? this.visitorContact,
      studentId: studentId ?? this.studentId,
      purpose: purpose ?? this.purpose,
      checkInTime: checkInTime ?? this.checkInTime,
      checkOutTime: checkOutTime ?? this.checkOutTime,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (visitorName.present) {
      map['visitor_name'] = Variable<String>(visitorName.value);
    }
    if (visitorContact.present) {
      map['visitor_contact'] = Variable<String>(visitorContact.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (purpose.present) {
      map['purpose'] = Variable<String>(purpose.value);
    }
    if (checkInTime.present) {
      map['check_in_time'] = Variable<DateTime>(checkInTime.value);
    }
    if (checkOutTime.present) {
      map['check_out_time'] = Variable<DateTime>(checkOutTime.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VisitorLogsCompanion(')
          ..write('id: $id, ')
          ..write('visitorName: $visitorName, ')
          ..write('visitorContact: $visitorContact, ')
          ..write('studentId: $studentId, ')
          ..write('purpose: $purpose, ')
          ..write('checkInTime: $checkInTime, ')
          ..write('checkOutTime: $checkOutTime, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $LeaveLogsTable extends LeaveLogs
    with TableInfo<$LeaveLogsTable, LeaveLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LeaveLogsTable(this.attachedDatabase, [this._alias]);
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
  );
  static const VerificationMeta _leaveTypeMeta = const VerificationMeta(
    'leaveType',
  );
  @override
  late final GeneratedColumn<String> leaveType = GeneratedColumn<String>(
    'leave_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fromDateMeta = const VerificationMeta(
    'fromDate',
  );
  @override
  late final GeneratedColumn<DateTime> fromDate = GeneratedColumn<DateTime>(
    'from_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _toDateMeta = const VerificationMeta('toDate');
  @override
  late final GeneratedColumn<DateTime> toDate = GeneratedColumn<DateTime>(
    'to_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _approvedByMeta = const VerificationMeta(
    'approvedBy',
  );
  @override
  late final GeneratedColumn<String> approvedBy = GeneratedColumn<String>(
    'approved_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<LeaveStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('pending'),
      ).withConverter<LeaveStatus>($LeaveLogsTable.$converterstatus);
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    studentId,
    leaveType,
    fromDate,
    toDate,
    reason,
    approvedBy,
    status,
    remarks,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'leave_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<LeaveLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('student_id')) {
      context.handle(
        _studentIdMeta,
        studentId.isAcceptableOrUnknown(data['student_id']!, _studentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIdMeta);
    }
    if (data.containsKey('leave_type')) {
      context.handle(
        _leaveTypeMeta,
        leaveType.isAcceptableOrUnknown(data['leave_type']!, _leaveTypeMeta),
      );
    }
    if (data.containsKey('from_date')) {
      context.handle(
        _fromDateMeta,
        fromDate.isAcceptableOrUnknown(data['from_date']!, _fromDateMeta),
      );
    }
    if (data.containsKey('to_date')) {
      context.handle(
        _toDateMeta,
        toDate.isAcceptableOrUnknown(data['to_date']!, _toDateMeta),
      );
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    if (data.containsKey('approved_by')) {
      context.handle(
        _approvedByMeta,
        approvedBy.isAcceptableOrUnknown(data['approved_by']!, _approvedByMeta),
      );
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LeaveLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LeaveLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      studentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}student_id'],
      )!,
      leaveType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}leave_type'],
      ),
      fromDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}from_date'],
      ),
      toDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}to_date'],
      ),
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
      approvedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}approved_by'],
      ),
      status: $LeaveLogsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LeaveLogsTable createAlias(String alias) {
    return $LeaveLogsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<LeaveStatus, String, String> $converterstatus =
      const EnumNameConverter<LeaveStatus>(LeaveStatus.values);
}

class LeaveLog extends DataClass implements Insertable<LeaveLog> {
  final int id;
  final String studentId;
  final String? leaveType;
  final DateTime? fromDate;
  final DateTime? toDate;
  final String? reason;
  final String? approvedBy;
  final LeaveStatus status;
  final String? remarks;
  final DateTime createdAt;
  const LeaveLog({
    required this.id,
    required this.studentId,
    this.leaveType,
    this.fromDate,
    this.toDate,
    this.reason,
    this.approvedBy,
    required this.status,
    this.remarks,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['student_id'] = Variable<String>(studentId);
    if (!nullToAbsent || leaveType != null) {
      map['leave_type'] = Variable<String>(leaveType);
    }
    if (!nullToAbsent || fromDate != null) {
      map['from_date'] = Variable<DateTime>(fromDate);
    }
    if (!nullToAbsent || toDate != null) {
      map['to_date'] = Variable<DateTime>(toDate);
    }
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    if (!nullToAbsent || approvedBy != null) {
      map['approved_by'] = Variable<String>(approvedBy);
    }
    {
      map['status'] = Variable<String>(
        $LeaveLogsTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LeaveLogsCompanion toCompanion(bool nullToAbsent) {
    return LeaveLogsCompanion(
      id: Value(id),
      studentId: Value(studentId),
      leaveType: leaveType == null && nullToAbsent
          ? const Value.absent()
          : Value(leaveType),
      fromDate: fromDate == null && nullToAbsent
          ? const Value.absent()
          : Value(fromDate),
      toDate: toDate == null && nullToAbsent
          ? const Value.absent()
          : Value(toDate),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
      approvedBy: approvedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(approvedBy),
      status: Value(status),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
      createdAt: Value(createdAt),
    );
  }

  factory LeaveLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LeaveLog(
      id: serializer.fromJson<int>(json['id']),
      studentId: serializer.fromJson<String>(json['studentId']),
      leaveType: serializer.fromJson<String?>(json['leaveType']),
      fromDate: serializer.fromJson<DateTime?>(json['fromDate']),
      toDate: serializer.fromJson<DateTime?>(json['toDate']),
      reason: serializer.fromJson<String?>(json['reason']),
      approvedBy: serializer.fromJson<String?>(json['approvedBy']),
      status: $LeaveLogsTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      remarks: serializer.fromJson<String?>(json['remarks']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'studentId': serializer.toJson<String>(studentId),
      'leaveType': serializer.toJson<String?>(leaveType),
      'fromDate': serializer.toJson<DateTime?>(fromDate),
      'toDate': serializer.toJson<DateTime?>(toDate),
      'reason': serializer.toJson<String?>(reason),
      'approvedBy': serializer.toJson<String?>(approvedBy),
      'status': serializer.toJson<String>(
        $LeaveLogsTable.$converterstatus.toJson(status),
      ),
      'remarks': serializer.toJson<String?>(remarks),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  LeaveLog copyWith({
    int? id,
    String? studentId,
    Value<String?> leaveType = const Value.absent(),
    Value<DateTime?> fromDate = const Value.absent(),
    Value<DateTime?> toDate = const Value.absent(),
    Value<String?> reason = const Value.absent(),
    Value<String?> approvedBy = const Value.absent(),
    LeaveStatus? status,
    Value<String?> remarks = const Value.absent(),
    DateTime? createdAt,
  }) => LeaveLog(
    id: id ?? this.id,
    studentId: studentId ?? this.studentId,
    leaveType: leaveType.present ? leaveType.value : this.leaveType,
    fromDate: fromDate.present ? fromDate.value : this.fromDate,
    toDate: toDate.present ? toDate.value : this.toDate,
    reason: reason.present ? reason.value : this.reason,
    approvedBy: approvedBy.present ? approvedBy.value : this.approvedBy,
    status: status ?? this.status,
    remarks: remarks.present ? remarks.value : this.remarks,
    createdAt: createdAt ?? this.createdAt,
  );
  LeaveLog copyWithCompanion(LeaveLogsCompanion data) {
    return LeaveLog(
      id: data.id.present ? data.id.value : this.id,
      studentId: data.studentId.present ? data.studentId.value : this.studentId,
      leaveType: data.leaveType.present ? data.leaveType.value : this.leaveType,
      fromDate: data.fromDate.present ? data.fromDate.value : this.fromDate,
      toDate: data.toDate.present ? data.toDate.value : this.toDate,
      reason: data.reason.present ? data.reason.value : this.reason,
      approvedBy: data.approvedBy.present
          ? data.approvedBy.value
          : this.approvedBy,
      status: data.status.present ? data.status.value : this.status,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LeaveLog(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('leaveType: $leaveType, ')
          ..write('fromDate: $fromDate, ')
          ..write('toDate: $toDate, ')
          ..write('reason: $reason, ')
          ..write('approvedBy: $approvedBy, ')
          ..write('status: $status, ')
          ..write('remarks: $remarks, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    studentId,
    leaveType,
    fromDate,
    toDate,
    reason,
    approvedBy,
    status,
    remarks,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LeaveLog &&
          other.id == this.id &&
          other.studentId == this.studentId &&
          other.leaveType == this.leaveType &&
          other.fromDate == this.fromDate &&
          other.toDate == this.toDate &&
          other.reason == this.reason &&
          other.approvedBy == this.approvedBy &&
          other.status == this.status &&
          other.remarks == this.remarks &&
          other.createdAt == this.createdAt);
}

class LeaveLogsCompanion extends UpdateCompanion<LeaveLog> {
  final Value<int> id;
  final Value<String> studentId;
  final Value<String?> leaveType;
  final Value<DateTime?> fromDate;
  final Value<DateTime?> toDate;
  final Value<String?> reason;
  final Value<String?> approvedBy;
  final Value<LeaveStatus> status;
  final Value<String?> remarks;
  final Value<DateTime> createdAt;
  const LeaveLogsCompanion({
    this.id = const Value.absent(),
    this.studentId = const Value.absent(),
    this.leaveType = const Value.absent(),
    this.fromDate = const Value.absent(),
    this.toDate = const Value.absent(),
    this.reason = const Value.absent(),
    this.approvedBy = const Value.absent(),
    this.status = const Value.absent(),
    this.remarks = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  LeaveLogsCompanion.insert({
    this.id = const Value.absent(),
    required String studentId,
    this.leaveType = const Value.absent(),
    this.fromDate = const Value.absent(),
    this.toDate = const Value.absent(),
    this.reason = const Value.absent(),
    this.approvedBy = const Value.absent(),
    this.status = const Value.absent(),
    this.remarks = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : studentId = Value(studentId);
  static Insertable<LeaveLog> custom({
    Expression<int>? id,
    Expression<String>? studentId,
    Expression<String>? leaveType,
    Expression<DateTime>? fromDate,
    Expression<DateTime>? toDate,
    Expression<String>? reason,
    Expression<String>? approvedBy,
    Expression<String>? status,
    Expression<String>? remarks,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentId != null) 'student_id': studentId,
      if (leaveType != null) 'leave_type': leaveType,
      if (fromDate != null) 'from_date': fromDate,
      if (toDate != null) 'to_date': toDate,
      if (reason != null) 'reason': reason,
      if (approvedBy != null) 'approved_by': approvedBy,
      if (status != null) 'status': status,
      if (remarks != null) 'remarks': remarks,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  LeaveLogsCompanion copyWith({
    Value<int>? id,
    Value<String>? studentId,
    Value<String?>? leaveType,
    Value<DateTime?>? fromDate,
    Value<DateTime?>? toDate,
    Value<String?>? reason,
    Value<String?>? approvedBy,
    Value<LeaveStatus>? status,
    Value<String?>? remarks,
    Value<DateTime>? createdAt,
  }) {
    return LeaveLogsCompanion(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      leaveType: leaveType ?? this.leaveType,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      reason: reason ?? this.reason,
      approvedBy: approvedBy ?? this.approvedBy,
      status: status ?? this.status,
      remarks: remarks ?? this.remarks,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (studentId.present) {
      map['student_id'] = Variable<String>(studentId.value);
    }
    if (leaveType.present) {
      map['leave_type'] = Variable<String>(leaveType.value);
    }
    if (fromDate.present) {
      map['from_date'] = Variable<DateTime>(fromDate.value);
    }
    if (toDate.present) {
      map['to_date'] = Variable<DateTime>(toDate.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (approvedBy.present) {
      map['approved_by'] = Variable<String>(approvedBy.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $LeaveLogsTable.$converterstatus.toSql(status.value),
      );
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LeaveLogsCompanion(')
          ..write('id: $id, ')
          ..write('studentId: $studentId, ')
          ..write('leaveType: $leaveType, ')
          ..write('fromDate: $fromDate, ')
          ..write('toDate: $toDate, ')
          ..write('reason: $reason, ')
          ..write('approvedBy: $approvedBy, ')
          ..write('status: $status, ')
          ..write('remarks: $remarks, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AuditLogsTable extends AuditLogs
    with TableInfo<$AuditLogsTable, AuditLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userNameMeta = const VerificationMeta(
    'userName',
  );
  @override
  late final GeneratedColumn<String> userName = GeneratedColumn<String>(
    'user_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _oldValueMeta = const VerificationMeta(
    'oldValue',
  );
  @override
  late final GeneratedColumn<String> oldValue = GeneratedColumn<String>(
    'old_value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _newValueMeta = const VerificationMeta(
    'newValue',
  );
  @override
  late final GeneratedColumn<String> newValue = GeneratedColumn<String>(
    'new_value',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    userName,
    action,
    entityType,
    entityId,
    oldValue,
    newValue,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('user_name')) {
      context.handle(
        _userNameMeta,
        userName.isAcceptableOrUnknown(data['user_name']!, _userNameMeta),
      );
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    }
    if (data.containsKey('old_value')) {
      context.handle(
        _oldValueMeta,
        oldValue.isAcceptableOrUnknown(data['old_value']!, _oldValueMeta),
      );
    }
    if (data.containsKey('new_value')) {
      context.handle(
        _newValueMeta,
        newValue.isAcceptableOrUnknown(data['new_value']!, _newValueMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      ),
      userName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_name'],
      ),
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      ),
      oldValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}old_value'],
      ),
      newValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}new_value'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AuditLogsTable createAlias(String alias) {
    return $AuditLogsTable(attachedDatabase, alias);
  }
}

class AuditLog extends DataClass implements Insertable<AuditLog> {
  final int id;
  final int? userId;
  final String? userName;
  final String action;
  final String entityType;
  final String? entityId;
  final String? oldValue;
  final String? newValue;
  final DateTime createdAt;
  const AuditLog({
    required this.id,
    this.userId,
    this.userName,
    required this.action,
    required this.entityType,
    this.entityId,
    this.oldValue,
    this.newValue,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<int>(userId);
    }
    if (!nullToAbsent || userName != null) {
      map['user_name'] = Variable<String>(userName);
    }
    map['action'] = Variable<String>(action);
    map['entity_type'] = Variable<String>(entityType);
    if (!nullToAbsent || entityId != null) {
      map['entity_id'] = Variable<String>(entityId);
    }
    if (!nullToAbsent || oldValue != null) {
      map['old_value'] = Variable<String>(oldValue);
    }
    if (!nullToAbsent || newValue != null) {
      map['new_value'] = Variable<String>(newValue);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AuditLogsCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsCompanion(
      id: Value(id),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      userName: userName == null && nullToAbsent
          ? const Value.absent()
          : Value(userName),
      action: Value(action),
      entityType: Value(entityType),
      entityId: entityId == null && nullToAbsent
          ? const Value.absent()
          : Value(entityId),
      oldValue: oldValue == null && nullToAbsent
          ? const Value.absent()
          : Value(oldValue),
      newValue: newValue == null && nullToAbsent
          ? const Value.absent()
          : Value(newValue),
      createdAt: Value(createdAt),
    );
  }

  factory AuditLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLog(
      id: serializer.fromJson<int>(json['id']),
      userId: serializer.fromJson<int?>(json['userId']),
      userName: serializer.fromJson<String?>(json['userName']),
      action: serializer.fromJson<String>(json['action']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String?>(json['entityId']),
      oldValue: serializer.fromJson<String?>(json['oldValue']),
      newValue: serializer.fromJson<String?>(json['newValue']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'userId': serializer.toJson<int?>(userId),
      'userName': serializer.toJson<String?>(userName),
      'action': serializer.toJson<String>(action),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String?>(entityId),
      'oldValue': serializer.toJson<String?>(oldValue),
      'newValue': serializer.toJson<String?>(newValue),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AuditLog copyWith({
    int? id,
    Value<int?> userId = const Value.absent(),
    Value<String?> userName = const Value.absent(),
    String? action,
    String? entityType,
    Value<String?> entityId = const Value.absent(),
    Value<String?> oldValue = const Value.absent(),
    Value<String?> newValue = const Value.absent(),
    DateTime? createdAt,
  }) => AuditLog(
    id: id ?? this.id,
    userId: userId.present ? userId.value : this.userId,
    userName: userName.present ? userName.value : this.userName,
    action: action ?? this.action,
    entityType: entityType ?? this.entityType,
    entityId: entityId.present ? entityId.value : this.entityId,
    oldValue: oldValue.present ? oldValue.value : this.oldValue,
    newValue: newValue.present ? newValue.value : this.newValue,
    createdAt: createdAt ?? this.createdAt,
  );
  AuditLog copyWithCompanion(AuditLogsCompanion data) {
    return AuditLog(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      userName: data.userName.present ? data.userName.value : this.userName,
      action: data.action.present ? data.action.value : this.action,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      oldValue: data.oldValue.present ? data.oldValue.value : this.oldValue,
      newValue: data.newValue.present ? data.newValue.value : this.newValue,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLog(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('userName: $userName, ')
          ..write('action: $action, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('oldValue: $oldValue, ')
          ..write('newValue: $newValue, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    userName,
    action,
    entityType,
    entityId,
    oldValue,
    newValue,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLog &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.userName == this.userName &&
          other.action == this.action &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.oldValue == this.oldValue &&
          other.newValue == this.newValue &&
          other.createdAt == this.createdAt);
}

class AuditLogsCompanion extends UpdateCompanion<AuditLog> {
  final Value<int> id;
  final Value<int?> userId;
  final Value<String?> userName;
  final Value<String> action;
  final Value<String> entityType;
  final Value<String?> entityId;
  final Value<String?> oldValue;
  final Value<String?> newValue;
  final Value<DateTime> createdAt;
  const AuditLogsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.userName = const Value.absent(),
    this.action = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.oldValue = const Value.absent(),
    this.newValue = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AuditLogsCompanion.insert({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.userName = const Value.absent(),
    required String action,
    required String entityType,
    this.entityId = const Value.absent(),
    this.oldValue = const Value.absent(),
    this.newValue = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : action = Value(action),
       entityType = Value(entityType);
  static Insertable<AuditLog> custom({
    Expression<int>? id,
    Expression<int>? userId,
    Expression<String>? userName,
    Expression<String>? action,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? oldValue,
    Expression<String>? newValue,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (userName != null) 'user_name': userName,
      if (action != null) 'action': action,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (oldValue != null) 'old_value': oldValue,
      if (newValue != null) 'new_value': newValue,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AuditLogsCompanion copyWith({
    Value<int>? id,
    Value<int?>? userId,
    Value<String?>? userName,
    Value<String>? action,
    Value<String>? entityType,
    Value<String?>? entityId,
    Value<String?>? oldValue,
    Value<String?>? newValue,
    Value<DateTime>? createdAt,
  }) {
    return AuditLogsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      action: action ?? this.action,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      oldValue: oldValue ?? this.oldValue,
      newValue: newValue ?? this.newValue,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (userName.present) {
      map['user_name'] = Variable<String>(userName.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (oldValue.present) {
      map['old_value'] = Variable<String>(oldValue.value);
    }
    if (newValue.present) {
      map['new_value'] = Variable<String>(newValue.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('userName: $userName, ')
          ..write('action: $action, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('oldValue: $oldValue, ')
          ..write('newValue: $newValue, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _hostelNameMeta = const VerificationMeta(
    'hostelName',
  );
  @override
  late final GeneratedColumn<String> hostelName = GeneratedColumn<String>(
    'hostel_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hostelAddressMeta = const VerificationMeta(
    'hostelAddress',
  );
  @override
  late final GeneratedColumn<String> hostelAddress = GeneratedColumn<String>(
    'hostel_address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hostelContactMeta = const VerificationMeta(
    'hostelContact',
  );
  @override
  late final GeneratedColumn<String> hostelContact = GeneratedColumn<String>(
    'hostel_contact',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _defaultRentMeta = const VerificationMeta(
    'defaultRent',
  );
  @override
  late final GeneratedColumn<double> defaultRent = GeneratedColumn<double>(
    'default_rent',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(12000),
  );
  static const VerificationMeta _defaultFoodFeeMeta = const VerificationMeta(
    'defaultFoodFee',
  );
  @override
  late final GeneratedColumn<double> defaultFoodFee = GeneratedColumn<double>(
    'default_food_fee',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(5000),
  );
  static const VerificationMeta _defaultSecurityDepositMeta =
      const VerificationMeta('defaultSecurityDeposit');
  @override
  late final GeneratedColumn<double> defaultSecurityDeposit =
      GeneratedColumn<double>(
        'default_security_deposit',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _defaultBedsPerRoomMeta =
      const VerificationMeta('defaultBedsPerRoom');
  @override
  late final GeneratedColumn<int> defaultBedsPerRoom = GeneratedColumn<int>(
    'default_beds_per_room',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(4),
  );
  static const VerificationMeta _receiptPrefixMeta = const VerificationMeta(
    'receiptPrefix',
  );
  @override
  late final GeneratedColumn<String> receiptPrefix = GeneratedColumn<String>(
    'receipt_prefix',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('FR3'),
  );
  static const VerificationMeta _currencySymbolMeta = const VerificationMeta(
    'currencySymbol',
  );
  @override
  late final GeneratedColumn<String> currencySymbol = GeneratedColumn<String>(
    'currency_symbol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PKR'),
  );
  static const VerificationMeta _systemVersionMeta = const VerificationMeta(
    'systemVersion',
  );
  @override
  late final GeneratedColumn<String> systemVersion = GeneratedColumn<String>(
    'system_version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('1.0.0'),
  );
  static const VerificationMeta _backupReminderEnabledMeta =
      const VerificationMeta('backupReminderEnabled');
  @override
  late final GeneratedColumn<bool> backupReminderEnabled =
      GeneratedColumn<bool>(
        'backup_reminder_enabled',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("backup_reminder_enabled" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _expenseCategoriesMeta = const VerificationMeta(
    'expenseCategories',
  );
  @override
  late final GeneratedColumn<String> expenseCategories =
      GeneratedColumn<String>(
        'expense_categories',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _lastBackupAtMeta = const VerificationMeta(
    'lastBackupAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastBackupAt = GeneratedColumn<DateTime>(
    'last_backup_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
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
    hostelName,
    hostelAddress,
    hostelContact,
    defaultRent,
    defaultFoodFee,
    defaultSecurityDeposit,
    defaultBedsPerRoom,
    receiptPrefix,
    currencySymbol,
    systemVersion,
    backupReminderEnabled,
    expenseCategories,
    lastBackupAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('hostel_name')) {
      context.handle(
        _hostelNameMeta,
        hostelName.isAcceptableOrUnknown(data['hostel_name']!, _hostelNameMeta),
      );
    } else if (isInserting) {
      context.missing(_hostelNameMeta);
    }
    if (data.containsKey('hostel_address')) {
      context.handle(
        _hostelAddressMeta,
        hostelAddress.isAcceptableOrUnknown(
          data['hostel_address']!,
          _hostelAddressMeta,
        ),
      );
    }
    if (data.containsKey('hostel_contact')) {
      context.handle(
        _hostelContactMeta,
        hostelContact.isAcceptableOrUnknown(
          data['hostel_contact']!,
          _hostelContactMeta,
        ),
      );
    }
    if (data.containsKey('default_rent')) {
      context.handle(
        _defaultRentMeta,
        defaultRent.isAcceptableOrUnknown(
          data['default_rent']!,
          _defaultRentMeta,
        ),
      );
    }
    if (data.containsKey('default_food_fee')) {
      context.handle(
        _defaultFoodFeeMeta,
        defaultFoodFee.isAcceptableOrUnknown(
          data['default_food_fee']!,
          _defaultFoodFeeMeta,
        ),
      );
    }
    if (data.containsKey('default_security_deposit')) {
      context.handle(
        _defaultSecurityDepositMeta,
        defaultSecurityDeposit.isAcceptableOrUnknown(
          data['default_security_deposit']!,
          _defaultSecurityDepositMeta,
        ),
      );
    }
    if (data.containsKey('default_beds_per_room')) {
      context.handle(
        _defaultBedsPerRoomMeta,
        defaultBedsPerRoom.isAcceptableOrUnknown(
          data['default_beds_per_room']!,
          _defaultBedsPerRoomMeta,
        ),
      );
    }
    if (data.containsKey('receipt_prefix')) {
      context.handle(
        _receiptPrefixMeta,
        receiptPrefix.isAcceptableOrUnknown(
          data['receipt_prefix']!,
          _receiptPrefixMeta,
        ),
      );
    }
    if (data.containsKey('currency_symbol')) {
      context.handle(
        _currencySymbolMeta,
        currencySymbol.isAcceptableOrUnknown(
          data['currency_symbol']!,
          _currencySymbolMeta,
        ),
      );
    }
    if (data.containsKey('system_version')) {
      context.handle(
        _systemVersionMeta,
        systemVersion.isAcceptableOrUnknown(
          data['system_version']!,
          _systemVersionMeta,
        ),
      );
    }
    if (data.containsKey('backup_reminder_enabled')) {
      context.handle(
        _backupReminderEnabledMeta,
        backupReminderEnabled.isAcceptableOrUnknown(
          data['backup_reminder_enabled']!,
          _backupReminderEnabledMeta,
        ),
      );
    }
    if (data.containsKey('expense_categories')) {
      context.handle(
        _expenseCategoriesMeta,
        expenseCategories.isAcceptableOrUnknown(
          data['expense_categories']!,
          _expenseCategoriesMeta,
        ),
      );
    }
    if (data.containsKey('last_backup_at')) {
      context.handle(
        _lastBackupAtMeta,
        lastBackupAt.isAcceptableOrUnknown(
          data['last_backup_at']!,
          _lastBackupAtMeta,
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
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      hostelName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hostel_name'],
      )!,
      hostelAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hostel_address'],
      ),
      hostelContact: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hostel_contact'],
      ),
      defaultRent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}default_rent'],
      )!,
      defaultFoodFee: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}default_food_fee'],
      )!,
      defaultSecurityDeposit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}default_security_deposit'],
      )!,
      defaultBedsPerRoom: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_beds_per_room'],
      )!,
      receiptPrefix: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_prefix'],
      )!,
      currencySymbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_symbol'],
      )!,
      systemVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}system_version'],
      )!,
      backupReminderEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}backup_reminder_enabled'],
      )!,
      expenseCategories: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expense_categories'],
      ),
      lastBackupAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_backup_at'],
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
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final int id;
  final String hostelName;
  final String? hostelAddress;
  final String? hostelContact;
  final double defaultRent;
  final double defaultFoodFee;
  final double defaultSecurityDeposit;
  final int defaultBedsPerRoom;
  final String receiptPrefix;
  final String currencySymbol;
  final String systemVersion;
  final bool backupReminderEnabled;

  /// JSON-encoded list of expense categories (admin editable).
  final String? expenseCategories;
  final DateTime? lastBackupAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const AppSetting({
    required this.id,
    required this.hostelName,
    this.hostelAddress,
    this.hostelContact,
    required this.defaultRent,
    required this.defaultFoodFee,
    required this.defaultSecurityDeposit,
    required this.defaultBedsPerRoom,
    required this.receiptPrefix,
    required this.currencySymbol,
    required this.systemVersion,
    required this.backupReminderEnabled,
    this.expenseCategories,
    this.lastBackupAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['hostel_name'] = Variable<String>(hostelName);
    if (!nullToAbsent || hostelAddress != null) {
      map['hostel_address'] = Variable<String>(hostelAddress);
    }
    if (!nullToAbsent || hostelContact != null) {
      map['hostel_contact'] = Variable<String>(hostelContact);
    }
    map['default_rent'] = Variable<double>(defaultRent);
    map['default_food_fee'] = Variable<double>(defaultFoodFee);
    map['default_security_deposit'] = Variable<double>(defaultSecurityDeposit);
    map['default_beds_per_room'] = Variable<int>(defaultBedsPerRoom);
    map['receipt_prefix'] = Variable<String>(receiptPrefix);
    map['currency_symbol'] = Variable<String>(currencySymbol);
    map['system_version'] = Variable<String>(systemVersion);
    map['backup_reminder_enabled'] = Variable<bool>(backupReminderEnabled);
    if (!nullToAbsent || expenseCategories != null) {
      map['expense_categories'] = Variable<String>(expenseCategories);
    }
    if (!nullToAbsent || lastBackupAt != null) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      hostelName: Value(hostelName),
      hostelAddress: hostelAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(hostelAddress),
      hostelContact: hostelContact == null && nullToAbsent
          ? const Value.absent()
          : Value(hostelContact),
      defaultRent: Value(defaultRent),
      defaultFoodFee: Value(defaultFoodFee),
      defaultSecurityDeposit: Value(defaultSecurityDeposit),
      defaultBedsPerRoom: Value(defaultBedsPerRoom),
      receiptPrefix: Value(receiptPrefix),
      currencySymbol: Value(currencySymbol),
      systemVersion: Value(systemVersion),
      backupReminderEnabled: Value(backupReminderEnabled),
      expenseCategories: expenseCategories == null && nullToAbsent
          ? const Value.absent()
          : Value(expenseCategories),
      lastBackupAt: lastBackupAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastBackupAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      id: serializer.fromJson<int>(json['id']),
      hostelName: serializer.fromJson<String>(json['hostelName']),
      hostelAddress: serializer.fromJson<String?>(json['hostelAddress']),
      hostelContact: serializer.fromJson<String?>(json['hostelContact']),
      defaultRent: serializer.fromJson<double>(json['defaultRent']),
      defaultFoodFee: serializer.fromJson<double>(json['defaultFoodFee']),
      defaultSecurityDeposit: serializer.fromJson<double>(
        json['defaultSecurityDeposit'],
      ),
      defaultBedsPerRoom: serializer.fromJson<int>(json['defaultBedsPerRoom']),
      receiptPrefix: serializer.fromJson<String>(json['receiptPrefix']),
      currencySymbol: serializer.fromJson<String>(json['currencySymbol']),
      systemVersion: serializer.fromJson<String>(json['systemVersion']),
      backupReminderEnabled: serializer.fromJson<bool>(
        json['backupReminderEnabled'],
      ),
      expenseCategories: serializer.fromJson<String?>(
        json['expenseCategories'],
      ),
      lastBackupAt: serializer.fromJson<DateTime?>(json['lastBackupAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'hostelName': serializer.toJson<String>(hostelName),
      'hostelAddress': serializer.toJson<String?>(hostelAddress),
      'hostelContact': serializer.toJson<String?>(hostelContact),
      'defaultRent': serializer.toJson<double>(defaultRent),
      'defaultFoodFee': serializer.toJson<double>(defaultFoodFee),
      'defaultSecurityDeposit': serializer.toJson<double>(
        defaultSecurityDeposit,
      ),
      'defaultBedsPerRoom': serializer.toJson<int>(defaultBedsPerRoom),
      'receiptPrefix': serializer.toJson<String>(receiptPrefix),
      'currencySymbol': serializer.toJson<String>(currencySymbol),
      'systemVersion': serializer.toJson<String>(systemVersion),
      'backupReminderEnabled': serializer.toJson<bool>(backupReminderEnabled),
      'expenseCategories': serializer.toJson<String?>(expenseCategories),
      'lastBackupAt': serializer.toJson<DateTime?>(lastBackupAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AppSetting copyWith({
    int? id,
    String? hostelName,
    Value<String?> hostelAddress = const Value.absent(),
    Value<String?> hostelContact = const Value.absent(),
    double? defaultRent,
    double? defaultFoodFee,
    double? defaultSecurityDeposit,
    int? defaultBedsPerRoom,
    String? receiptPrefix,
    String? currencySymbol,
    String? systemVersion,
    bool? backupReminderEnabled,
    Value<String?> expenseCategories = const Value.absent(),
    Value<DateTime?> lastBackupAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => AppSetting(
    id: id ?? this.id,
    hostelName: hostelName ?? this.hostelName,
    hostelAddress: hostelAddress.present
        ? hostelAddress.value
        : this.hostelAddress,
    hostelContact: hostelContact.present
        ? hostelContact.value
        : this.hostelContact,
    defaultRent: defaultRent ?? this.defaultRent,
    defaultFoodFee: defaultFoodFee ?? this.defaultFoodFee,
    defaultSecurityDeposit:
        defaultSecurityDeposit ?? this.defaultSecurityDeposit,
    defaultBedsPerRoom: defaultBedsPerRoom ?? this.defaultBedsPerRoom,
    receiptPrefix: receiptPrefix ?? this.receiptPrefix,
    currencySymbol: currencySymbol ?? this.currencySymbol,
    systemVersion: systemVersion ?? this.systemVersion,
    backupReminderEnabled: backupReminderEnabled ?? this.backupReminderEnabled,
    expenseCategories: expenseCategories.present
        ? expenseCategories.value
        : this.expenseCategories,
    lastBackupAt: lastBackupAt.present ? lastBackupAt.value : this.lastBackupAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      id: data.id.present ? data.id.value : this.id,
      hostelName: data.hostelName.present
          ? data.hostelName.value
          : this.hostelName,
      hostelAddress: data.hostelAddress.present
          ? data.hostelAddress.value
          : this.hostelAddress,
      hostelContact: data.hostelContact.present
          ? data.hostelContact.value
          : this.hostelContact,
      defaultRent: data.defaultRent.present
          ? data.defaultRent.value
          : this.defaultRent,
      defaultFoodFee: data.defaultFoodFee.present
          ? data.defaultFoodFee.value
          : this.defaultFoodFee,
      defaultSecurityDeposit: data.defaultSecurityDeposit.present
          ? data.defaultSecurityDeposit.value
          : this.defaultSecurityDeposit,
      defaultBedsPerRoom: data.defaultBedsPerRoom.present
          ? data.defaultBedsPerRoom.value
          : this.defaultBedsPerRoom,
      receiptPrefix: data.receiptPrefix.present
          ? data.receiptPrefix.value
          : this.receiptPrefix,
      currencySymbol: data.currencySymbol.present
          ? data.currencySymbol.value
          : this.currencySymbol,
      systemVersion: data.systemVersion.present
          ? data.systemVersion.value
          : this.systemVersion,
      backupReminderEnabled: data.backupReminderEnabled.present
          ? data.backupReminderEnabled.value
          : this.backupReminderEnabled,
      expenseCategories: data.expenseCategories.present
          ? data.expenseCategories.value
          : this.expenseCategories,
      lastBackupAt: data.lastBackupAt.present
          ? data.lastBackupAt.value
          : this.lastBackupAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('id: $id, ')
          ..write('hostelName: $hostelName, ')
          ..write('hostelAddress: $hostelAddress, ')
          ..write('hostelContact: $hostelContact, ')
          ..write('defaultRent: $defaultRent, ')
          ..write('defaultFoodFee: $defaultFoodFee, ')
          ..write('defaultSecurityDeposit: $defaultSecurityDeposit, ')
          ..write('defaultBedsPerRoom: $defaultBedsPerRoom, ')
          ..write('receiptPrefix: $receiptPrefix, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('systemVersion: $systemVersion, ')
          ..write('backupReminderEnabled: $backupReminderEnabled, ')
          ..write('expenseCategories: $expenseCategories, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    hostelName,
    hostelAddress,
    hostelContact,
    defaultRent,
    defaultFoodFee,
    defaultSecurityDeposit,
    defaultBedsPerRoom,
    receiptPrefix,
    currencySymbol,
    systemVersion,
    backupReminderEnabled,
    expenseCategories,
    lastBackupAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.id == this.id &&
          other.hostelName == this.hostelName &&
          other.hostelAddress == this.hostelAddress &&
          other.hostelContact == this.hostelContact &&
          other.defaultRent == this.defaultRent &&
          other.defaultFoodFee == this.defaultFoodFee &&
          other.defaultSecurityDeposit == this.defaultSecurityDeposit &&
          other.defaultBedsPerRoom == this.defaultBedsPerRoom &&
          other.receiptPrefix == this.receiptPrefix &&
          other.currencySymbol == this.currencySymbol &&
          other.systemVersion == this.systemVersion &&
          other.backupReminderEnabled == this.backupReminderEnabled &&
          other.expenseCategories == this.expenseCategories &&
          other.lastBackupAt == this.lastBackupAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<int> id;
  final Value<String> hostelName;
  final Value<String?> hostelAddress;
  final Value<String?> hostelContact;
  final Value<double> defaultRent;
  final Value<double> defaultFoodFee;
  final Value<double> defaultSecurityDeposit;
  final Value<int> defaultBedsPerRoom;
  final Value<String> receiptPrefix;
  final Value<String> currencySymbol;
  final Value<String> systemVersion;
  final Value<bool> backupReminderEnabled;
  final Value<String?> expenseCategories;
  final Value<DateTime?> lastBackupAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.hostelName = const Value.absent(),
    this.hostelAddress = const Value.absent(),
    this.hostelContact = const Value.absent(),
    this.defaultRent = const Value.absent(),
    this.defaultFoodFee = const Value.absent(),
    this.defaultSecurityDeposit = const Value.absent(),
    this.defaultBedsPerRoom = const Value.absent(),
    this.receiptPrefix = const Value.absent(),
    this.currencySymbol = const Value.absent(),
    this.systemVersion = const Value.absent(),
    this.backupReminderEnabled = const Value.absent(),
    this.expenseCategories = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    required String hostelName,
    this.hostelAddress = const Value.absent(),
    this.hostelContact = const Value.absent(),
    this.defaultRent = const Value.absent(),
    this.defaultFoodFee = const Value.absent(),
    this.defaultSecurityDeposit = const Value.absent(),
    this.defaultBedsPerRoom = const Value.absent(),
    this.receiptPrefix = const Value.absent(),
    this.currencySymbol = const Value.absent(),
    this.systemVersion = const Value.absent(),
    this.backupReminderEnabled = const Value.absent(),
    this.expenseCategories = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : hostelName = Value(hostelName);
  static Insertable<AppSetting> custom({
    Expression<int>? id,
    Expression<String>? hostelName,
    Expression<String>? hostelAddress,
    Expression<String>? hostelContact,
    Expression<double>? defaultRent,
    Expression<double>? defaultFoodFee,
    Expression<double>? defaultSecurityDeposit,
    Expression<int>? defaultBedsPerRoom,
    Expression<String>? receiptPrefix,
    Expression<String>? currencySymbol,
    Expression<String>? systemVersion,
    Expression<bool>? backupReminderEnabled,
    Expression<String>? expenseCategories,
    Expression<DateTime>? lastBackupAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (hostelName != null) 'hostel_name': hostelName,
      if (hostelAddress != null) 'hostel_address': hostelAddress,
      if (hostelContact != null) 'hostel_contact': hostelContact,
      if (defaultRent != null) 'default_rent': defaultRent,
      if (defaultFoodFee != null) 'default_food_fee': defaultFoodFee,
      if (defaultSecurityDeposit != null)
        'default_security_deposit': defaultSecurityDeposit,
      if (defaultBedsPerRoom != null)
        'default_beds_per_room': defaultBedsPerRoom,
      if (receiptPrefix != null) 'receipt_prefix': receiptPrefix,
      if (currencySymbol != null) 'currency_symbol': currencySymbol,
      if (systemVersion != null) 'system_version': systemVersion,
      if (backupReminderEnabled != null)
        'backup_reminder_enabled': backupReminderEnabled,
      if (expenseCategories != null) 'expense_categories': expenseCategories,
      if (lastBackupAt != null) 'last_backup_at': lastBackupAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  AppSettingsCompanion copyWith({
    Value<int>? id,
    Value<String>? hostelName,
    Value<String?>? hostelAddress,
    Value<String?>? hostelContact,
    Value<double>? defaultRent,
    Value<double>? defaultFoodFee,
    Value<double>? defaultSecurityDeposit,
    Value<int>? defaultBedsPerRoom,
    Value<String>? receiptPrefix,
    Value<String>? currencySymbol,
    Value<String>? systemVersion,
    Value<bool>? backupReminderEnabled,
    Value<String?>? expenseCategories,
    Value<DateTime?>? lastBackupAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      hostelName: hostelName ?? this.hostelName,
      hostelAddress: hostelAddress ?? this.hostelAddress,
      hostelContact: hostelContact ?? this.hostelContact,
      defaultRent: defaultRent ?? this.defaultRent,
      defaultFoodFee: defaultFoodFee ?? this.defaultFoodFee,
      defaultSecurityDeposit:
          defaultSecurityDeposit ?? this.defaultSecurityDeposit,
      defaultBedsPerRoom: defaultBedsPerRoom ?? this.defaultBedsPerRoom,
      receiptPrefix: receiptPrefix ?? this.receiptPrefix,
      currencySymbol: currencySymbol ?? this.currencySymbol,
      systemVersion: systemVersion ?? this.systemVersion,
      backupReminderEnabled:
          backupReminderEnabled ?? this.backupReminderEnabled,
      expenseCategories: expenseCategories ?? this.expenseCategories,
      lastBackupAt: lastBackupAt ?? this.lastBackupAt,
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
    if (hostelName.present) {
      map['hostel_name'] = Variable<String>(hostelName.value);
    }
    if (hostelAddress.present) {
      map['hostel_address'] = Variable<String>(hostelAddress.value);
    }
    if (hostelContact.present) {
      map['hostel_contact'] = Variable<String>(hostelContact.value);
    }
    if (defaultRent.present) {
      map['default_rent'] = Variable<double>(defaultRent.value);
    }
    if (defaultFoodFee.present) {
      map['default_food_fee'] = Variable<double>(defaultFoodFee.value);
    }
    if (defaultSecurityDeposit.present) {
      map['default_security_deposit'] = Variable<double>(
        defaultSecurityDeposit.value,
      );
    }
    if (defaultBedsPerRoom.present) {
      map['default_beds_per_room'] = Variable<int>(defaultBedsPerRoom.value);
    }
    if (receiptPrefix.present) {
      map['receipt_prefix'] = Variable<String>(receiptPrefix.value);
    }
    if (currencySymbol.present) {
      map['currency_symbol'] = Variable<String>(currencySymbol.value);
    }
    if (systemVersion.present) {
      map['system_version'] = Variable<String>(systemVersion.value);
    }
    if (backupReminderEnabled.present) {
      map['backup_reminder_enabled'] = Variable<bool>(
        backupReminderEnabled.value,
      );
    }
    if (expenseCategories.present) {
      map['expense_categories'] = Variable<String>(expenseCategories.value);
    }
    if (lastBackupAt.present) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt.value);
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
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('hostelName: $hostelName, ')
          ..write('hostelAddress: $hostelAddress, ')
          ..write('hostelContact: $hostelContact, ')
          ..write('defaultRent: $defaultRent, ')
          ..write('defaultFoodFee: $defaultFoodFee, ')
          ..write('defaultSecurityDeposit: $defaultSecurityDeposit, ')
          ..write('defaultBedsPerRoom: $defaultBedsPerRoom, ')
          ..write('receiptPrefix: $receiptPrefix, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('systemVersion: $systemVersion, ')
          ..write('backupReminderEnabled: $backupReminderEnabled, ')
          ..write('expenseCategories: $expenseCategories, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $BackupRecordsTable extends BackupRecords
    with TableInfo<$BackupRecordsTable, BackupRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BackupRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fileName,
    filePath,
    sizeBytes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'backup_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<BackupRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BackupRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BackupRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      )!,
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BackupRecordsTable createAlias(String alias) {
    return $BackupRecordsTable(attachedDatabase, alias);
  }
}

class BackupRecord extends DataClass implements Insertable<BackupRecord> {
  final int id;
  final String fileName;
  final String filePath;
  final int sizeBytes;
  final DateTime createdAt;
  const BackupRecord({
    required this.id,
    required this.fileName,
    required this.filePath,
    required this.sizeBytes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['file_name'] = Variable<String>(fileName);
    map['file_path'] = Variable<String>(filePath);
    map['size_bytes'] = Variable<int>(sizeBytes);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BackupRecordsCompanion toCompanion(bool nullToAbsent) {
    return BackupRecordsCompanion(
      id: Value(id),
      fileName: Value(fileName),
      filePath: Value(filePath),
      sizeBytes: Value(sizeBytes),
      createdAt: Value(createdAt),
    );
  }

  factory BackupRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BackupRecord(
      id: serializer.fromJson<int>(json['id']),
      fileName: serializer.fromJson<String>(json['fileName']),
      filePath: serializer.fromJson<String>(json['filePath']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fileName': serializer.toJson<String>(fileName),
      'filePath': serializer.toJson<String>(filePath),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  BackupRecord copyWith({
    int? id,
    String? fileName,
    String? filePath,
    int? sizeBytes,
    DateTime? createdAt,
  }) => BackupRecord(
    id: id ?? this.id,
    fileName: fileName ?? this.fileName,
    filePath: filePath ?? this.filePath,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    createdAt: createdAt ?? this.createdAt,
  );
  BackupRecord copyWithCompanion(BackupRecordsCompanion data) {
    return BackupRecord(
      id: data.id.present ? data.id.value : this.id,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BackupRecord(')
          ..write('id: $id, ')
          ..write('fileName: $fileName, ')
          ..write('filePath: $filePath, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, fileName, filePath, sizeBytes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackupRecord &&
          other.id == this.id &&
          other.fileName == this.fileName &&
          other.filePath == this.filePath &&
          other.sizeBytes == this.sizeBytes &&
          other.createdAt == this.createdAt);
}

class BackupRecordsCompanion extends UpdateCompanion<BackupRecord> {
  final Value<int> id;
  final Value<String> fileName;
  final Value<String> filePath;
  final Value<int> sizeBytes;
  final Value<DateTime> createdAt;
  const BackupRecordsCompanion({
    this.id = const Value.absent(),
    this.fileName = const Value.absent(),
    this.filePath = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BackupRecordsCompanion.insert({
    this.id = const Value.absent(),
    required String fileName,
    required String filePath,
    this.sizeBytes = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : fileName = Value(fileName),
       filePath = Value(filePath);
  static Insertable<BackupRecord> custom({
    Expression<int>? id,
    Expression<String>? fileName,
    Expression<String>? filePath,
    Expression<int>? sizeBytes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fileName != null) 'file_name': fileName,
      if (filePath != null) 'file_path': filePath,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BackupRecordsCompanion copyWith({
    Value<int>? id,
    Value<String>? fileName,
    Value<String>? filePath,
    Value<int>? sizeBytes,
    Value<DateTime>? createdAt,
  }) {
    return BackupRecordsCompanion(
      id: id ?? this.id,
      fileName: fileName ?? this.fileName,
      filePath: filePath ?? this.filePath,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BackupRecordsCompanion(')
          ..write('id: $id, ')
          ..write('fileName: $fileName, ')
          ..write('filePath: $filePath, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $StudentsTable students = $StudentsTable(this);
  late final $RoomsTable rooms = $RoomsTable(this);
  late final $MonthlyBillsTable monthlyBills = $MonthlyBillsTable(this);
  late final $PaymentsTable payments = $PaymentsTable(this);
  late final $ExpensesTable expenses = $ExpensesTable(this);
  late final $StaffUsersTable staffUsers = $StaffUsersTable(this);
  late final $StudentDocumentsTable studentDocuments = $StudentDocumentsTable(
    this,
  );
  late final $ComplaintsTable complaints = $ComplaintsTable(this);
  late final $InventoryItemsTable inventoryItems = $InventoryItemsTable(this);
  late final $VisitorLogsTable visitorLogs = $VisitorLogsTable(this);
  late final $LeaveLogsTable leaveLogs = $LeaveLogsTable(this);
  late final $AuditLogsTable auditLogs = $AuditLogsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $BackupRecordsTable backupRecords = $BackupRecordsTable(this);
  late final StudentsDao studentsDao = StudentsDao(this as AppDatabase);
  late final RoomsDao roomsDao = RoomsDao(this as AppDatabase);
  late final BillingDao billingDao = BillingDao(this as AppDatabase);
  late final PaymentsDao paymentsDao = PaymentsDao(this as AppDatabase);
  late final ExpensesDao expensesDao = ExpensesDao(this as AppDatabase);
  late final StaffDao staffDao = StaffDao(this as AppDatabase);
  late final ComplaintsDao complaintsDao = ComplaintsDao(this as AppDatabase);
  late final InventoryDao inventoryDao = InventoryDao(this as AppDatabase);
  late final MiscDao miscDao = MiscDao(this as AppDatabase);
  late final AuditDao auditDao = AuditDao(this as AppDatabase);
  late final SettingsDao settingsDao = SettingsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    students,
    rooms,
    monthlyBills,
    payments,
    expenses,
    staffUsers,
    studentDocuments,
    complaints,
    inventoryItems,
    visitorLogs,
    leaveLogs,
    auditLogs,
    appSettings,
    backupRecords,
  ];
}

typedef $$StudentsTableCreateCompanionBuilder =
    StudentsCompanion Function({
      Value<int> id,
      required String studentId,
      required String name,
      Value<String?> fatherName,
      Value<String?> cnic,
      Value<String?> contact,
      Value<String?> guardianContact,
      Value<String?> address,
      Value<String?> presentAddress,
      Value<String?> institution,
      Value<String?> nationality,
      Value<String?> educationType,
      Value<String?> semester,
      Value<String?> roomNo,
      Value<String?> bedNo,
      Value<DateTime?> joiningDate,
      Value<DateTime?> leavingDate,
      Value<StudentStatus> status,
      Value<double> monthlyRent,
      Value<double> foodFee,
      Value<double> securityDeposit,
      Value<DepositStatus> securityDepositStatus,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$StudentsTableUpdateCompanionBuilder =
    StudentsCompanion Function({
      Value<int> id,
      Value<String> studentId,
      Value<String> name,
      Value<String?> fatherName,
      Value<String?> cnic,
      Value<String?> contact,
      Value<String?> guardianContact,
      Value<String?> address,
      Value<String?> presentAddress,
      Value<String?> institution,
      Value<String?> nationality,
      Value<String?> educationType,
      Value<String?> semester,
      Value<String?> roomNo,
      Value<String?> bedNo,
      Value<DateTime?> joiningDate,
      Value<DateTime?> leavingDate,
      Value<StudentStatus> status,
      Value<double> monthlyRent,
      Value<double> foodFee,
      Value<double> securityDeposit,
      Value<DepositStatus> securityDepositStatus,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$StudentsTableFilterComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableFilterComposer({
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

  ColumnFilters<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fatherName => $composableBuilder(
    column: $table.fatherName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cnic => $composableBuilder(
    column: $table.cnic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contact => $composableBuilder(
    column: $table.contact,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get guardianContact => $composableBuilder(
    column: $table.guardianContact,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get presentAddress => $composableBuilder(
    column: $table.presentAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get institution => $composableBuilder(
    column: $table.institution,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nationality => $composableBuilder(
    column: $table.nationality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get educationType => $composableBuilder(
    column: $table.educationType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get semester => $composableBuilder(
    column: $table.semester,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomNo => $composableBuilder(
    column: $table.roomNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bedNo => $composableBuilder(
    column: $table.bedNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get joiningDate => $composableBuilder(
    column: $table.joiningDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get leavingDate => $composableBuilder(
    column: $table.leavingDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<StudentStatus, StudentStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get monthlyRent => $composableBuilder(
    column: $table.monthlyRent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get foodFee => $composableBuilder(
    column: $table.foodFee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get securityDeposit => $composableBuilder(
    column: $table.securityDeposit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DepositStatus, DepositStatus, String>
  get securityDepositStatus => $composableBuilder(
    column: $table.securityDepositStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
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

class $$StudentsTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableOrderingComposer({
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

  ColumnOrderings<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fatherName => $composableBuilder(
    column: $table.fatherName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cnic => $composableBuilder(
    column: $table.cnic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contact => $composableBuilder(
    column: $table.contact,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get guardianContact => $composableBuilder(
    column: $table.guardianContact,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get presentAddress => $composableBuilder(
    column: $table.presentAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get institution => $composableBuilder(
    column: $table.institution,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nationality => $composableBuilder(
    column: $table.nationality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get educationType => $composableBuilder(
    column: $table.educationType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get semester => $composableBuilder(
    column: $table.semester,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomNo => $composableBuilder(
    column: $table.roomNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bedNo => $composableBuilder(
    column: $table.bedNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get joiningDate => $composableBuilder(
    column: $table.joiningDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get leavingDate => $composableBuilder(
    column: $table.leavingDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get monthlyRent => $composableBuilder(
    column: $table.monthlyRent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get foodFee => $composableBuilder(
    column: $table.foodFee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get securityDeposit => $composableBuilder(
    column: $table.securityDeposit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get securityDepositStatus => $composableBuilder(
    column: $table.securityDepositStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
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

class $$StudentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get studentId =>
      $composableBuilder(column: $table.studentId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get fatherName => $composableBuilder(
    column: $table.fatherName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cnic =>
      $composableBuilder(column: $table.cnic, builder: (column) => column);

  GeneratedColumn<String> get contact =>
      $composableBuilder(column: $table.contact, builder: (column) => column);

  GeneratedColumn<String> get guardianContact => $composableBuilder(
    column: $table.guardianContact,
    builder: (column) => column,
  );

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get presentAddress => $composableBuilder(
    column: $table.presentAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get institution => $composableBuilder(
    column: $table.institution,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nationality => $composableBuilder(
    column: $table.nationality,
    builder: (column) => column,
  );

  GeneratedColumn<String> get educationType => $composableBuilder(
    column: $table.educationType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get semester =>
      $composableBuilder(column: $table.semester, builder: (column) => column);

  GeneratedColumn<String> get roomNo =>
      $composableBuilder(column: $table.roomNo, builder: (column) => column);

  GeneratedColumn<String> get bedNo =>
      $composableBuilder(column: $table.bedNo, builder: (column) => column);

  GeneratedColumn<DateTime> get joiningDate => $composableBuilder(
    column: $table.joiningDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get leavingDate => $composableBuilder(
    column: $table.leavingDate,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<StudentStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get monthlyRent => $composableBuilder(
    column: $table.monthlyRent,
    builder: (column) => column,
  );

  GeneratedColumn<double> get foodFee =>
      $composableBuilder(column: $table.foodFee, builder: (column) => column);

  GeneratedColumn<double> get securityDeposit => $composableBuilder(
    column: $table.securityDeposit,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DepositStatus, String>
  get securityDepositStatus => $composableBuilder(
    column: $table.securityDepositStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$StudentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudentsTable,
          Student,
          $$StudentsTableFilterComposer,
          $$StudentsTableOrderingComposer,
          $$StudentsTableAnnotationComposer,
          $$StudentsTableCreateCompanionBuilder,
          $$StudentsTableUpdateCompanionBuilder,
          (Student, BaseReferences<_$AppDatabase, $StudentsTable, Student>),
          Student,
          PrefetchHooks Function()
        > {
  $$StudentsTableTableManager(_$AppDatabase db, $StudentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> studentId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> fatherName = const Value.absent(),
                Value<String?> cnic = const Value.absent(),
                Value<String?> contact = const Value.absent(),
                Value<String?> guardianContact = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> presentAddress = const Value.absent(),
                Value<String?> institution = const Value.absent(),
                Value<String?> nationality = const Value.absent(),
                Value<String?> educationType = const Value.absent(),
                Value<String?> semester = const Value.absent(),
                Value<String?> roomNo = const Value.absent(),
                Value<String?> bedNo = const Value.absent(),
                Value<DateTime?> joiningDate = const Value.absent(),
                Value<DateTime?> leavingDate = const Value.absent(),
                Value<StudentStatus> status = const Value.absent(),
                Value<double> monthlyRent = const Value.absent(),
                Value<double> foodFee = const Value.absent(),
                Value<double> securityDeposit = const Value.absent(),
                Value<DepositStatus> securityDepositStatus =
                    const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => StudentsCompanion(
                id: id,
                studentId: studentId,
                name: name,
                fatherName: fatherName,
                cnic: cnic,
                contact: contact,
                guardianContact: guardianContact,
                address: address,
                presentAddress: presentAddress,
                institution: institution,
                nationality: nationality,
                educationType: educationType,
                semester: semester,
                roomNo: roomNo,
                bedNo: bedNo,
                joiningDate: joiningDate,
                leavingDate: leavingDate,
                status: status,
                monthlyRent: monthlyRent,
                foodFee: foodFee,
                securityDeposit: securityDeposit,
                securityDepositStatus: securityDepositStatus,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String studentId,
                required String name,
                Value<String?> fatherName = const Value.absent(),
                Value<String?> cnic = const Value.absent(),
                Value<String?> contact = const Value.absent(),
                Value<String?> guardianContact = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> presentAddress = const Value.absent(),
                Value<String?> institution = const Value.absent(),
                Value<String?> nationality = const Value.absent(),
                Value<String?> educationType = const Value.absent(),
                Value<String?> semester = const Value.absent(),
                Value<String?> roomNo = const Value.absent(),
                Value<String?> bedNo = const Value.absent(),
                Value<DateTime?> joiningDate = const Value.absent(),
                Value<DateTime?> leavingDate = const Value.absent(),
                Value<StudentStatus> status = const Value.absent(),
                Value<double> monthlyRent = const Value.absent(),
                Value<double> foodFee = const Value.absent(),
                Value<double> securityDeposit = const Value.absent(),
                Value<DepositStatus> securityDepositStatus =
                    const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => StudentsCompanion.insert(
                id: id,
                studentId: studentId,
                name: name,
                fatherName: fatherName,
                cnic: cnic,
                contact: contact,
                guardianContact: guardianContact,
                address: address,
                presentAddress: presentAddress,
                institution: institution,
                nationality: nationality,
                educationType: educationType,
                semester: semester,
                roomNo: roomNo,
                bedNo: bedNo,
                joiningDate: joiningDate,
                leavingDate: leavingDate,
                status: status,
                monthlyRent: monthlyRent,
                foodFee: foodFee,
                securityDeposit: securityDeposit,
                securityDepositStatus: securityDepositStatus,
                notes: notes,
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

typedef $$StudentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudentsTable,
      Student,
      $$StudentsTableFilterComposer,
      $$StudentsTableOrderingComposer,
      $$StudentsTableAnnotationComposer,
      $$StudentsTableCreateCompanionBuilder,
      $$StudentsTableUpdateCompanionBuilder,
      (Student, BaseReferences<_$AppDatabase, $StudentsTable, Student>),
      Student,
      PrefetchHooks Function()
    >;
typedef $$RoomsTableCreateCompanionBuilder =
    RoomsCompanion Function({
      Value<int> id,
      required String roomNo,
      Value<String?> floorSection,
      Value<int> totalBeds,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$RoomsTableUpdateCompanionBuilder =
    RoomsCompanion Function({
      Value<int> id,
      Value<String> roomNo,
      Value<String?> floorSection,
      Value<int> totalBeds,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$RoomsTableFilterComposer extends Composer<_$AppDatabase, $RoomsTable> {
  $$RoomsTableFilterComposer({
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

  ColumnFilters<String> get roomNo => $composableBuilder(
    column: $table.roomNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get floorSection => $composableBuilder(
    column: $table.floorSection,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalBeds => $composableBuilder(
    column: $table.totalBeds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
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

class $$RoomsTableOrderingComposer
    extends Composer<_$AppDatabase, $RoomsTable> {
  $$RoomsTableOrderingComposer({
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

  ColumnOrderings<String> get roomNo => $composableBuilder(
    column: $table.roomNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get floorSection => $composableBuilder(
    column: $table.floorSection,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalBeds => $composableBuilder(
    column: $table.totalBeds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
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

class $$RoomsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoomsTable> {
  $$RoomsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get roomNo =>
      $composableBuilder(column: $table.roomNo, builder: (column) => column);

  GeneratedColumn<String> get floorSection => $composableBuilder(
    column: $table.floorSection,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalBeds =>
      $composableBuilder(column: $table.totalBeds, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$RoomsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RoomsTable,
          Room,
          $$RoomsTableFilterComposer,
          $$RoomsTableOrderingComposer,
          $$RoomsTableAnnotationComposer,
          $$RoomsTableCreateCompanionBuilder,
          $$RoomsTableUpdateCompanionBuilder,
          (Room, BaseReferences<_$AppDatabase, $RoomsTable, Room>),
          Room,
          PrefetchHooks Function()
        > {
  $$RoomsTableTableManager(_$AppDatabase db, $RoomsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoomsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoomsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoomsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> roomNo = const Value.absent(),
                Value<String?> floorSection = const Value.absent(),
                Value<int> totalBeds = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => RoomsCompanion(
                id: id,
                roomNo: roomNo,
                floorSection: floorSection,
                totalBeds: totalBeds,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String roomNo,
                Value<String?> floorSection = const Value.absent(),
                Value<int> totalBeds = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => RoomsCompanion.insert(
                id: id,
                roomNo: roomNo,
                floorSection: floorSection,
                totalBeds: totalBeds,
                notes: notes,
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

typedef $$RoomsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RoomsTable,
      Room,
      $$RoomsTableFilterComposer,
      $$RoomsTableOrderingComposer,
      $$RoomsTableAnnotationComposer,
      $$RoomsTableCreateCompanionBuilder,
      $$RoomsTableUpdateCompanionBuilder,
      (Room, BaseReferences<_$AppDatabase, $RoomsTable, Room>),
      Room,
      PrefetchHooks Function()
    >;
typedef $$MonthlyBillsTableCreateCompanionBuilder =
    MonthlyBillsCompanion Function({
      Value<int> id,
      required String billingId,
      required DateTime month,
      required String studentId,
      required String studentNameSnapshot,
      Value<String?> roomNoSnapshot,
      Value<double> rent,
      Value<double> food,
      Value<double> others,
      Value<double> discount,
      Value<double> previousBalance,
      Value<double> totalBill,
      Value<double> received,
      Value<double> remaining,
      Value<PaymentStatus> paymentStatus,
      Value<String?> slipNo,
      Value<DateTime> billDate,
      Value<String?> remarks,
      Value<DateTime?> promisedPayDate,
      Value<String?> promisedNote,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$MonthlyBillsTableUpdateCompanionBuilder =
    MonthlyBillsCompanion Function({
      Value<int> id,
      Value<String> billingId,
      Value<DateTime> month,
      Value<String> studentId,
      Value<String> studentNameSnapshot,
      Value<String?> roomNoSnapshot,
      Value<double> rent,
      Value<double> food,
      Value<double> others,
      Value<double> discount,
      Value<double> previousBalance,
      Value<double> totalBill,
      Value<double> received,
      Value<double> remaining,
      Value<PaymentStatus> paymentStatus,
      Value<String?> slipNo,
      Value<DateTime> billDate,
      Value<String?> remarks,
      Value<DateTime?> promisedPayDate,
      Value<String?> promisedNote,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$MonthlyBillsTableFilterComposer
    extends Composer<_$AppDatabase, $MonthlyBillsTable> {
  $$MonthlyBillsTableFilterComposer({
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

  ColumnFilters<String> get billingId => $composableBuilder(
    column: $table.billingId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get studentNameSnapshot => $composableBuilder(
    column: $table.studentNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomNoSnapshot => $composableBuilder(
    column: $table.roomNoSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rent => $composableBuilder(
    column: $table.rent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get food => $composableBuilder(
    column: $table.food,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get others => $composableBuilder(
    column: $table.others,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get discount => $composableBuilder(
    column: $table.discount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get previousBalance => $composableBuilder(
    column: $table.previousBalance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalBill => $composableBuilder(
    column: $table.totalBill,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get received => $composableBuilder(
    column: $table.received,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get remaining => $composableBuilder(
    column: $table.remaining,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PaymentStatus, PaymentStatus, String>
  get paymentStatus => $composableBuilder(
    column: $table.paymentStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get slipNo => $composableBuilder(
    column: $table.slipNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get billDate => $composableBuilder(
    column: $table.billDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get promisedPayDate => $composableBuilder(
    column: $table.promisedPayDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get promisedNote => $composableBuilder(
    column: $table.promisedNote,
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

class $$MonthlyBillsTableOrderingComposer
    extends Composer<_$AppDatabase, $MonthlyBillsTable> {
  $$MonthlyBillsTableOrderingComposer({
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

  ColumnOrderings<String> get billingId => $composableBuilder(
    column: $table.billingId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get studentNameSnapshot => $composableBuilder(
    column: $table.studentNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomNoSnapshot => $composableBuilder(
    column: $table.roomNoSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rent => $composableBuilder(
    column: $table.rent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get food => $composableBuilder(
    column: $table.food,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get others => $composableBuilder(
    column: $table.others,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get discount => $composableBuilder(
    column: $table.discount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get previousBalance => $composableBuilder(
    column: $table.previousBalance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalBill => $composableBuilder(
    column: $table.totalBill,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get received => $composableBuilder(
    column: $table.received,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get remaining => $composableBuilder(
    column: $table.remaining,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentStatus => $composableBuilder(
    column: $table.paymentStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slipNo => $composableBuilder(
    column: $table.slipNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get billDate => $composableBuilder(
    column: $table.billDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get promisedPayDate => $composableBuilder(
    column: $table.promisedPayDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get promisedNote => $composableBuilder(
    column: $table.promisedNote,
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

class $$MonthlyBillsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MonthlyBillsTable> {
  $$MonthlyBillsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get billingId =>
      $composableBuilder(column: $table.billingId, builder: (column) => column);

  GeneratedColumn<DateTime> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  GeneratedColumn<String> get studentId =>
      $composableBuilder(column: $table.studentId, builder: (column) => column);

  GeneratedColumn<String> get studentNameSnapshot => $composableBuilder(
    column: $table.studentNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get roomNoSnapshot => $composableBuilder(
    column: $table.roomNoSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<double> get rent =>
      $composableBuilder(column: $table.rent, builder: (column) => column);

  GeneratedColumn<double> get food =>
      $composableBuilder(column: $table.food, builder: (column) => column);

  GeneratedColumn<double> get others =>
      $composableBuilder(column: $table.others, builder: (column) => column);

  GeneratedColumn<double> get discount =>
      $composableBuilder(column: $table.discount, builder: (column) => column);

  GeneratedColumn<double> get previousBalance => $composableBuilder(
    column: $table.previousBalance,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalBill =>
      $composableBuilder(column: $table.totalBill, builder: (column) => column);

  GeneratedColumn<double> get received =>
      $composableBuilder(column: $table.received, builder: (column) => column);

  GeneratedColumn<double> get remaining =>
      $composableBuilder(column: $table.remaining, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PaymentStatus, String> get paymentStatus =>
      $composableBuilder(
        column: $table.paymentStatus,
        builder: (column) => column,
      );

  GeneratedColumn<String> get slipNo =>
      $composableBuilder(column: $table.slipNo, builder: (column) => column);

  GeneratedColumn<DateTime> get billDate =>
      $composableBuilder(column: $table.billDate, builder: (column) => column);

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  GeneratedColumn<DateTime> get promisedPayDate => $composableBuilder(
    column: $table.promisedPayDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get promisedNote => $composableBuilder(
    column: $table.promisedNote,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$MonthlyBillsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MonthlyBillsTable,
          MonthlyBill,
          $$MonthlyBillsTableFilterComposer,
          $$MonthlyBillsTableOrderingComposer,
          $$MonthlyBillsTableAnnotationComposer,
          $$MonthlyBillsTableCreateCompanionBuilder,
          $$MonthlyBillsTableUpdateCompanionBuilder,
          (
            MonthlyBill,
            BaseReferences<_$AppDatabase, $MonthlyBillsTable, MonthlyBill>,
          ),
          MonthlyBill,
          PrefetchHooks Function()
        > {
  $$MonthlyBillsTableTableManager(_$AppDatabase db, $MonthlyBillsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MonthlyBillsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MonthlyBillsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MonthlyBillsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> billingId = const Value.absent(),
                Value<DateTime> month = const Value.absent(),
                Value<String> studentId = const Value.absent(),
                Value<String> studentNameSnapshot = const Value.absent(),
                Value<String?> roomNoSnapshot = const Value.absent(),
                Value<double> rent = const Value.absent(),
                Value<double> food = const Value.absent(),
                Value<double> others = const Value.absent(),
                Value<double> discount = const Value.absent(),
                Value<double> previousBalance = const Value.absent(),
                Value<double> totalBill = const Value.absent(),
                Value<double> received = const Value.absent(),
                Value<double> remaining = const Value.absent(),
                Value<PaymentStatus> paymentStatus = const Value.absent(),
                Value<String?> slipNo = const Value.absent(),
                Value<DateTime> billDate = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<DateTime?> promisedPayDate = const Value.absent(),
                Value<String?> promisedNote = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => MonthlyBillsCompanion(
                id: id,
                billingId: billingId,
                month: month,
                studentId: studentId,
                studentNameSnapshot: studentNameSnapshot,
                roomNoSnapshot: roomNoSnapshot,
                rent: rent,
                food: food,
                others: others,
                discount: discount,
                previousBalance: previousBalance,
                totalBill: totalBill,
                received: received,
                remaining: remaining,
                paymentStatus: paymentStatus,
                slipNo: slipNo,
                billDate: billDate,
                remarks: remarks,
                promisedPayDate: promisedPayDate,
                promisedNote: promisedNote,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String billingId,
                required DateTime month,
                required String studentId,
                required String studentNameSnapshot,
                Value<String?> roomNoSnapshot = const Value.absent(),
                Value<double> rent = const Value.absent(),
                Value<double> food = const Value.absent(),
                Value<double> others = const Value.absent(),
                Value<double> discount = const Value.absent(),
                Value<double> previousBalance = const Value.absent(),
                Value<double> totalBill = const Value.absent(),
                Value<double> received = const Value.absent(),
                Value<double> remaining = const Value.absent(),
                Value<PaymentStatus> paymentStatus = const Value.absent(),
                Value<String?> slipNo = const Value.absent(),
                Value<DateTime> billDate = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<DateTime?> promisedPayDate = const Value.absent(),
                Value<String?> promisedNote = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => MonthlyBillsCompanion.insert(
                id: id,
                billingId: billingId,
                month: month,
                studentId: studentId,
                studentNameSnapshot: studentNameSnapshot,
                roomNoSnapshot: roomNoSnapshot,
                rent: rent,
                food: food,
                others: others,
                discount: discount,
                previousBalance: previousBalance,
                totalBill: totalBill,
                received: received,
                remaining: remaining,
                paymentStatus: paymentStatus,
                slipNo: slipNo,
                billDate: billDate,
                remarks: remarks,
                promisedPayDate: promisedPayDate,
                promisedNote: promisedNote,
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

typedef $$MonthlyBillsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MonthlyBillsTable,
      MonthlyBill,
      $$MonthlyBillsTableFilterComposer,
      $$MonthlyBillsTableOrderingComposer,
      $$MonthlyBillsTableAnnotationComposer,
      $$MonthlyBillsTableCreateCompanionBuilder,
      $$MonthlyBillsTableUpdateCompanionBuilder,
      (
        MonthlyBill,
        BaseReferences<_$AppDatabase, $MonthlyBillsTable, MonthlyBill>,
      ),
      MonthlyBill,
      PrefetchHooks Function()
    >;
typedef $$PaymentsTableCreateCompanionBuilder =
    PaymentsCompanion Function({
      Value<int> id,
      required String paymentId,
      Value<DateTime> date,
      required String studentId,
      required String studentNameSnapshot,
      required DateTime month,
      required double amountPaid,
      Value<PaymentMethod> paymentMethod,
      Value<String?> receivedBy,
      required String receiptNo,
      Value<String?> sNo,
      Value<String?> remarks,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$PaymentsTableUpdateCompanionBuilder =
    PaymentsCompanion Function({
      Value<int> id,
      Value<String> paymentId,
      Value<DateTime> date,
      Value<String> studentId,
      Value<String> studentNameSnapshot,
      Value<DateTime> month,
      Value<double> amountPaid,
      Value<PaymentMethod> paymentMethod,
      Value<String?> receivedBy,
      Value<String> receiptNo,
      Value<String?> sNo,
      Value<String?> remarks,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$PaymentsTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableFilterComposer({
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

  ColumnFilters<String> get paymentId => $composableBuilder(
    column: $table.paymentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get studentNameSnapshot => $composableBuilder(
    column: $table.studentNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amountPaid => $composableBuilder(
    column: $table.amountPaid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PaymentMethod, PaymentMethod, String>
  get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get receivedBy => $composableBuilder(
    column: $table.receivedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiptNo => $composableBuilder(
    column: $table.receiptNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sNo => $composableBuilder(
    column: $table.sNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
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

class $$PaymentsTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableOrderingComposer({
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

  ColumnOrderings<String> get paymentId => $composableBuilder(
    column: $table.paymentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get studentNameSnapshot => $composableBuilder(
    column: $table.studentNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amountPaid => $composableBuilder(
    column: $table.amountPaid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receivedBy => $composableBuilder(
    column: $table.receivedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiptNo => $composableBuilder(
    column: $table.receiptNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sNo => $composableBuilder(
    column: $table.sNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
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

class $$PaymentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get paymentId =>
      $composableBuilder(column: $table.paymentId, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get studentId =>
      $composableBuilder(column: $table.studentId, builder: (column) => column);

  GeneratedColumn<String> get studentNameSnapshot => $composableBuilder(
    column: $table.studentNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  GeneratedColumn<double> get amountPaid => $composableBuilder(
    column: $table.amountPaid,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<PaymentMethod, String> get paymentMethod =>
      $composableBuilder(
        column: $table.paymentMethod,
        builder: (column) => column,
      );

  GeneratedColumn<String> get receivedBy => $composableBuilder(
    column: $table.receivedBy,
    builder: (column) => column,
  );

  GeneratedColumn<String> get receiptNo =>
      $composableBuilder(column: $table.receiptNo, builder: (column) => column);

  GeneratedColumn<String> get sNo =>
      $composableBuilder(column: $table.sNo, builder: (column) => column);

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$PaymentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaymentsTable,
          Payment,
          $$PaymentsTableFilterComposer,
          $$PaymentsTableOrderingComposer,
          $$PaymentsTableAnnotationComposer,
          $$PaymentsTableCreateCompanionBuilder,
          $$PaymentsTableUpdateCompanionBuilder,
          (Payment, BaseReferences<_$AppDatabase, $PaymentsTable, Payment>),
          Payment,
          PrefetchHooks Function()
        > {
  $$PaymentsTableTableManager(_$AppDatabase db, $PaymentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaymentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaymentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> paymentId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> studentId = const Value.absent(),
                Value<String> studentNameSnapshot = const Value.absent(),
                Value<DateTime> month = const Value.absent(),
                Value<double> amountPaid = const Value.absent(),
                Value<PaymentMethod> paymentMethod = const Value.absent(),
                Value<String?> receivedBy = const Value.absent(),
                Value<String> receiptNo = const Value.absent(),
                Value<String?> sNo = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => PaymentsCompanion(
                id: id,
                paymentId: paymentId,
                date: date,
                studentId: studentId,
                studentNameSnapshot: studentNameSnapshot,
                month: month,
                amountPaid: amountPaid,
                paymentMethod: paymentMethod,
                receivedBy: receivedBy,
                receiptNo: receiptNo,
                sNo: sNo,
                remarks: remarks,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String paymentId,
                Value<DateTime> date = const Value.absent(),
                required String studentId,
                required String studentNameSnapshot,
                required DateTime month,
                required double amountPaid,
                Value<PaymentMethod> paymentMethod = const Value.absent(),
                Value<String?> receivedBy = const Value.absent(),
                required String receiptNo,
                Value<String?> sNo = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => PaymentsCompanion.insert(
                id: id,
                paymentId: paymentId,
                date: date,
                studentId: studentId,
                studentNameSnapshot: studentNameSnapshot,
                month: month,
                amountPaid: amountPaid,
                paymentMethod: paymentMethod,
                receivedBy: receivedBy,
                receiptNo: receiptNo,
                sNo: sNo,
                remarks: remarks,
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

typedef $$PaymentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaymentsTable,
      Payment,
      $$PaymentsTableFilterComposer,
      $$PaymentsTableOrderingComposer,
      $$PaymentsTableAnnotationComposer,
      $$PaymentsTableCreateCompanionBuilder,
      $$PaymentsTableUpdateCompanionBuilder,
      (Payment, BaseReferences<_$AppDatabase, $PaymentsTable, Payment>),
      Payment,
      PrefetchHooks Function()
    >;
typedef $$ExpensesTableCreateCompanionBuilder =
    ExpensesCompanion Function({
      Value<int> id,
      required String expenseId,
      Value<DateTime> date,
      required String category,
      Value<String?> description,
      required double amount,
      Value<String?> paidBy,
      Value<PaymentMethod> paymentMethod,
      Value<String?> remarks,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$ExpensesTableUpdateCompanionBuilder =
    ExpensesCompanion Function({
      Value<int> id,
      Value<String> expenseId,
      Value<DateTime> date,
      Value<String> category,
      Value<String?> description,
      Value<double> amount,
      Value<String?> paidBy,
      Value<PaymentMethod> paymentMethod,
      Value<String?> remarks,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$ExpensesTableFilterComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableFilterComposer({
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

  ColumnFilters<String> get expenseId => $composableBuilder(
    column: $table.expenseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paidBy => $composableBuilder(
    column: $table.paidBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PaymentMethod, PaymentMethod, String>
  get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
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

class $$ExpensesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableOrderingComposer({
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

  ColumnOrderings<String> get expenseId => $composableBuilder(
    column: $table.expenseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paidBy => $composableBuilder(
    column: $table.paidBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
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

class $$ExpensesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get expenseId =>
      $composableBuilder(column: $table.expenseId, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get paidBy =>
      $composableBuilder(column: $table.paidBy, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PaymentMethod, String> get paymentMethod =>
      $composableBuilder(
        column: $table.paymentMethod,
        builder: (column) => column,
      );

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ExpensesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExpensesTable,
          Expense,
          $$ExpensesTableFilterComposer,
          $$ExpensesTableOrderingComposer,
          $$ExpensesTableAnnotationComposer,
          $$ExpensesTableCreateCompanionBuilder,
          $$ExpensesTableUpdateCompanionBuilder,
          (Expense, BaseReferences<_$AppDatabase, $ExpensesTable, Expense>),
          Expense,
          PrefetchHooks Function()
        > {
  $$ExpensesTableTableManager(_$AppDatabase db, $ExpensesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpensesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpensesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpensesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> expenseId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String?> paidBy = const Value.absent(),
                Value<PaymentMethod> paymentMethod = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ExpensesCompanion(
                id: id,
                expenseId: expenseId,
                date: date,
                category: category,
                description: description,
                amount: amount,
                paidBy: paidBy,
                paymentMethod: paymentMethod,
                remarks: remarks,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String expenseId,
                Value<DateTime> date = const Value.absent(),
                required String category,
                Value<String?> description = const Value.absent(),
                required double amount,
                Value<String?> paidBy = const Value.absent(),
                Value<PaymentMethod> paymentMethod = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ExpensesCompanion.insert(
                id: id,
                expenseId: expenseId,
                date: date,
                category: category,
                description: description,
                amount: amount,
                paidBy: paidBy,
                paymentMethod: paymentMethod,
                remarks: remarks,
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

typedef $$ExpensesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExpensesTable,
      Expense,
      $$ExpensesTableFilterComposer,
      $$ExpensesTableOrderingComposer,
      $$ExpensesTableAnnotationComposer,
      $$ExpensesTableCreateCompanionBuilder,
      $$ExpensesTableUpdateCompanionBuilder,
      (Expense, BaseReferences<_$AppDatabase, $ExpensesTable, Expense>),
      Expense,
      PrefetchHooks Function()
    >;
typedef $$StaffUsersTableCreateCompanionBuilder =
    StaffUsersCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> email,
      Value<String?> phone,
      required String username,
      required String passwordHash,
      required String salt,
      Value<UserRole> role,
      Value<UserStatus> status,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$StaffUsersTableUpdateCompanionBuilder =
    StaffUsersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> email,
      Value<String?> phone,
      Value<String> username,
      Value<String> passwordHash,
      Value<String> salt,
      Value<UserRole> role,
      Value<UserStatus> status,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$StaffUsersTableFilterComposer
    extends Composer<_$AppDatabase, $StaffUsersTable> {
  $$StaffUsersTableFilterComposer({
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

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<UserRole, UserRole, String> get role =>
      $composableBuilder(
        column: $table.role,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<UserStatus, UserStatus, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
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

class $$StaffUsersTableOrderingComposer
    extends Composer<_$AppDatabase, $StaffUsersTable> {
  $$StaffUsersTableOrderingComposer({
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

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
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

class $$StaffUsersTableAnnotationComposer
    extends Composer<_$AppDatabase, $StaffUsersTable> {
  $$StaffUsersTableAnnotationComposer({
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

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get salt =>
      $composableBuilder(column: $table.salt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<UserRole, String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumnWithTypeConverter<UserStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$StaffUsersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StaffUsersTable,
          StaffUser,
          $$StaffUsersTableFilterComposer,
          $$StaffUsersTableOrderingComposer,
          $$StaffUsersTableAnnotationComposer,
          $$StaffUsersTableCreateCompanionBuilder,
          $$StaffUsersTableUpdateCompanionBuilder,
          (
            StaffUser,
            BaseReferences<_$AppDatabase, $StaffUsersTable, StaffUser>,
          ),
          StaffUser,
          PrefetchHooks Function()
        > {
  $$StaffUsersTableTableManager(_$AppDatabase db, $StaffUsersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StaffUsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StaffUsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StaffUsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String> passwordHash = const Value.absent(),
                Value<String> salt = const Value.absent(),
                Value<UserRole> role = const Value.absent(),
                Value<UserStatus> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => StaffUsersCompanion(
                id: id,
                name: name,
                email: email,
                phone: phone,
                username: username,
                passwordHash: passwordHash,
                salt: salt,
                role: role,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> email = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                required String username,
                required String passwordHash,
                required String salt,
                Value<UserRole> role = const Value.absent(),
                Value<UserStatus> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => StaffUsersCompanion.insert(
                id: id,
                name: name,
                email: email,
                phone: phone,
                username: username,
                passwordHash: passwordHash,
                salt: salt,
                role: role,
                status: status,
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

typedef $$StaffUsersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StaffUsersTable,
      StaffUser,
      $$StaffUsersTableFilterComposer,
      $$StaffUsersTableOrderingComposer,
      $$StaffUsersTableAnnotationComposer,
      $$StaffUsersTableCreateCompanionBuilder,
      $$StaffUsersTableUpdateCompanionBuilder,
      (StaffUser, BaseReferences<_$AppDatabase, $StaffUsersTable, StaffUser>),
      StaffUser,
      PrefetchHooks Function()
    >;
typedef $$StudentDocumentsTableCreateCompanionBuilder =
    StudentDocumentsCompanion Function({
      Value<int> id,
      required String studentId,
      required DocumentType documentType,
      required String fileName,
      required String filePath,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });
typedef $$StudentDocumentsTableUpdateCompanionBuilder =
    StudentDocumentsCompanion Function({
      Value<int> id,
      Value<String> studentId,
      Value<DocumentType> documentType,
      Value<String> fileName,
      Value<String> filePath,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });

class $$StudentDocumentsTableFilterComposer
    extends Composer<_$AppDatabase, $StudentDocumentsTable> {
  $$StudentDocumentsTableFilterComposer({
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

  ColumnFilters<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DocumentType, DocumentType, String>
  get documentType => $composableBuilder(
    column: $table.documentType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StudentDocumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentDocumentsTable> {
  $$StudentDocumentsTableOrderingComposer({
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

  ColumnOrderings<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get documentType => $composableBuilder(
    column: $table.documentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StudentDocumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentDocumentsTable> {
  $$StudentDocumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get studentId =>
      $composableBuilder(column: $table.studentId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DocumentType, String> get documentType =>
      $composableBuilder(
        column: $table.documentType,
        builder: (column) => column,
      );

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$StudentDocumentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StudentDocumentsTable,
          StudentDocument,
          $$StudentDocumentsTableFilterComposer,
          $$StudentDocumentsTableOrderingComposer,
          $$StudentDocumentsTableAnnotationComposer,
          $$StudentDocumentsTableCreateCompanionBuilder,
          $$StudentDocumentsTableUpdateCompanionBuilder,
          (
            StudentDocument,
            BaseReferences<
              _$AppDatabase,
              $StudentDocumentsTable,
              StudentDocument
            >,
          ),
          StudentDocument,
          PrefetchHooks Function()
        > {
  $$StudentDocumentsTableTableManager(
    _$AppDatabase db,
    $StudentDocumentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudentDocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudentDocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudentDocumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> studentId = const Value.absent(),
                Value<DocumentType> documentType = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<String> filePath = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => StudentDocumentsCompanion(
                id: id,
                studentId: studentId,
                documentType: documentType,
                fileName: fileName,
                filePath: filePath,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String studentId,
                required DocumentType documentType,
                required String fileName,
                required String filePath,
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => StudentDocumentsCompanion.insert(
                id: id,
                studentId: studentId,
                documentType: documentType,
                fileName: fileName,
                filePath: filePath,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StudentDocumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StudentDocumentsTable,
      StudentDocument,
      $$StudentDocumentsTableFilterComposer,
      $$StudentDocumentsTableOrderingComposer,
      $$StudentDocumentsTableAnnotationComposer,
      $$StudentDocumentsTableCreateCompanionBuilder,
      $$StudentDocumentsTableUpdateCompanionBuilder,
      (
        StudentDocument,
        BaseReferences<_$AppDatabase, $StudentDocumentsTable, StudentDocument>,
      ),
      StudentDocument,
      PrefetchHooks Function()
    >;
typedef $$ComplaintsTableCreateCompanionBuilder =
    ComplaintsCompanion Function({
      Value<int> id,
      required String complaintId,
      Value<String?> studentId,
      Value<String?> roomNo,
      required String title,
      Value<String?> description,
      Value<ComplaintPriority> priority,
      Value<ComplaintStatus> status,
      Value<String?> assignedTo,
      Value<DateTime> createdAt,
      Value<DateTime?> resolvedAt,
      Value<String?> remarks,
    });
typedef $$ComplaintsTableUpdateCompanionBuilder =
    ComplaintsCompanion Function({
      Value<int> id,
      Value<String> complaintId,
      Value<String?> studentId,
      Value<String?> roomNo,
      Value<String> title,
      Value<String?> description,
      Value<ComplaintPriority> priority,
      Value<ComplaintStatus> status,
      Value<String?> assignedTo,
      Value<DateTime> createdAt,
      Value<DateTime?> resolvedAt,
      Value<String?> remarks,
    });

class $$ComplaintsTableFilterComposer
    extends Composer<_$AppDatabase, $ComplaintsTable> {
  $$ComplaintsTableFilterComposer({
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

  ColumnFilters<String> get complaintId => $composableBuilder(
    column: $table.complaintId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomNo => $composableBuilder(
    column: $table.roomNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ComplaintPriority, ComplaintPriority, String>
  get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<ComplaintStatus, ComplaintStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get assignedTo => $composableBuilder(
    column: $table.assignedTo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ComplaintsTableOrderingComposer
    extends Composer<_$AppDatabase, $ComplaintsTable> {
  $$ComplaintsTableOrderingComposer({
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

  ColumnOrderings<String> get complaintId => $composableBuilder(
    column: $table.complaintId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomNo => $composableBuilder(
    column: $table.roomNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assignedTo => $composableBuilder(
    column: $table.assignedTo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ComplaintsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ComplaintsTable> {
  $$ComplaintsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get complaintId => $composableBuilder(
    column: $table.complaintId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get studentId =>
      $composableBuilder(column: $table.studentId, builder: (column) => column);

  GeneratedColumn<String> get roomNo =>
      $composableBuilder(column: $table.roomNo, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<ComplaintPriority, String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ComplaintStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get assignedTo => $composableBuilder(
    column: $table.assignedTo,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);
}

class $$ComplaintsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ComplaintsTable,
          Complaint,
          $$ComplaintsTableFilterComposer,
          $$ComplaintsTableOrderingComposer,
          $$ComplaintsTableAnnotationComposer,
          $$ComplaintsTableCreateCompanionBuilder,
          $$ComplaintsTableUpdateCompanionBuilder,
          (
            Complaint,
            BaseReferences<_$AppDatabase, $ComplaintsTable, Complaint>,
          ),
          Complaint,
          PrefetchHooks Function()
        > {
  $$ComplaintsTableTableManager(_$AppDatabase db, $ComplaintsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ComplaintsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ComplaintsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ComplaintsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> complaintId = const Value.absent(),
                Value<String?> studentId = const Value.absent(),
                Value<String?> roomNo = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<ComplaintPriority> priority = const Value.absent(),
                Value<ComplaintStatus> status = const Value.absent(),
                Value<String?> assignedTo = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> resolvedAt = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
              }) => ComplaintsCompanion(
                id: id,
                complaintId: complaintId,
                studentId: studentId,
                roomNo: roomNo,
                title: title,
                description: description,
                priority: priority,
                status: status,
                assignedTo: assignedTo,
                createdAt: createdAt,
                resolvedAt: resolvedAt,
                remarks: remarks,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String complaintId,
                Value<String?> studentId = const Value.absent(),
                Value<String?> roomNo = const Value.absent(),
                required String title,
                Value<String?> description = const Value.absent(),
                Value<ComplaintPriority> priority = const Value.absent(),
                Value<ComplaintStatus> status = const Value.absent(),
                Value<String?> assignedTo = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> resolvedAt = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
              }) => ComplaintsCompanion.insert(
                id: id,
                complaintId: complaintId,
                studentId: studentId,
                roomNo: roomNo,
                title: title,
                description: description,
                priority: priority,
                status: status,
                assignedTo: assignedTo,
                createdAt: createdAt,
                resolvedAt: resolvedAt,
                remarks: remarks,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ComplaintsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ComplaintsTable,
      Complaint,
      $$ComplaintsTableFilterComposer,
      $$ComplaintsTableOrderingComposer,
      $$ComplaintsTableAnnotationComposer,
      $$ComplaintsTableCreateCompanionBuilder,
      $$ComplaintsTableUpdateCompanionBuilder,
      (Complaint, BaseReferences<_$AppDatabase, $ComplaintsTable, Complaint>),
      Complaint,
      PrefetchHooks Function()
    >;
typedef $$InventoryItemsTableCreateCompanionBuilder =
    InventoryItemsCompanion Function({
      Value<int> id,
      required String itemId,
      required String itemName,
      required String category,
      Value<int> quantity,
      Value<AssetCondition> condition,
      Value<String?> assignedRoomNo,
      Value<DateTime?> purchaseDate,
      Value<double?> purchasePrice,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$InventoryItemsTableUpdateCompanionBuilder =
    InventoryItemsCompanion Function({
      Value<int> id,
      Value<String> itemId,
      Value<String> itemName,
      Value<String> category,
      Value<int> quantity,
      Value<AssetCondition> condition,
      Value<String?> assignedRoomNo,
      Value<DateTime?> purchaseDate,
      Value<double?> purchasePrice,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$InventoryItemsTableFilterComposer
    extends Composer<_$AppDatabase, $InventoryItemsTable> {
  $$InventoryItemsTableFilterComposer({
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

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<AssetCondition, AssetCondition, String>
  get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get assignedRoomNo => $composableBuilder(
    column: $table.assignedRoomNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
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

class $$InventoryItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $InventoryItemsTable> {
  $$InventoryItemsTableOrderingComposer({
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

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assignedRoomNo => $composableBuilder(
    column: $table.assignedRoomNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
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

class $$InventoryItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InventoryItemsTable> {
  $$InventoryItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AssetCondition, String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<String> get assignedRoomNo => $composableBuilder(
    column: $table.assignedRoomNo,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$InventoryItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InventoryItemsTable,
          InventoryItem,
          $$InventoryItemsTableFilterComposer,
          $$InventoryItemsTableOrderingComposer,
          $$InventoryItemsTableAnnotationComposer,
          $$InventoryItemsTableCreateCompanionBuilder,
          $$InventoryItemsTableUpdateCompanionBuilder,
          (
            InventoryItem,
            BaseReferences<_$AppDatabase, $InventoryItemsTable, InventoryItem>,
          ),
          InventoryItem,
          PrefetchHooks Function()
        > {
  $$InventoryItemsTableTableManager(
    _$AppDatabase db,
    $InventoryItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InventoryItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InventoryItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InventoryItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<AssetCondition> condition = const Value.absent(),
                Value<String?> assignedRoomNo = const Value.absent(),
                Value<DateTime?> purchaseDate = const Value.absent(),
                Value<double?> purchasePrice = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => InventoryItemsCompanion(
                id: id,
                itemId: itemId,
                itemName: itemName,
                category: category,
                quantity: quantity,
                condition: condition,
                assignedRoomNo: assignedRoomNo,
                purchaseDate: purchaseDate,
                purchasePrice: purchasePrice,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String itemId,
                required String itemName,
                required String category,
                Value<int> quantity = const Value.absent(),
                Value<AssetCondition> condition = const Value.absent(),
                Value<String?> assignedRoomNo = const Value.absent(),
                Value<DateTime?> purchaseDate = const Value.absent(),
                Value<double?> purchasePrice = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => InventoryItemsCompanion.insert(
                id: id,
                itemId: itemId,
                itemName: itemName,
                category: category,
                quantity: quantity,
                condition: condition,
                assignedRoomNo: assignedRoomNo,
                purchaseDate: purchaseDate,
                purchasePrice: purchasePrice,
                notes: notes,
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

typedef $$InventoryItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InventoryItemsTable,
      InventoryItem,
      $$InventoryItemsTableFilterComposer,
      $$InventoryItemsTableOrderingComposer,
      $$InventoryItemsTableAnnotationComposer,
      $$InventoryItemsTableCreateCompanionBuilder,
      $$InventoryItemsTableUpdateCompanionBuilder,
      (
        InventoryItem,
        BaseReferences<_$AppDatabase, $InventoryItemsTable, InventoryItem>,
      ),
      InventoryItem,
      PrefetchHooks Function()
    >;
typedef $$VisitorLogsTableCreateCompanionBuilder =
    VisitorLogsCompanion Function({
      Value<int> id,
      required String visitorName,
      Value<String?> visitorContact,
      Value<String?> studentId,
      Value<String?> purpose,
      Value<DateTime> checkInTime,
      Value<DateTime?> checkOutTime,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });
typedef $$VisitorLogsTableUpdateCompanionBuilder =
    VisitorLogsCompanion Function({
      Value<int> id,
      Value<String> visitorName,
      Value<String?> visitorContact,
      Value<String?> studentId,
      Value<String?> purpose,
      Value<DateTime> checkInTime,
      Value<DateTime?> checkOutTime,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });

class $$VisitorLogsTableFilterComposer
    extends Composer<_$AppDatabase, $VisitorLogsTable> {
  $$VisitorLogsTableFilterComposer({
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

  ColumnFilters<String> get visitorName => $composableBuilder(
    column: $table.visitorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get visitorContact => $composableBuilder(
    column: $table.visitorContact,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get purpose => $composableBuilder(
    column: $table.purpose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get checkInTime => $composableBuilder(
    column: $table.checkInTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get checkOutTime => $composableBuilder(
    column: $table.checkOutTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VisitorLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $VisitorLogsTable> {
  $$VisitorLogsTableOrderingComposer({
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

  ColumnOrderings<String> get visitorName => $composableBuilder(
    column: $table.visitorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get visitorContact => $composableBuilder(
    column: $table.visitorContact,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purpose => $composableBuilder(
    column: $table.purpose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get checkInTime => $composableBuilder(
    column: $table.checkInTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get checkOutTime => $composableBuilder(
    column: $table.checkOutTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VisitorLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VisitorLogsTable> {
  $$VisitorLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get visitorName => $composableBuilder(
    column: $table.visitorName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get visitorContact => $composableBuilder(
    column: $table.visitorContact,
    builder: (column) => column,
  );

  GeneratedColumn<String> get studentId =>
      $composableBuilder(column: $table.studentId, builder: (column) => column);

  GeneratedColumn<String> get purpose =>
      $composableBuilder(column: $table.purpose, builder: (column) => column);

  GeneratedColumn<DateTime> get checkInTime => $composableBuilder(
    column: $table.checkInTime,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get checkOutTime => $composableBuilder(
    column: $table.checkOutTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$VisitorLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VisitorLogsTable,
          VisitorLog,
          $$VisitorLogsTableFilterComposer,
          $$VisitorLogsTableOrderingComposer,
          $$VisitorLogsTableAnnotationComposer,
          $$VisitorLogsTableCreateCompanionBuilder,
          $$VisitorLogsTableUpdateCompanionBuilder,
          (
            VisitorLog,
            BaseReferences<_$AppDatabase, $VisitorLogsTable, VisitorLog>,
          ),
          VisitorLog,
          PrefetchHooks Function()
        > {
  $$VisitorLogsTableTableManager(_$AppDatabase db, $VisitorLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VisitorLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VisitorLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VisitorLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> visitorName = const Value.absent(),
                Value<String?> visitorContact = const Value.absent(),
                Value<String?> studentId = const Value.absent(),
                Value<String?> purpose = const Value.absent(),
                Value<DateTime> checkInTime = const Value.absent(),
                Value<DateTime?> checkOutTime = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => VisitorLogsCompanion(
                id: id,
                visitorName: visitorName,
                visitorContact: visitorContact,
                studentId: studentId,
                purpose: purpose,
                checkInTime: checkInTime,
                checkOutTime: checkOutTime,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String visitorName,
                Value<String?> visitorContact = const Value.absent(),
                Value<String?> studentId = const Value.absent(),
                Value<String?> purpose = const Value.absent(),
                Value<DateTime> checkInTime = const Value.absent(),
                Value<DateTime?> checkOutTime = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => VisitorLogsCompanion.insert(
                id: id,
                visitorName: visitorName,
                visitorContact: visitorContact,
                studentId: studentId,
                purpose: purpose,
                checkInTime: checkInTime,
                checkOutTime: checkOutTime,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VisitorLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VisitorLogsTable,
      VisitorLog,
      $$VisitorLogsTableFilterComposer,
      $$VisitorLogsTableOrderingComposer,
      $$VisitorLogsTableAnnotationComposer,
      $$VisitorLogsTableCreateCompanionBuilder,
      $$VisitorLogsTableUpdateCompanionBuilder,
      (
        VisitorLog,
        BaseReferences<_$AppDatabase, $VisitorLogsTable, VisitorLog>,
      ),
      VisitorLog,
      PrefetchHooks Function()
    >;
typedef $$LeaveLogsTableCreateCompanionBuilder =
    LeaveLogsCompanion Function({
      Value<int> id,
      required String studentId,
      Value<String?> leaveType,
      Value<DateTime?> fromDate,
      Value<DateTime?> toDate,
      Value<String?> reason,
      Value<String?> approvedBy,
      Value<LeaveStatus> status,
      Value<String?> remarks,
      Value<DateTime> createdAt,
    });
typedef $$LeaveLogsTableUpdateCompanionBuilder =
    LeaveLogsCompanion Function({
      Value<int> id,
      Value<String> studentId,
      Value<String?> leaveType,
      Value<DateTime?> fromDate,
      Value<DateTime?> toDate,
      Value<String?> reason,
      Value<String?> approvedBy,
      Value<LeaveStatus> status,
      Value<String?> remarks,
      Value<DateTime> createdAt,
    });

class $$LeaveLogsTableFilterComposer
    extends Composer<_$AppDatabase, $LeaveLogsTable> {
  $$LeaveLogsTableFilterComposer({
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

  ColumnFilters<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get leaveType => $composableBuilder(
    column: $table.leaveType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fromDate => $composableBuilder(
    column: $table.fromDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get toDate => $composableBuilder(
    column: $table.toDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get approvedBy => $composableBuilder(
    column: $table.approvedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LeaveStatus, LeaveStatus, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LeaveLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $LeaveLogsTable> {
  $$LeaveLogsTableOrderingComposer({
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

  ColumnOrderings<String> get studentId => $composableBuilder(
    column: $table.studentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get leaveType => $composableBuilder(
    column: $table.leaveType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fromDate => $composableBuilder(
    column: $table.fromDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get toDate => $composableBuilder(
    column: $table.toDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get approvedBy => $composableBuilder(
    column: $table.approvedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LeaveLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LeaveLogsTable> {
  $$LeaveLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get studentId =>
      $composableBuilder(column: $table.studentId, builder: (column) => column);

  GeneratedColumn<String> get leaveType =>
      $composableBuilder(column: $table.leaveType, builder: (column) => column);

  GeneratedColumn<DateTime> get fromDate =>
      $composableBuilder(column: $table.fromDate, builder: (column) => column);

  GeneratedColumn<DateTime> get toDate =>
      $composableBuilder(column: $table.toDate, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get approvedBy => $composableBuilder(
    column: $table.approvedBy,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<LeaveStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$LeaveLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LeaveLogsTable,
          LeaveLog,
          $$LeaveLogsTableFilterComposer,
          $$LeaveLogsTableOrderingComposer,
          $$LeaveLogsTableAnnotationComposer,
          $$LeaveLogsTableCreateCompanionBuilder,
          $$LeaveLogsTableUpdateCompanionBuilder,
          (LeaveLog, BaseReferences<_$AppDatabase, $LeaveLogsTable, LeaveLog>),
          LeaveLog,
          PrefetchHooks Function()
        > {
  $$LeaveLogsTableTableManager(_$AppDatabase db, $LeaveLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LeaveLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LeaveLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LeaveLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> studentId = const Value.absent(),
                Value<String?> leaveType = const Value.absent(),
                Value<DateTime?> fromDate = const Value.absent(),
                Value<DateTime?> toDate = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<String?> approvedBy = const Value.absent(),
                Value<LeaveStatus> status = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => LeaveLogsCompanion(
                id: id,
                studentId: studentId,
                leaveType: leaveType,
                fromDate: fromDate,
                toDate: toDate,
                reason: reason,
                approvedBy: approvedBy,
                status: status,
                remarks: remarks,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String studentId,
                Value<String?> leaveType = const Value.absent(),
                Value<DateTime?> fromDate = const Value.absent(),
                Value<DateTime?> toDate = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<String?> approvedBy = const Value.absent(),
                Value<LeaveStatus> status = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => LeaveLogsCompanion.insert(
                id: id,
                studentId: studentId,
                leaveType: leaveType,
                fromDate: fromDate,
                toDate: toDate,
                reason: reason,
                approvedBy: approvedBy,
                status: status,
                remarks: remarks,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LeaveLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LeaveLogsTable,
      LeaveLog,
      $$LeaveLogsTableFilterComposer,
      $$LeaveLogsTableOrderingComposer,
      $$LeaveLogsTableAnnotationComposer,
      $$LeaveLogsTableCreateCompanionBuilder,
      $$LeaveLogsTableUpdateCompanionBuilder,
      (LeaveLog, BaseReferences<_$AppDatabase, $LeaveLogsTable, LeaveLog>),
      LeaveLog,
      PrefetchHooks Function()
    >;
typedef $$AuditLogsTableCreateCompanionBuilder =
    AuditLogsCompanion Function({
      Value<int> id,
      Value<int?> userId,
      Value<String?> userName,
      required String action,
      required String entityType,
      Value<String?> entityId,
      Value<String?> oldValue,
      Value<String?> newValue,
      Value<DateTime> createdAt,
    });
typedef $$AuditLogsTableUpdateCompanionBuilder =
    AuditLogsCompanion Function({
      Value<int> id,
      Value<int?> userId,
      Value<String?> userName,
      Value<String> action,
      Value<String> entityType,
      Value<String?> entityId,
      Value<String?> oldValue,
      Value<String?> newValue,
      Value<DateTime> createdAt,
    });

class $$AuditLogsTableFilterComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableFilterComposer({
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

  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oldValue => $composableBuilder(
    column: $table.oldValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get newValue => $composableBuilder(
    column: $table.newValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AuditLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableOrderingComposer({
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

  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oldValue => $composableBuilder(
    column: $table.oldValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get newValue => $composableBuilder(
    column: $table.newValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AuditLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get userName =>
      $composableBuilder(column: $table.userName, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get oldValue =>
      $composableBuilder(column: $table.oldValue, builder: (column) => column);

  GeneratedColumn<String> get newValue =>
      $composableBuilder(column: $table.newValue, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AuditLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuditLogsTable,
          AuditLog,
          $$AuditLogsTableFilterComposer,
          $$AuditLogsTableOrderingComposer,
          $$AuditLogsTableAnnotationComposer,
          $$AuditLogsTableCreateCompanionBuilder,
          $$AuditLogsTableUpdateCompanionBuilder,
          (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
          AuditLog,
          PrefetchHooks Function()
        > {
  $$AuditLogsTableTableManager(_$AppDatabase db, $AuditLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> userId = const Value.absent(),
                Value<String?> userName = const Value.absent(),
                Value<String> action = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String?> entityId = const Value.absent(),
                Value<String?> oldValue = const Value.absent(),
                Value<String?> newValue = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AuditLogsCompanion(
                id: id,
                userId: userId,
                userName: userName,
                action: action,
                entityType: entityType,
                entityId: entityId,
                oldValue: oldValue,
                newValue: newValue,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> userId = const Value.absent(),
                Value<String?> userName = const Value.absent(),
                required String action,
                required String entityType,
                Value<String?> entityId = const Value.absent(),
                Value<String?> oldValue = const Value.absent(),
                Value<String?> newValue = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AuditLogsCompanion.insert(
                id: id,
                userId: userId,
                userName: userName,
                action: action,
                entityType: entityType,
                entityId: entityId,
                oldValue: oldValue,
                newValue: newValue,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AuditLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuditLogsTable,
      AuditLog,
      $$AuditLogsTableFilterComposer,
      $$AuditLogsTableOrderingComposer,
      $$AuditLogsTableAnnotationComposer,
      $$AuditLogsTableCreateCompanionBuilder,
      $$AuditLogsTableUpdateCompanionBuilder,
      (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
      AuditLog,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      required String hostelName,
      Value<String?> hostelAddress,
      Value<String?> hostelContact,
      Value<double> defaultRent,
      Value<double> defaultFoodFee,
      Value<double> defaultSecurityDeposit,
      Value<int> defaultBedsPerRoom,
      Value<String> receiptPrefix,
      Value<String> currencySymbol,
      Value<String> systemVersion,
      Value<bool> backupReminderEnabled,
      Value<String?> expenseCategories,
      Value<DateTime?> lastBackupAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<String> hostelName,
      Value<String?> hostelAddress,
      Value<String?> hostelContact,
      Value<double> defaultRent,
      Value<double> defaultFoodFee,
      Value<double> defaultSecurityDeposit,
      Value<int> defaultBedsPerRoom,
      Value<String> receiptPrefix,
      Value<String> currencySymbol,
      Value<String> systemVersion,
      Value<bool> backupReminderEnabled,
      Value<String?> expenseCategories,
      Value<DateTime?> lastBackupAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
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

  ColumnFilters<String> get hostelName => $composableBuilder(
    column: $table.hostelName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hostelAddress => $composableBuilder(
    column: $table.hostelAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hostelContact => $composableBuilder(
    column: $table.hostelContact,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get defaultRent => $composableBuilder(
    column: $table.defaultRent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get defaultFoodFee => $composableBuilder(
    column: $table.defaultFoodFee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get defaultSecurityDeposit => $composableBuilder(
    column: $table.defaultSecurityDeposit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultBedsPerRoom => $composableBuilder(
    column: $table.defaultBedsPerRoom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiptPrefix => $composableBuilder(
    column: $table.receiptPrefix,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get systemVersion => $composableBuilder(
    column: $table.systemVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get backupReminderEnabled => $composableBuilder(
    column: $table.backupReminderEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get expenseCategories => $composableBuilder(
    column: $table.expenseCategories,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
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

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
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

  ColumnOrderings<String> get hostelName => $composableBuilder(
    column: $table.hostelName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hostelAddress => $composableBuilder(
    column: $table.hostelAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hostelContact => $composableBuilder(
    column: $table.hostelContact,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get defaultRent => $composableBuilder(
    column: $table.defaultRent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get defaultFoodFee => $composableBuilder(
    column: $table.defaultFoodFee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get defaultSecurityDeposit => $composableBuilder(
    column: $table.defaultSecurityDeposit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultBedsPerRoom => $composableBuilder(
    column: $table.defaultBedsPerRoom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiptPrefix => $composableBuilder(
    column: $table.receiptPrefix,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get systemVersion => $composableBuilder(
    column: $table.systemVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get backupReminderEnabled => $composableBuilder(
    column: $table.backupReminderEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expenseCategories => $composableBuilder(
    column: $table.expenseCategories,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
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

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get hostelName => $composableBuilder(
    column: $table.hostelName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hostelAddress => $composableBuilder(
    column: $table.hostelAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hostelContact => $composableBuilder(
    column: $table.hostelContact,
    builder: (column) => column,
  );

  GeneratedColumn<double> get defaultRent => $composableBuilder(
    column: $table.defaultRent,
    builder: (column) => column,
  );

  GeneratedColumn<double> get defaultFoodFee => $composableBuilder(
    column: $table.defaultFoodFee,
    builder: (column) => column,
  );

  GeneratedColumn<double> get defaultSecurityDeposit => $composableBuilder(
    column: $table.defaultSecurityDeposit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultBedsPerRoom => $composableBuilder(
    column: $table.defaultBedsPerRoom,
    builder: (column) => column,
  );

  GeneratedColumn<String> get receiptPrefix => $composableBuilder(
    column: $table.receiptPrefix,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencySymbol => $composableBuilder(
    column: $table.currencySymbol,
    builder: (column) => column,
  );

  GeneratedColumn<String> get systemVersion => $composableBuilder(
    column: $table.systemVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get backupReminderEnabled => $composableBuilder(
    column: $table.backupReminderEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get expenseCategories => $composableBuilder(
    column: $table.expenseCategories,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> hostelName = const Value.absent(),
                Value<String?> hostelAddress = const Value.absent(),
                Value<String?> hostelContact = const Value.absent(),
                Value<double> defaultRent = const Value.absent(),
                Value<double> defaultFoodFee = const Value.absent(),
                Value<double> defaultSecurityDeposit = const Value.absent(),
                Value<int> defaultBedsPerRoom = const Value.absent(),
                Value<String> receiptPrefix = const Value.absent(),
                Value<String> currencySymbol = const Value.absent(),
                Value<String> systemVersion = const Value.absent(),
                Value<bool> backupReminderEnabled = const Value.absent(),
                Value<String?> expenseCategories = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => AppSettingsCompanion(
                id: id,
                hostelName: hostelName,
                hostelAddress: hostelAddress,
                hostelContact: hostelContact,
                defaultRent: defaultRent,
                defaultFoodFee: defaultFoodFee,
                defaultSecurityDeposit: defaultSecurityDeposit,
                defaultBedsPerRoom: defaultBedsPerRoom,
                receiptPrefix: receiptPrefix,
                currencySymbol: currencySymbol,
                systemVersion: systemVersion,
                backupReminderEnabled: backupReminderEnabled,
                expenseCategories: expenseCategories,
                lastBackupAt: lastBackupAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String hostelName,
                Value<String?> hostelAddress = const Value.absent(),
                Value<String?> hostelContact = const Value.absent(),
                Value<double> defaultRent = const Value.absent(),
                Value<double> defaultFoodFee = const Value.absent(),
                Value<double> defaultSecurityDeposit = const Value.absent(),
                Value<int> defaultBedsPerRoom = const Value.absent(),
                Value<String> receiptPrefix = const Value.absent(),
                Value<String> currencySymbol = const Value.absent(),
                Value<String> systemVersion = const Value.absent(),
                Value<bool> backupReminderEnabled = const Value.absent(),
                Value<String?> expenseCategories = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                id: id,
                hostelName: hostelName,
                hostelAddress: hostelAddress,
                hostelContact: hostelContact,
                defaultRent: defaultRent,
                defaultFoodFee: defaultFoodFee,
                defaultSecurityDeposit: defaultSecurityDeposit,
                defaultBedsPerRoom: defaultBedsPerRoom,
                receiptPrefix: receiptPrefix,
                currencySymbol: currencySymbol,
                systemVersion: systemVersion,
                backupReminderEnabled: backupReminderEnabled,
                expenseCategories: expenseCategories,
                lastBackupAt: lastBackupAt,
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

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $$BackupRecordsTableCreateCompanionBuilder =
    BackupRecordsCompanion Function({
      Value<int> id,
      required String fileName,
      required String filePath,
      Value<int> sizeBytes,
      Value<DateTime> createdAt,
    });
typedef $$BackupRecordsTableUpdateCompanionBuilder =
    BackupRecordsCompanion Function({
      Value<int> id,
      Value<String> fileName,
      Value<String> filePath,
      Value<int> sizeBytes,
      Value<DateTime> createdAt,
    });

class $$BackupRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $BackupRecordsTable> {
  $$BackupRecordsTableFilterComposer({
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

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BackupRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $BackupRecordsTable> {
  $$BackupRecordsTableOrderingComposer({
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

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BackupRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BackupRecordsTable> {
  $$BackupRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$BackupRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BackupRecordsTable,
          BackupRecord,
          $$BackupRecordsTableFilterComposer,
          $$BackupRecordsTableOrderingComposer,
          $$BackupRecordsTableAnnotationComposer,
          $$BackupRecordsTableCreateCompanionBuilder,
          $$BackupRecordsTableUpdateCompanionBuilder,
          (
            BackupRecord,
            BaseReferences<_$AppDatabase, $BackupRecordsTable, BackupRecord>,
          ),
          BackupRecord,
          PrefetchHooks Function()
        > {
  $$BackupRecordsTableTableManager(_$AppDatabase db, $BackupRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BackupRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BackupRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BackupRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<String> filePath = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => BackupRecordsCompanion(
                id: id,
                fileName: fileName,
                filePath: filePath,
                sizeBytes: sizeBytes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String fileName,
                required String filePath,
                Value<int> sizeBytes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => BackupRecordsCompanion.insert(
                id: id,
                fileName: fileName,
                filePath: filePath,
                sizeBytes: sizeBytes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BackupRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BackupRecordsTable,
      BackupRecord,
      $$BackupRecordsTableFilterComposer,
      $$BackupRecordsTableOrderingComposer,
      $$BackupRecordsTableAnnotationComposer,
      $$BackupRecordsTableCreateCompanionBuilder,
      $$BackupRecordsTableUpdateCompanionBuilder,
      (
        BackupRecord,
        BaseReferences<_$AppDatabase, $BackupRecordsTable, BackupRecord>,
      ),
      BackupRecord,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$StudentsTableTableManager get students =>
      $$StudentsTableTableManager(_db, _db.students);
  $$RoomsTableTableManager get rooms =>
      $$RoomsTableTableManager(_db, _db.rooms);
  $$MonthlyBillsTableTableManager get monthlyBills =>
      $$MonthlyBillsTableTableManager(_db, _db.monthlyBills);
  $$PaymentsTableTableManager get payments =>
      $$PaymentsTableTableManager(_db, _db.payments);
  $$ExpensesTableTableManager get expenses =>
      $$ExpensesTableTableManager(_db, _db.expenses);
  $$StaffUsersTableTableManager get staffUsers =>
      $$StaffUsersTableTableManager(_db, _db.staffUsers);
  $$StudentDocumentsTableTableManager get studentDocuments =>
      $$StudentDocumentsTableTableManager(_db, _db.studentDocuments);
  $$ComplaintsTableTableManager get complaints =>
      $$ComplaintsTableTableManager(_db, _db.complaints);
  $$InventoryItemsTableTableManager get inventoryItems =>
      $$InventoryItemsTableTableManager(_db, _db.inventoryItems);
  $$VisitorLogsTableTableManager get visitorLogs =>
      $$VisitorLogsTableTableManager(_db, _db.visitorLogs);
  $$LeaveLogsTableTableManager get leaveLogs =>
      $$LeaveLogsTableTableManager(_db, _db.leaveLogs);
  $$AuditLogsTableTableManager get auditLogs =>
      $$AuditLogsTableTableManager(_db, _db.auditLogs);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$BackupRecordsTableTableManager get backupRecords =>
      $$BackupRecordsTableTableManager(_db, _db.backupRecords);
}
