// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $NecessidadesTable extends Necessidades
    with TableInfo<$NecessidadesTable, Necessidade> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NecessidadesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
      'nome', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, nome];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'necessidades';
  @override
  VerificationContext validateIntegrity(Insertable<Necessidade> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(
          _nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Necessidade map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Necessidade(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nome: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
    );
  }

  @override
  $NecessidadesTable createAlias(String alias) {
    return $NecessidadesTable(attachedDatabase, alias);
  }
}

class Necessidade extends DataClass implements Insertable<Necessidade> {
  final int id;
  final String nome;
  const Necessidade({required this.id, required this.nome});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nome'] = Variable<String>(nome);
    return map;
  }

  NecessidadesCompanion toCompanion(bool nullToAbsent) {
    return NecessidadesCompanion(
      id: Value(id),
      nome: Value(nome),
    );
  }

  factory Necessidade.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Necessidade(
      id: serializer.fromJson<int>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nome': serializer.toJson<String>(nome),
    };
  }

  Necessidade copyWith({int? id, String? nome}) => Necessidade(
        id: id ?? this.id,
        nome: nome ?? this.nome,
      );
  Necessidade copyWithCompanion(NecessidadesCompanion data) {
    return Necessidade(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Necessidade(')
          ..write('id: $id, ')
          ..write('nome: $nome')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nome);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Necessidade && other.id == this.id && other.nome == this.nome);
}

class NecessidadesCompanion extends UpdateCompanion<Necessidade> {
  final Value<int> id;
  final Value<String> nome;
  const NecessidadesCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
  });
  NecessidadesCompanion.insert({
    this.id = const Value.absent(),
    required String nome,
  }) : nome = Value(nome);
  static Insertable<Necessidade> custom({
    Expression<int>? id,
    Expression<String>? nome,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
    });
  }

  NecessidadesCompanion copyWith({Value<int>? id, Value<String>? nome}) {
    return NecessidadesCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NecessidadesCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome')
          ..write(')'))
        .toString();
  }
}

class $SinaisTable extends Sinais with TableInfo<$SinaisTable, Sinai> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SinaisTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _descricaoMeta =
      const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
      'descricao', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, descricao];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sinais';
  @override
  VerificationContext validateIntegrity(Insertable<Sinai> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta,
          descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Sinai map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Sinai(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      descricao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
    );
  }

  @override
  $SinaisTable createAlias(String alias) {
    return $SinaisTable(attachedDatabase, alias);
  }
}

class Sinai extends DataClass implements Insertable<Sinai> {
  final int id;
  final String descricao;
  const Sinai({required this.id, required this.descricao});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['descricao'] = Variable<String>(descricao);
    return map;
  }

  SinaisCompanion toCompanion(bool nullToAbsent) {
    return SinaisCompanion(
      id: Value(id),
      descricao: Value(descricao),
    );
  }

  factory Sinai.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Sinai(
      id: serializer.fromJson<int>(json['id']),
      descricao: serializer.fromJson<String>(json['descricao']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'descricao': serializer.toJson<String>(descricao),
    };
  }

  Sinai copyWith({int? id, String? descricao}) => Sinai(
        id: id ?? this.id,
        descricao: descricao ?? this.descricao,
      );
  Sinai copyWithCompanion(SinaisCompanion data) {
    return Sinai(
      id: data.id.present ? data.id.value : this.id,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Sinai(')
          ..write('id: $id, ')
          ..write('descricao: $descricao')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, descricao);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Sinai &&
          other.id == this.id &&
          other.descricao == this.descricao);
}

class SinaisCompanion extends UpdateCompanion<Sinai> {
  final Value<int> id;
  final Value<String> descricao;
  const SinaisCompanion({
    this.id = const Value.absent(),
    this.descricao = const Value.absent(),
  });
  SinaisCompanion.insert({
    this.id = const Value.absent(),
    required String descricao,
  }) : descricao = Value(descricao);
  static Insertable<Sinai> custom({
    Expression<int>? id,
    Expression<String>? descricao,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (descricao != null) 'descricao': descricao,
    });
  }

  SinaisCompanion copyWith({Value<int>? id, Value<String>? descricao}) {
    return SinaisCompanion(
      id: id ?? this.id,
      descricao: descricao ?? this.descricao,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SinaisCompanion(')
          ..write('id: $id, ')
          ..write('descricao: $descricao')
          ..write(')'))
        .toString();
  }
}

class $DiagnosticosTable extends Diagnosticos
    with TableInfo<$DiagnosticosTable, Diagnostico> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiagnosticosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _descricaoMeta =
      const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
      'descricao', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _necessidadeIdMeta =
      const VerificationMeta('necessidadeId');
  @override
  late final GeneratedColumn<int> necessidadeId = GeneratedColumn<int>(
      'necessidade_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES necessidades (id)'));
  static const VerificationMeta _frequenciaMeta =
      const VerificationMeta('frequencia');
  @override
  late final GeneratedColumn<double> frequencia = GeneratedColumn<double>(
      'frequencia', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, descricao, necessidadeId, frequencia];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'diagnosticos';
  @override
  VerificationContext validateIntegrity(Insertable<Diagnostico> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta,
          descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    if (data.containsKey('necessidade_id')) {
      context.handle(
          _necessidadeIdMeta,
          necessidadeId.isAcceptableOrUnknown(
              data['necessidade_id']!, _necessidadeIdMeta));
    } else if (isInserting) {
      context.missing(_necessidadeIdMeta);
    }
    if (data.containsKey('frequencia')) {
      context.handle(
          _frequenciaMeta,
          frequencia.isAcceptableOrUnknown(
              data['frequencia']!, _frequenciaMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Diagnostico map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Diagnostico(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      descricao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
      necessidadeId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}necessidade_id'])!,
      frequencia: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}frequencia']),
    );
  }

  @override
  $DiagnosticosTable createAlias(String alias) {
    return $DiagnosticosTable(attachedDatabase, alias);
  }
}

class Diagnostico extends DataClass implements Insertable<Diagnostico> {
  final int id;
  final String descricao;
  final int necessidadeId;
  final double? frequencia;
  const Diagnostico(
      {required this.id,
      required this.descricao,
      required this.necessidadeId,
      this.frequencia});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['descricao'] = Variable<String>(descricao);
    map['necessidade_id'] = Variable<int>(necessidadeId);
    if (!nullToAbsent || frequencia != null) {
      map['frequencia'] = Variable<double>(frequencia);
    }
    return map;
  }

  DiagnosticosCompanion toCompanion(bool nullToAbsent) {
    return DiagnosticosCompanion(
      id: Value(id),
      descricao: Value(descricao),
      necessidadeId: Value(necessidadeId),
      frequencia: frequencia == null && nullToAbsent
          ? const Value.absent()
          : Value(frequencia),
    );
  }

  factory Diagnostico.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Diagnostico(
      id: serializer.fromJson<int>(json['id']),
      descricao: serializer.fromJson<String>(json['descricao']),
      necessidadeId: serializer.fromJson<int>(json['necessidadeId']),
      frequencia: serializer.fromJson<double?>(json['frequencia']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'descricao': serializer.toJson<String>(descricao),
      'necessidadeId': serializer.toJson<int>(necessidadeId),
      'frequencia': serializer.toJson<double?>(frequencia),
    };
  }

  Diagnostico copyWith(
          {int? id,
          String? descricao,
          int? necessidadeId,
          Value<double?> frequencia = const Value.absent()}) =>
      Diagnostico(
        id: id ?? this.id,
        descricao: descricao ?? this.descricao,
        necessidadeId: necessidadeId ?? this.necessidadeId,
        frequencia: frequencia.present ? frequencia.value : this.frequencia,
      );
  Diagnostico copyWithCompanion(DiagnosticosCompanion data) {
    return Diagnostico(
      id: data.id.present ? data.id.value : this.id,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      necessidadeId: data.necessidadeId.present
          ? data.necessidadeId.value
          : this.necessidadeId,
      frequencia:
          data.frequencia.present ? data.frequencia.value : this.frequencia,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Diagnostico(')
          ..write('id: $id, ')
          ..write('descricao: $descricao, ')
          ..write('necessidadeId: $necessidadeId, ')
          ..write('frequencia: $frequencia')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, descricao, necessidadeId, frequencia);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Diagnostico &&
          other.id == this.id &&
          other.descricao == this.descricao &&
          other.necessidadeId == this.necessidadeId &&
          other.frequencia == this.frequencia);
}

class DiagnosticosCompanion extends UpdateCompanion<Diagnostico> {
  final Value<int> id;
  final Value<String> descricao;
  final Value<int> necessidadeId;
  final Value<double?> frequencia;
  const DiagnosticosCompanion({
    this.id = const Value.absent(),
    this.descricao = const Value.absent(),
    this.necessidadeId = const Value.absent(),
    this.frequencia = const Value.absent(),
  });
  DiagnosticosCompanion.insert({
    this.id = const Value.absent(),
    required String descricao,
    required int necessidadeId,
    this.frequencia = const Value.absent(),
  })  : descricao = Value(descricao),
        necessidadeId = Value(necessidadeId);
  static Insertable<Diagnostico> custom({
    Expression<int>? id,
    Expression<String>? descricao,
    Expression<int>? necessidadeId,
    Expression<double>? frequencia,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (descricao != null) 'descricao': descricao,
      if (necessidadeId != null) 'necessidade_id': necessidadeId,
      if (frequencia != null) 'frequencia': frequencia,
    });
  }

  DiagnosticosCompanion copyWith(
      {Value<int>? id,
      Value<String>? descricao,
      Value<int>? necessidadeId,
      Value<double?>? frequencia}) {
    return DiagnosticosCompanion(
      id: id ?? this.id,
      descricao: descricao ?? this.descricao,
      necessidadeId: necessidadeId ?? this.necessidadeId,
      frequencia: frequencia ?? this.frequencia,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (necessidadeId.present) {
      map['necessidade_id'] = Variable<int>(necessidadeId.value);
    }
    if (frequencia.present) {
      map['frequencia'] = Variable<double>(frequencia.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticosCompanion(')
          ..write('id: $id, ')
          ..write('descricao: $descricao, ')
          ..write('necessidadeId: $necessidadeId, ')
          ..write('frequencia: $frequencia')
          ..write(')'))
        .toString();
  }
}

class $DiagnosticoSinalTable extends DiagnosticoSinal
    with TableInfo<$DiagnosticoSinalTable, DiagnosticoSinalData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiagnosticoSinalTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _diagnosticoIdMeta =
      const VerificationMeta('diagnosticoId');
  @override
  late final GeneratedColumn<int> diagnosticoId = GeneratedColumn<int>(
      'diagnostico_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES diagnosticos (id)'));
  static const VerificationMeta _sinalIdMeta =
      const VerificationMeta('sinalId');
  @override
  late final GeneratedColumn<int> sinalId = GeneratedColumn<int>(
      'sinal_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES sinais (id)'));
  @override
  List<GeneratedColumn> get $columns => [diagnosticoId, sinalId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'diagnostico_sinal';
  @override
  VerificationContext validateIntegrity(
      Insertable<DiagnosticoSinalData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('diagnostico_id')) {
      context.handle(
          _diagnosticoIdMeta,
          diagnosticoId.isAcceptableOrUnknown(
              data['diagnostico_id']!, _diagnosticoIdMeta));
    } else if (isInserting) {
      context.missing(_diagnosticoIdMeta);
    }
    if (data.containsKey('sinal_id')) {
      context.handle(_sinalIdMeta,
          sinalId.isAcceptableOrUnknown(data['sinal_id']!, _sinalIdMeta));
    } else if (isInserting) {
      context.missing(_sinalIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {diagnosticoId, sinalId};
  @override
  DiagnosticoSinalData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiagnosticoSinalData(
      diagnosticoId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}diagnostico_id'])!,
      sinalId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sinal_id'])!,
    );
  }

  @override
  $DiagnosticoSinalTable createAlias(String alias) {
    return $DiagnosticoSinalTable(attachedDatabase, alias);
  }
}

class DiagnosticoSinalData extends DataClass
    implements Insertable<DiagnosticoSinalData> {
  final int diagnosticoId;
  final int sinalId;
  const DiagnosticoSinalData(
      {required this.diagnosticoId, required this.sinalId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['diagnostico_id'] = Variable<int>(diagnosticoId);
    map['sinal_id'] = Variable<int>(sinalId);
    return map;
  }

  DiagnosticoSinalCompanion toCompanion(bool nullToAbsent) {
    return DiagnosticoSinalCompanion(
      diagnosticoId: Value(diagnosticoId),
      sinalId: Value(sinalId),
    );
  }

  factory DiagnosticoSinalData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiagnosticoSinalData(
      diagnosticoId: serializer.fromJson<int>(json['diagnosticoId']),
      sinalId: serializer.fromJson<int>(json['sinalId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'diagnosticoId': serializer.toJson<int>(diagnosticoId),
      'sinalId': serializer.toJson<int>(sinalId),
    };
  }

  DiagnosticoSinalData copyWith({int? diagnosticoId, int? sinalId}) =>
      DiagnosticoSinalData(
        diagnosticoId: diagnosticoId ?? this.diagnosticoId,
        sinalId: sinalId ?? this.sinalId,
      );
  DiagnosticoSinalData copyWithCompanion(DiagnosticoSinalCompanion data) {
    return DiagnosticoSinalData(
      diagnosticoId: data.diagnosticoId.present
          ? data.diagnosticoId.value
          : this.diagnosticoId,
      sinalId: data.sinalId.present ? data.sinalId.value : this.sinalId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticoSinalData(')
          ..write('diagnosticoId: $diagnosticoId, ')
          ..write('sinalId: $sinalId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(diagnosticoId, sinalId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiagnosticoSinalData &&
          other.diagnosticoId == this.diagnosticoId &&
          other.sinalId == this.sinalId);
}

class DiagnosticoSinalCompanion extends UpdateCompanion<DiagnosticoSinalData> {
  final Value<int> diagnosticoId;
  final Value<int> sinalId;
  final Value<int> rowid;
  const DiagnosticoSinalCompanion({
    this.diagnosticoId = const Value.absent(),
    this.sinalId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DiagnosticoSinalCompanion.insert({
    required int diagnosticoId,
    required int sinalId,
    this.rowid = const Value.absent(),
  })  : diagnosticoId = Value(diagnosticoId),
        sinalId = Value(sinalId);
  static Insertable<DiagnosticoSinalData> custom({
    Expression<int>? diagnosticoId,
    Expression<int>? sinalId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (diagnosticoId != null) 'diagnostico_id': diagnosticoId,
      if (sinalId != null) 'sinal_id': sinalId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DiagnosticoSinalCompanion copyWith(
      {Value<int>? diagnosticoId, Value<int>? sinalId, Value<int>? rowid}) {
    return DiagnosticoSinalCompanion(
      diagnosticoId: diagnosticoId ?? this.diagnosticoId,
      sinalId: sinalId ?? this.sinalId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (diagnosticoId.present) {
      map['diagnostico_id'] = Variable<int>(diagnosticoId.value);
    }
    if (sinalId.present) {
      map['sinal_id'] = Variable<int>(sinalId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticoSinalCompanion(')
          ..write('diagnosticoId: $diagnosticoId, ')
          ..write('sinalId: $sinalId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ResultadosTable extends Resultados
    with TableInfo<$ResultadosTable, Resultado> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ResultadosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _descricaoMeta =
      const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
      'descricao', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, descricao];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'resultados';
  @override
  VerificationContext validateIntegrity(Insertable<Resultado> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta,
          descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Resultado map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Resultado(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      descricao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
    );
  }

  @override
  $ResultadosTable createAlias(String alias) {
    return $ResultadosTable(attachedDatabase, alias);
  }
}

class Resultado extends DataClass implements Insertable<Resultado> {
  final int id;
  final String descricao;
  const Resultado({required this.id, required this.descricao});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['descricao'] = Variable<String>(descricao);
    return map;
  }

  ResultadosCompanion toCompanion(bool nullToAbsent) {
    return ResultadosCompanion(
      id: Value(id),
      descricao: Value(descricao),
    );
  }

  factory Resultado.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Resultado(
      id: serializer.fromJson<int>(json['id']),
      descricao: serializer.fromJson<String>(json['descricao']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'descricao': serializer.toJson<String>(descricao),
    };
  }

  Resultado copyWith({int? id, String? descricao}) => Resultado(
        id: id ?? this.id,
        descricao: descricao ?? this.descricao,
      );
  Resultado copyWithCompanion(ResultadosCompanion data) {
    return Resultado(
      id: data.id.present ? data.id.value : this.id,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Resultado(')
          ..write('id: $id, ')
          ..write('descricao: $descricao')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, descricao);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Resultado &&
          other.id == this.id &&
          other.descricao == this.descricao);
}

class ResultadosCompanion extends UpdateCompanion<Resultado> {
  final Value<int> id;
  final Value<String> descricao;
  const ResultadosCompanion({
    this.id = const Value.absent(),
    this.descricao = const Value.absent(),
  });
  ResultadosCompanion.insert({
    this.id = const Value.absent(),
    required String descricao,
  }) : descricao = Value(descricao);
  static Insertable<Resultado> custom({
    Expression<int>? id,
    Expression<String>? descricao,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (descricao != null) 'descricao': descricao,
    });
  }

  ResultadosCompanion copyWith({Value<int>? id, Value<String>? descricao}) {
    return ResultadosCompanion(
      id: id ?? this.id,
      descricao: descricao ?? this.descricao,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ResultadosCompanion(')
          ..write('id: $id, ')
          ..write('descricao: $descricao')
          ..write(')'))
        .toString();
  }
}

class $DiagnosticoResultadoTable extends DiagnosticoResultado
    with TableInfo<$DiagnosticoResultadoTable, DiagnosticoResultadoData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiagnosticoResultadoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _diagnosticoIdMeta =
      const VerificationMeta('diagnosticoId');
  @override
  late final GeneratedColumn<int> diagnosticoId = GeneratedColumn<int>(
      'diagnostico_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES diagnosticos (id)'));
  static const VerificationMeta _resultadoIdMeta =
      const VerificationMeta('resultadoId');
  @override
  late final GeneratedColumn<int> resultadoId = GeneratedColumn<int>(
      'resultado_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES resultados (id)'));
  @override
  List<GeneratedColumn> get $columns => [diagnosticoId, resultadoId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'diagnostico_resultado';
  @override
  VerificationContext validateIntegrity(
      Insertable<DiagnosticoResultadoData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('diagnostico_id')) {
      context.handle(
          _diagnosticoIdMeta,
          diagnosticoId.isAcceptableOrUnknown(
              data['diagnostico_id']!, _diagnosticoIdMeta));
    } else if (isInserting) {
      context.missing(_diagnosticoIdMeta);
    }
    if (data.containsKey('resultado_id')) {
      context.handle(
          _resultadoIdMeta,
          resultadoId.isAcceptableOrUnknown(
              data['resultado_id']!, _resultadoIdMeta));
    } else if (isInserting) {
      context.missing(_resultadoIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {diagnosticoId, resultadoId};
  @override
  DiagnosticoResultadoData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiagnosticoResultadoData(
      diagnosticoId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}diagnostico_id'])!,
      resultadoId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}resultado_id'])!,
    );
  }

  @override
  $DiagnosticoResultadoTable createAlias(String alias) {
    return $DiagnosticoResultadoTable(attachedDatabase, alias);
  }
}

class DiagnosticoResultadoData extends DataClass
    implements Insertable<DiagnosticoResultadoData> {
  final int diagnosticoId;
  final int resultadoId;
  const DiagnosticoResultadoData(
      {required this.diagnosticoId, required this.resultadoId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['diagnostico_id'] = Variable<int>(diagnosticoId);
    map['resultado_id'] = Variable<int>(resultadoId);
    return map;
  }

  DiagnosticoResultadoCompanion toCompanion(bool nullToAbsent) {
    return DiagnosticoResultadoCompanion(
      diagnosticoId: Value(diagnosticoId),
      resultadoId: Value(resultadoId),
    );
  }

  factory DiagnosticoResultadoData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiagnosticoResultadoData(
      diagnosticoId: serializer.fromJson<int>(json['diagnosticoId']),
      resultadoId: serializer.fromJson<int>(json['resultadoId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'diagnosticoId': serializer.toJson<int>(diagnosticoId),
      'resultadoId': serializer.toJson<int>(resultadoId),
    };
  }

  DiagnosticoResultadoData copyWith({int? diagnosticoId, int? resultadoId}) =>
      DiagnosticoResultadoData(
        diagnosticoId: diagnosticoId ?? this.diagnosticoId,
        resultadoId: resultadoId ?? this.resultadoId,
      );
  DiagnosticoResultadoData copyWithCompanion(
      DiagnosticoResultadoCompanion data) {
    return DiagnosticoResultadoData(
      diagnosticoId: data.diagnosticoId.present
          ? data.diagnosticoId.value
          : this.diagnosticoId,
      resultadoId:
          data.resultadoId.present ? data.resultadoId.value : this.resultadoId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticoResultadoData(')
          ..write('diagnosticoId: $diagnosticoId, ')
          ..write('resultadoId: $resultadoId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(diagnosticoId, resultadoId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiagnosticoResultadoData &&
          other.diagnosticoId == this.diagnosticoId &&
          other.resultadoId == this.resultadoId);
}

class DiagnosticoResultadoCompanion
    extends UpdateCompanion<DiagnosticoResultadoData> {
  final Value<int> diagnosticoId;
  final Value<int> resultadoId;
  final Value<int> rowid;
  const DiagnosticoResultadoCompanion({
    this.diagnosticoId = const Value.absent(),
    this.resultadoId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DiagnosticoResultadoCompanion.insert({
    required int diagnosticoId,
    required int resultadoId,
    this.rowid = const Value.absent(),
  })  : diagnosticoId = Value(diagnosticoId),
        resultadoId = Value(resultadoId);
  static Insertable<DiagnosticoResultadoData> custom({
    Expression<int>? diagnosticoId,
    Expression<int>? resultadoId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (diagnosticoId != null) 'diagnostico_id': diagnosticoId,
      if (resultadoId != null) 'resultado_id': resultadoId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DiagnosticoResultadoCompanion copyWith(
      {Value<int>? diagnosticoId, Value<int>? resultadoId, Value<int>? rowid}) {
    return DiagnosticoResultadoCompanion(
      diagnosticoId: diagnosticoId ?? this.diagnosticoId,
      resultadoId: resultadoId ?? this.resultadoId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (diagnosticoId.present) {
      map['diagnostico_id'] = Variable<int>(diagnosticoId.value);
    }
    if (resultadoId.present) {
      map['resultado_id'] = Variable<int>(resultadoId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticoResultadoCompanion(')
          ..write('diagnosticoId: $diagnosticoId, ')
          ..write('resultadoId: $resultadoId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $IndicadoresTable extends Indicadores
    with TableInfo<$IndicadoresTable, Indicadore> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IndicadoresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _descricaoMeta =
      const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
      'descricao', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, descricao];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'indicadores';
  @override
  VerificationContext validateIntegrity(Insertable<Indicadore> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta,
          descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Indicadore map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Indicadore(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      descricao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
    );
  }

  @override
  $IndicadoresTable createAlias(String alias) {
    return $IndicadoresTable(attachedDatabase, alias);
  }
}

class Indicadore extends DataClass implements Insertable<Indicadore> {
  final int id;
  final String descricao;
  const Indicadore({required this.id, required this.descricao});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['descricao'] = Variable<String>(descricao);
    return map;
  }

  IndicadoresCompanion toCompanion(bool nullToAbsent) {
    return IndicadoresCompanion(
      id: Value(id),
      descricao: Value(descricao),
    );
  }

  factory Indicadore.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Indicadore(
      id: serializer.fromJson<int>(json['id']),
      descricao: serializer.fromJson<String>(json['descricao']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'descricao': serializer.toJson<String>(descricao),
    };
  }

  Indicadore copyWith({int? id, String? descricao}) => Indicadore(
        id: id ?? this.id,
        descricao: descricao ?? this.descricao,
      );
  Indicadore copyWithCompanion(IndicadoresCompanion data) {
    return Indicadore(
      id: data.id.present ? data.id.value : this.id,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Indicadore(')
          ..write('id: $id, ')
          ..write('descricao: $descricao')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, descricao);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Indicadore &&
          other.id == this.id &&
          other.descricao == this.descricao);
}

class IndicadoresCompanion extends UpdateCompanion<Indicadore> {
  final Value<int> id;
  final Value<String> descricao;
  const IndicadoresCompanion({
    this.id = const Value.absent(),
    this.descricao = const Value.absent(),
  });
  IndicadoresCompanion.insert({
    this.id = const Value.absent(),
    required String descricao,
  }) : descricao = Value(descricao);
  static Insertable<Indicadore> custom({
    Expression<int>? id,
    Expression<String>? descricao,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (descricao != null) 'descricao': descricao,
    });
  }

  IndicadoresCompanion copyWith({Value<int>? id, Value<String>? descricao}) {
    return IndicadoresCompanion(
      id: id ?? this.id,
      descricao: descricao ?? this.descricao,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IndicadoresCompanion(')
          ..write('id: $id, ')
          ..write('descricao: $descricao')
          ..write(')'))
        .toString();
  }
}

class $ResultadoIndicadorTable extends ResultadoIndicador
    with TableInfo<$ResultadoIndicadorTable, ResultadoIndicadorData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ResultadoIndicadorTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _resultadoIdMeta =
      const VerificationMeta('resultadoId');
  @override
  late final GeneratedColumn<int> resultadoId = GeneratedColumn<int>(
      'resultado_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES resultados (id)'));
  static const VerificationMeta _indicadorIdMeta =
      const VerificationMeta('indicadorId');
  @override
  late final GeneratedColumn<int> indicadorId = GeneratedColumn<int>(
      'indicador_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES indicadores (id)'));
  @override
  List<GeneratedColumn> get $columns => [resultadoId, indicadorId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'resultado_indicador';
  @override
  VerificationContext validateIntegrity(
      Insertable<ResultadoIndicadorData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('resultado_id')) {
      context.handle(
          _resultadoIdMeta,
          resultadoId.isAcceptableOrUnknown(
              data['resultado_id']!, _resultadoIdMeta));
    } else if (isInserting) {
      context.missing(_resultadoIdMeta);
    }
    if (data.containsKey('indicador_id')) {
      context.handle(
          _indicadorIdMeta,
          indicadorId.isAcceptableOrUnknown(
              data['indicador_id']!, _indicadorIdMeta));
    } else if (isInserting) {
      context.missing(_indicadorIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {resultadoId, indicadorId};
  @override
  ResultadoIndicadorData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ResultadoIndicadorData(
      resultadoId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}resultado_id'])!,
      indicadorId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}indicador_id'])!,
    );
  }

  @override
  $ResultadoIndicadorTable createAlias(String alias) {
    return $ResultadoIndicadorTable(attachedDatabase, alias);
  }
}

class ResultadoIndicadorData extends DataClass
    implements Insertable<ResultadoIndicadorData> {
  final int resultadoId;
  final int indicadorId;
  const ResultadoIndicadorData(
      {required this.resultadoId, required this.indicadorId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['resultado_id'] = Variable<int>(resultadoId);
    map['indicador_id'] = Variable<int>(indicadorId);
    return map;
  }

  ResultadoIndicadorCompanion toCompanion(bool nullToAbsent) {
    return ResultadoIndicadorCompanion(
      resultadoId: Value(resultadoId),
      indicadorId: Value(indicadorId),
    );
  }

  factory ResultadoIndicadorData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ResultadoIndicadorData(
      resultadoId: serializer.fromJson<int>(json['resultadoId']),
      indicadorId: serializer.fromJson<int>(json['indicadorId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'resultadoId': serializer.toJson<int>(resultadoId),
      'indicadorId': serializer.toJson<int>(indicadorId),
    };
  }

  ResultadoIndicadorData copyWith({int? resultadoId, int? indicadorId}) =>
      ResultadoIndicadorData(
        resultadoId: resultadoId ?? this.resultadoId,
        indicadorId: indicadorId ?? this.indicadorId,
      );
  ResultadoIndicadorData copyWithCompanion(ResultadoIndicadorCompanion data) {
    return ResultadoIndicadorData(
      resultadoId:
          data.resultadoId.present ? data.resultadoId.value : this.resultadoId,
      indicadorId:
          data.indicadorId.present ? data.indicadorId.value : this.indicadorId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ResultadoIndicadorData(')
          ..write('resultadoId: $resultadoId, ')
          ..write('indicadorId: $indicadorId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(resultadoId, indicadorId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ResultadoIndicadorData &&
          other.resultadoId == this.resultadoId &&
          other.indicadorId == this.indicadorId);
}

class ResultadoIndicadorCompanion
    extends UpdateCompanion<ResultadoIndicadorData> {
  final Value<int> resultadoId;
  final Value<int> indicadorId;
  final Value<int> rowid;
  const ResultadoIndicadorCompanion({
    this.resultadoId = const Value.absent(),
    this.indicadorId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ResultadoIndicadorCompanion.insert({
    required int resultadoId,
    required int indicadorId,
    this.rowid = const Value.absent(),
  })  : resultadoId = Value(resultadoId),
        indicadorId = Value(indicadorId);
  static Insertable<ResultadoIndicadorData> custom({
    Expression<int>? resultadoId,
    Expression<int>? indicadorId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (resultadoId != null) 'resultado_id': resultadoId,
      if (indicadorId != null) 'indicador_id': indicadorId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ResultadoIndicadorCompanion copyWith(
      {Value<int>? resultadoId, Value<int>? indicadorId, Value<int>? rowid}) {
    return ResultadoIndicadorCompanion(
      resultadoId: resultadoId ?? this.resultadoId,
      indicadorId: indicadorId ?? this.indicadorId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (resultadoId.present) {
      map['resultado_id'] = Variable<int>(resultadoId.value);
    }
    if (indicadorId.present) {
      map['indicador_id'] = Variable<int>(indicadorId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ResultadoIndicadorCompanion(')
          ..write('resultadoId: $resultadoId, ')
          ..write('indicadorId: $indicadorId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $IntervencoesTable extends Intervencoes
    with TableInfo<$IntervencoesTable, Intervencoe> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IntervencoesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _descricaoMeta =
      const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
      'descricao', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, descricao];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'intervencoes';
  @override
  VerificationContext validateIntegrity(Insertable<Intervencoe> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta,
          descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Intervencoe map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Intervencoe(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      descricao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
    );
  }

  @override
  $IntervencoesTable createAlias(String alias) {
    return $IntervencoesTable(attachedDatabase, alias);
  }
}

class Intervencoe extends DataClass implements Insertable<Intervencoe> {
  final int id;
  final String descricao;
  const Intervencoe({required this.id, required this.descricao});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['descricao'] = Variable<String>(descricao);
    return map;
  }

  IntervencoesCompanion toCompanion(bool nullToAbsent) {
    return IntervencoesCompanion(
      id: Value(id),
      descricao: Value(descricao),
    );
  }

  factory Intervencoe.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Intervencoe(
      id: serializer.fromJson<int>(json['id']),
      descricao: serializer.fromJson<String>(json['descricao']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'descricao': serializer.toJson<String>(descricao),
    };
  }

  Intervencoe copyWith({int? id, String? descricao}) => Intervencoe(
        id: id ?? this.id,
        descricao: descricao ?? this.descricao,
      );
  Intervencoe copyWithCompanion(IntervencoesCompanion data) {
    return Intervencoe(
      id: data.id.present ? data.id.value : this.id,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Intervencoe(')
          ..write('id: $id, ')
          ..write('descricao: $descricao')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, descricao);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Intervencoe &&
          other.id == this.id &&
          other.descricao == this.descricao);
}

class IntervencoesCompanion extends UpdateCompanion<Intervencoe> {
  final Value<int> id;
  final Value<String> descricao;
  const IntervencoesCompanion({
    this.id = const Value.absent(),
    this.descricao = const Value.absent(),
  });
  IntervencoesCompanion.insert({
    this.id = const Value.absent(),
    required String descricao,
  }) : descricao = Value(descricao);
  static Insertable<Intervencoe> custom({
    Expression<int>? id,
    Expression<String>? descricao,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (descricao != null) 'descricao': descricao,
    });
  }

  IntervencoesCompanion copyWith({Value<int>? id, Value<String>? descricao}) {
    return IntervencoesCompanion(
      id: id ?? this.id,
      descricao: descricao ?? this.descricao,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IntervencoesCompanion(')
          ..write('id: $id, ')
          ..write('descricao: $descricao')
          ..write(')'))
        .toString();
  }
}

class $DiagnosticoIntervencaoTable extends DiagnosticoIntervencao
    with TableInfo<$DiagnosticoIntervencaoTable, DiagnosticoIntervencaoData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiagnosticoIntervencaoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _diagnosticoIdMeta =
      const VerificationMeta('diagnosticoId');
  @override
  late final GeneratedColumn<int> diagnosticoId = GeneratedColumn<int>(
      'diagnostico_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES diagnosticos (id)'));
  static const VerificationMeta _intervencaoIdMeta =
      const VerificationMeta('intervencaoId');
  @override
  late final GeneratedColumn<int> intervencaoId = GeneratedColumn<int>(
      'intervencao_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES intervencoes (id)'));
  @override
  List<GeneratedColumn> get $columns => [diagnosticoId, intervencaoId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'diagnostico_intervencao';
  @override
  VerificationContext validateIntegrity(
      Insertable<DiagnosticoIntervencaoData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('diagnostico_id')) {
      context.handle(
          _diagnosticoIdMeta,
          diagnosticoId.isAcceptableOrUnknown(
              data['diagnostico_id']!, _diagnosticoIdMeta));
    } else if (isInserting) {
      context.missing(_diagnosticoIdMeta);
    }
    if (data.containsKey('intervencao_id')) {
      context.handle(
          _intervencaoIdMeta,
          intervencaoId.isAcceptableOrUnknown(
              data['intervencao_id']!, _intervencaoIdMeta));
    } else if (isInserting) {
      context.missing(_intervencaoIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {diagnosticoId, intervencaoId};
  @override
  DiagnosticoIntervencaoData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiagnosticoIntervencaoData(
      diagnosticoId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}diagnostico_id'])!,
      intervencaoId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}intervencao_id'])!,
    );
  }

  @override
  $DiagnosticoIntervencaoTable createAlias(String alias) {
    return $DiagnosticoIntervencaoTable(attachedDatabase, alias);
  }
}

class DiagnosticoIntervencaoData extends DataClass
    implements Insertable<DiagnosticoIntervencaoData> {
  final int diagnosticoId;
  final int intervencaoId;
  const DiagnosticoIntervencaoData(
      {required this.diagnosticoId, required this.intervencaoId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['diagnostico_id'] = Variable<int>(diagnosticoId);
    map['intervencao_id'] = Variable<int>(intervencaoId);
    return map;
  }

  DiagnosticoIntervencaoCompanion toCompanion(bool nullToAbsent) {
    return DiagnosticoIntervencaoCompanion(
      diagnosticoId: Value(diagnosticoId),
      intervencaoId: Value(intervencaoId),
    );
  }

  factory DiagnosticoIntervencaoData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiagnosticoIntervencaoData(
      diagnosticoId: serializer.fromJson<int>(json['diagnosticoId']),
      intervencaoId: serializer.fromJson<int>(json['intervencaoId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'diagnosticoId': serializer.toJson<int>(diagnosticoId),
      'intervencaoId': serializer.toJson<int>(intervencaoId),
    };
  }

  DiagnosticoIntervencaoData copyWith(
          {int? diagnosticoId, int? intervencaoId}) =>
      DiagnosticoIntervencaoData(
        diagnosticoId: diagnosticoId ?? this.diagnosticoId,
        intervencaoId: intervencaoId ?? this.intervencaoId,
      );
  DiagnosticoIntervencaoData copyWithCompanion(
      DiagnosticoIntervencaoCompanion data) {
    return DiagnosticoIntervencaoData(
      diagnosticoId: data.diagnosticoId.present
          ? data.diagnosticoId.value
          : this.diagnosticoId,
      intervencaoId: data.intervencaoId.present
          ? data.intervencaoId.value
          : this.intervencaoId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticoIntervencaoData(')
          ..write('diagnosticoId: $diagnosticoId, ')
          ..write('intervencaoId: $intervencaoId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(diagnosticoId, intervencaoId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiagnosticoIntervencaoData &&
          other.diagnosticoId == this.diagnosticoId &&
          other.intervencaoId == this.intervencaoId);
}

class DiagnosticoIntervencaoCompanion
    extends UpdateCompanion<DiagnosticoIntervencaoData> {
  final Value<int> diagnosticoId;
  final Value<int> intervencaoId;
  final Value<int> rowid;
  const DiagnosticoIntervencaoCompanion({
    this.diagnosticoId = const Value.absent(),
    this.intervencaoId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DiagnosticoIntervencaoCompanion.insert({
    required int diagnosticoId,
    required int intervencaoId,
    this.rowid = const Value.absent(),
  })  : diagnosticoId = Value(diagnosticoId),
        intervencaoId = Value(intervencaoId);
  static Insertable<DiagnosticoIntervencaoData> custom({
    Expression<int>? diagnosticoId,
    Expression<int>? intervencaoId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (diagnosticoId != null) 'diagnostico_id': diagnosticoId,
      if (intervencaoId != null) 'intervencao_id': intervencaoId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DiagnosticoIntervencaoCompanion copyWith(
      {Value<int>? diagnosticoId,
      Value<int>? intervencaoId,
      Value<int>? rowid}) {
    return DiagnosticoIntervencaoCompanion(
      diagnosticoId: diagnosticoId ?? this.diagnosticoId,
      intervencaoId: intervencaoId ?? this.intervencaoId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (diagnosticoId.present) {
      map['diagnostico_id'] = Variable<int>(diagnosticoId.value);
    }
    if (intervencaoId.present) {
      map['intervencao_id'] = Variable<int>(intervencaoId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticoIntervencaoCompanion(')
          ..write('diagnosticoId: $diagnosticoId, ')
          ..write('intervencaoId: $intervencaoId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcoesTable extends Acoes with TableInfo<$AcoesTable, Acoe> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcoesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _descricaoMeta =
      const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
      'descricao', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, descricao];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'acoes';
  @override
  VerificationContext validateIntegrity(Insertable<Acoe> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta,
          descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Acoe map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Acoe(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      descricao: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
    );
  }

  @override
  $AcoesTable createAlias(String alias) {
    return $AcoesTable(attachedDatabase, alias);
  }
}

class Acoe extends DataClass implements Insertable<Acoe> {
  final int id;
  final String descricao;
  const Acoe({required this.id, required this.descricao});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['descricao'] = Variable<String>(descricao);
    return map;
  }

  AcoesCompanion toCompanion(bool nullToAbsent) {
    return AcoesCompanion(
      id: Value(id),
      descricao: Value(descricao),
    );
  }

  factory Acoe.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Acoe(
      id: serializer.fromJson<int>(json['id']),
      descricao: serializer.fromJson<String>(json['descricao']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'descricao': serializer.toJson<String>(descricao),
    };
  }

  Acoe copyWith({int? id, String? descricao}) => Acoe(
        id: id ?? this.id,
        descricao: descricao ?? this.descricao,
      );
  Acoe copyWithCompanion(AcoesCompanion data) {
    return Acoe(
      id: data.id.present ? data.id.value : this.id,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Acoe(')
          ..write('id: $id, ')
          ..write('descricao: $descricao')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, descricao);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Acoe &&
          other.id == this.id &&
          other.descricao == this.descricao);
}

class AcoesCompanion extends UpdateCompanion<Acoe> {
  final Value<int> id;
  final Value<String> descricao;
  const AcoesCompanion({
    this.id = const Value.absent(),
    this.descricao = const Value.absent(),
  });
  AcoesCompanion.insert({
    this.id = const Value.absent(),
    required String descricao,
  }) : descricao = Value(descricao);
  static Insertable<Acoe> custom({
    Expression<int>? id,
    Expression<String>? descricao,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (descricao != null) 'descricao': descricao,
    });
  }

  AcoesCompanion copyWith({Value<int>? id, Value<String>? descricao}) {
    return AcoesCompanion(
      id: id ?? this.id,
      descricao: descricao ?? this.descricao,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcoesCompanion(')
          ..write('id: $id, ')
          ..write('descricao: $descricao')
          ..write(')'))
        .toString();
  }
}

class $IntervencaoAcaoTable extends IntervencaoAcao
    with TableInfo<$IntervencaoAcaoTable, IntervencaoAcaoData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IntervencaoAcaoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _intervencaoIdMeta =
      const VerificationMeta('intervencaoId');
  @override
  late final GeneratedColumn<int> intervencaoId = GeneratedColumn<int>(
      'intervencao_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES intervencoes (id)'));
  static const VerificationMeta _acaoIdMeta = const VerificationMeta('acaoId');
  @override
  late final GeneratedColumn<int> acaoId = GeneratedColumn<int>(
      'acao_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES acoes (id)'));
  @override
  List<GeneratedColumn> get $columns => [intervencaoId, acaoId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'intervencao_acao';
  @override
  VerificationContext validateIntegrity(
      Insertable<IntervencaoAcaoData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('intervencao_id')) {
      context.handle(
          _intervencaoIdMeta,
          intervencaoId.isAcceptableOrUnknown(
              data['intervencao_id']!, _intervencaoIdMeta));
    } else if (isInserting) {
      context.missing(_intervencaoIdMeta);
    }
    if (data.containsKey('acao_id')) {
      context.handle(_acaoIdMeta,
          acaoId.isAcceptableOrUnknown(data['acao_id']!, _acaoIdMeta));
    } else if (isInserting) {
      context.missing(_acaoIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {intervencaoId, acaoId};
  @override
  IntervencaoAcaoData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IntervencaoAcaoData(
      intervencaoId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}intervencao_id'])!,
      acaoId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}acao_id'])!,
    );
  }

  @override
  $IntervencaoAcaoTable createAlias(String alias) {
    return $IntervencaoAcaoTable(attachedDatabase, alias);
  }
}

class IntervencaoAcaoData extends DataClass
    implements Insertable<IntervencaoAcaoData> {
  final int intervencaoId;
  final int acaoId;
  const IntervencaoAcaoData(
      {required this.intervencaoId, required this.acaoId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['intervencao_id'] = Variable<int>(intervencaoId);
    map['acao_id'] = Variable<int>(acaoId);
    return map;
  }

  IntervencaoAcaoCompanion toCompanion(bool nullToAbsent) {
    return IntervencaoAcaoCompanion(
      intervencaoId: Value(intervencaoId),
      acaoId: Value(acaoId),
    );
  }

  factory IntervencaoAcaoData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IntervencaoAcaoData(
      intervencaoId: serializer.fromJson<int>(json['intervencaoId']),
      acaoId: serializer.fromJson<int>(json['acaoId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'intervencaoId': serializer.toJson<int>(intervencaoId),
      'acaoId': serializer.toJson<int>(acaoId),
    };
  }

  IntervencaoAcaoData copyWith({int? intervencaoId, int? acaoId}) =>
      IntervencaoAcaoData(
        intervencaoId: intervencaoId ?? this.intervencaoId,
        acaoId: acaoId ?? this.acaoId,
      );
  IntervencaoAcaoData copyWithCompanion(IntervencaoAcaoCompanion data) {
    return IntervencaoAcaoData(
      intervencaoId: data.intervencaoId.present
          ? data.intervencaoId.value
          : this.intervencaoId,
      acaoId: data.acaoId.present ? data.acaoId.value : this.acaoId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IntervencaoAcaoData(')
          ..write('intervencaoId: $intervencaoId, ')
          ..write('acaoId: $acaoId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(intervencaoId, acaoId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IntervencaoAcaoData &&
          other.intervencaoId == this.intervencaoId &&
          other.acaoId == this.acaoId);
}

class IntervencaoAcaoCompanion extends UpdateCompanion<IntervencaoAcaoData> {
  final Value<int> intervencaoId;
  final Value<int> acaoId;
  final Value<int> rowid;
  const IntervencaoAcaoCompanion({
    this.intervencaoId = const Value.absent(),
    this.acaoId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  IntervencaoAcaoCompanion.insert({
    required int intervencaoId,
    required int acaoId,
    this.rowid = const Value.absent(),
  })  : intervencaoId = Value(intervencaoId),
        acaoId = Value(acaoId);
  static Insertable<IntervencaoAcaoData> custom({
    Expression<int>? intervencaoId,
    Expression<int>? acaoId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (intervencaoId != null) 'intervencao_id': intervencaoId,
      if (acaoId != null) 'acao_id': acaoId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  IntervencaoAcaoCompanion copyWith(
      {Value<int>? intervencaoId, Value<int>? acaoId, Value<int>? rowid}) {
    return IntervencaoAcaoCompanion(
      intervencaoId: intervencaoId ?? this.intervencaoId,
      acaoId: acaoId ?? this.acaoId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (intervencaoId.present) {
      map['intervencao_id'] = Variable<int>(intervencaoId.value);
    }
    if (acaoId.present) {
      map['acao_id'] = Variable<int>(acaoId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IntervencaoAcaoCompanion(')
          ..write('intervencaoId: $intervencaoId, ')
          ..write('acaoId: $acaoId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $NecessidadesTable necessidades = $NecessidadesTable(this);
  late final $SinaisTable sinais = $SinaisTable(this);
  late final $DiagnosticosTable diagnosticos = $DiagnosticosTable(this);
  late final $DiagnosticoSinalTable diagnosticoSinal =
      $DiagnosticoSinalTable(this);
  late final $ResultadosTable resultados = $ResultadosTable(this);
  late final $DiagnosticoResultadoTable diagnosticoResultado =
      $DiagnosticoResultadoTable(this);
  late final $IndicadoresTable indicadores = $IndicadoresTable(this);
  late final $ResultadoIndicadorTable resultadoIndicador =
      $ResultadoIndicadorTable(this);
  late final $IntervencoesTable intervencoes = $IntervencoesTable(this);
  late final $DiagnosticoIntervencaoTable diagnosticoIntervencao =
      $DiagnosticoIntervencaoTable(this);
  late final $AcoesTable acoes = $AcoesTable(this);
  late final $IntervencaoAcaoTable intervencaoAcao =
      $IntervencaoAcaoTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        necessidades,
        sinais,
        diagnosticos,
        diagnosticoSinal,
        resultados,
        diagnosticoResultado,
        indicadores,
        resultadoIndicador,
        intervencoes,
        diagnosticoIntervencao,
        acoes,
        intervencaoAcao
      ];
}

typedef $$NecessidadesTableCreateCompanionBuilder = NecessidadesCompanion
    Function({
  Value<int> id,
  required String nome,
});
typedef $$NecessidadesTableUpdateCompanionBuilder = NecessidadesCompanion
    Function({
  Value<int> id,
  Value<String> nome,
});

final class $$NecessidadesTableReferences
    extends BaseReferences<_$AppDatabase, $NecessidadesTable, Necessidade> {
  $$NecessidadesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$DiagnosticosTable, List<Diagnostico>>
      _diagnosticosRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.diagnosticos,
              aliasName: $_aliasNameGenerator(
                  db.necessidades.id, db.diagnosticos.necessidadeId));

  $$DiagnosticosTableProcessedTableManager get diagnosticosRefs {
    final manager = $$DiagnosticosTableTableManager($_db, $_db.diagnosticos)
        .filter((f) => f.necessidadeId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_diagnosticosRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$NecessidadesTableFilterComposer
    extends Composer<_$AppDatabase, $NecessidadesTable> {
  $$NecessidadesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnFilters(column));

  Expression<bool> diagnosticosRefs(
      Expression<bool> Function($$DiagnosticosTableFilterComposer f) f) {
    final $$DiagnosticosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.diagnosticos,
        getReferencedColumn: (t) => t.necessidadeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosticosTableFilterComposer(
              $db: $db,
              $table: $db.diagnosticos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$NecessidadesTableOrderingComposer
    extends Composer<_$AppDatabase, $NecessidadesTable> {
  $$NecessidadesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome => $composableBuilder(
      column: $table.nome, builder: (column) => ColumnOrderings(column));
}

class $$NecessidadesTableAnnotationComposer
    extends Composer<_$AppDatabase, $NecessidadesTable> {
  $$NecessidadesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  Expression<T> diagnosticosRefs<T extends Object>(
      Expression<T> Function($$DiagnosticosTableAnnotationComposer a) f) {
    final $$DiagnosticosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.diagnosticos,
        getReferencedColumn: (t) => t.necessidadeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosticosTableAnnotationComposer(
              $db: $db,
              $table: $db.diagnosticos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$NecessidadesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $NecessidadesTable,
    Necessidade,
    $$NecessidadesTableFilterComposer,
    $$NecessidadesTableOrderingComposer,
    $$NecessidadesTableAnnotationComposer,
    $$NecessidadesTableCreateCompanionBuilder,
    $$NecessidadesTableUpdateCompanionBuilder,
    (Necessidade, $$NecessidadesTableReferences),
    Necessidade,
    PrefetchHooks Function({bool diagnosticosRefs})> {
  $$NecessidadesTableTableManager(_$AppDatabase db, $NecessidadesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NecessidadesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NecessidadesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NecessidadesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> nome = const Value.absent(),
          }) =>
              NecessidadesCompanion(
            id: id,
            nome: nome,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String nome,
          }) =>
              NecessidadesCompanion.insert(
            id: id,
            nome: nome,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$NecessidadesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({diagnosticosRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (diagnosticosRefs) db.diagnosticos],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (diagnosticosRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$NecessidadesTableReferences
                            ._diagnosticosRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$NecessidadesTableReferences(db, table, p0)
                                .diagnosticosRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.necessidadeId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$NecessidadesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $NecessidadesTable,
    Necessidade,
    $$NecessidadesTableFilterComposer,
    $$NecessidadesTableOrderingComposer,
    $$NecessidadesTableAnnotationComposer,
    $$NecessidadesTableCreateCompanionBuilder,
    $$NecessidadesTableUpdateCompanionBuilder,
    (Necessidade, $$NecessidadesTableReferences),
    Necessidade,
    PrefetchHooks Function({bool diagnosticosRefs})>;
typedef $$SinaisTableCreateCompanionBuilder = SinaisCompanion Function({
  Value<int> id,
  required String descricao,
});
typedef $$SinaisTableUpdateCompanionBuilder = SinaisCompanion Function({
  Value<int> id,
  Value<String> descricao,
});

final class $$SinaisTableReferences
    extends BaseReferences<_$AppDatabase, $SinaisTable, Sinai> {
  $$SinaisTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$DiagnosticoSinalTable, List<DiagnosticoSinalData>>
      _diagnosticoSinalRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.diagnosticoSinal,
              aliasName: $_aliasNameGenerator(
                  db.sinais.id, db.diagnosticoSinal.sinalId));

  $$DiagnosticoSinalTableProcessedTableManager get diagnosticoSinalRefs {
    final manager =
        $$DiagnosticoSinalTableTableManager($_db, $_db.diagnosticoSinal)
            .filter((f) => f.sinalId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_diagnosticoSinalRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$SinaisTableFilterComposer
    extends Composer<_$AppDatabase, $SinaisTable> {
  $$SinaisTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnFilters(column));

  Expression<bool> diagnosticoSinalRefs(
      Expression<bool> Function($$DiagnosticoSinalTableFilterComposer f) f) {
    final $$DiagnosticoSinalTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.diagnosticoSinal,
        getReferencedColumn: (t) => t.sinalId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosticoSinalTableFilterComposer(
              $db: $db,
              $table: $db.diagnosticoSinal,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$SinaisTableOrderingComposer
    extends Composer<_$AppDatabase, $SinaisTable> {
  $$SinaisTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnOrderings(column));
}

class $$SinaisTableAnnotationComposer
    extends Composer<_$AppDatabase, $SinaisTable> {
  $$SinaisTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  Expression<T> diagnosticoSinalRefs<T extends Object>(
      Expression<T> Function($$DiagnosticoSinalTableAnnotationComposer a) f) {
    final $$DiagnosticoSinalTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.diagnosticoSinal,
        getReferencedColumn: (t) => t.sinalId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosticoSinalTableAnnotationComposer(
              $db: $db,
              $table: $db.diagnosticoSinal,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$SinaisTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SinaisTable,
    Sinai,
    $$SinaisTableFilterComposer,
    $$SinaisTableOrderingComposer,
    $$SinaisTableAnnotationComposer,
    $$SinaisTableCreateCompanionBuilder,
    $$SinaisTableUpdateCompanionBuilder,
    (Sinai, $$SinaisTableReferences),
    Sinai,
    PrefetchHooks Function({bool diagnosticoSinalRefs})> {
  $$SinaisTableTableManager(_$AppDatabase db, $SinaisTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SinaisTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SinaisTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SinaisTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> descricao = const Value.absent(),
          }) =>
              SinaisCompanion(
            id: id,
            descricao: descricao,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String descricao,
          }) =>
              SinaisCompanion.insert(
            id: id,
            descricao: descricao,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$SinaisTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({diagnosticoSinalRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (diagnosticoSinalRefs) db.diagnosticoSinal
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (diagnosticoSinalRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$SinaisTableReferences
                            ._diagnosticoSinalRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$SinaisTableReferences(db, table, p0)
                                .diagnosticoSinalRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.sinalId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$SinaisTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SinaisTable,
    Sinai,
    $$SinaisTableFilterComposer,
    $$SinaisTableOrderingComposer,
    $$SinaisTableAnnotationComposer,
    $$SinaisTableCreateCompanionBuilder,
    $$SinaisTableUpdateCompanionBuilder,
    (Sinai, $$SinaisTableReferences),
    Sinai,
    PrefetchHooks Function({bool diagnosticoSinalRefs})>;
typedef $$DiagnosticosTableCreateCompanionBuilder = DiagnosticosCompanion
    Function({
  Value<int> id,
  required String descricao,
  required int necessidadeId,
  Value<double?> frequencia,
});
typedef $$DiagnosticosTableUpdateCompanionBuilder = DiagnosticosCompanion
    Function({
  Value<int> id,
  Value<String> descricao,
  Value<int> necessidadeId,
  Value<double?> frequencia,
});

final class $$DiagnosticosTableReferences
    extends BaseReferences<_$AppDatabase, $DiagnosticosTable, Diagnostico> {
  $$DiagnosticosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $NecessidadesTable _necessidadeIdTable(_$AppDatabase db) =>
      db.necessidades.createAlias($_aliasNameGenerator(
          db.diagnosticos.necessidadeId, db.necessidades.id));

  $$NecessidadesTableProcessedTableManager? get necessidadeId {
    if ($_item.necessidadeId == null) return null;
    final manager = $$NecessidadesTableTableManager($_db, $_db.necessidades)
        .filter((f) => f.id($_item.necessidadeId!));
    final item = $_typedResult.readTableOrNull(_necessidadeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$DiagnosticoSinalTable, List<DiagnosticoSinalData>>
      _diagnosticoSinalRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.diagnosticoSinal,
              aliasName: $_aliasNameGenerator(
                  db.diagnosticos.id, db.diagnosticoSinal.diagnosticoId));

  $$DiagnosticoSinalTableProcessedTableManager get diagnosticoSinalRefs {
    final manager =
        $$DiagnosticoSinalTableTableManager($_db, $_db.diagnosticoSinal)
            .filter((f) => f.diagnosticoId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_diagnosticoSinalRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DiagnosticoResultadoTable,
      List<DiagnosticoResultadoData>> _diagnosticoResultadoRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.diagnosticoResultado,
          aliasName: $_aliasNameGenerator(
              db.diagnosticos.id, db.diagnosticoResultado.diagnosticoId));

  $$DiagnosticoResultadoTableProcessedTableManager
      get diagnosticoResultadoRefs {
    final manager =
        $$DiagnosticoResultadoTableTableManager($_db, $_db.diagnosticoResultado)
            .filter((f) => f.diagnosticoId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_diagnosticoResultadoRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DiagnosticoIntervencaoTable,
      List<DiagnosticoIntervencaoData>> _diagnosticoIntervencaoRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.diagnosticoIntervencao,
          aliasName: $_aliasNameGenerator(
              db.diagnosticos.id, db.diagnosticoIntervencao.diagnosticoId));

  $$DiagnosticoIntervencaoTableProcessedTableManager
      get diagnosticoIntervencaoRefs {
    final manager = $$DiagnosticoIntervencaoTableTableManager(
            $_db, $_db.diagnosticoIntervencao)
        .filter((f) => f.diagnosticoId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_diagnosticoIntervencaoRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$DiagnosticosTableFilterComposer
    extends Composer<_$AppDatabase, $DiagnosticosTable> {
  $$DiagnosticosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get frequencia => $composableBuilder(
      column: $table.frequencia, builder: (column) => ColumnFilters(column));

  $$NecessidadesTableFilterComposer get necessidadeId {
    final $$NecessidadesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.necessidadeId,
        referencedTable: $db.necessidades,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NecessidadesTableFilterComposer(
              $db: $db,
              $table: $db.necessidades,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> diagnosticoSinalRefs(
      Expression<bool> Function($$DiagnosticoSinalTableFilterComposer f) f) {
    final $$DiagnosticoSinalTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.diagnosticoSinal,
        getReferencedColumn: (t) => t.diagnosticoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosticoSinalTableFilterComposer(
              $db: $db,
              $table: $db.diagnosticoSinal,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> diagnosticoResultadoRefs(
      Expression<bool> Function($$DiagnosticoResultadoTableFilterComposer f)
          f) {
    final $$DiagnosticoResultadoTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.diagnosticoResultado,
        getReferencedColumn: (t) => t.diagnosticoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosticoResultadoTableFilterComposer(
              $db: $db,
              $table: $db.diagnosticoResultado,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> diagnosticoIntervencaoRefs(
      Expression<bool> Function($$DiagnosticoIntervencaoTableFilterComposer f)
          f) {
    final $$DiagnosticoIntervencaoTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.diagnosticoIntervencao,
            getReferencedColumn: (t) => t.diagnosticoId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DiagnosticoIntervencaoTableFilterComposer(
                  $db: $db,
                  $table: $db.diagnosticoIntervencao,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$DiagnosticosTableOrderingComposer
    extends Composer<_$AppDatabase, $DiagnosticosTable> {
  $$DiagnosticosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get frequencia => $composableBuilder(
      column: $table.frequencia, builder: (column) => ColumnOrderings(column));

  $$NecessidadesTableOrderingComposer get necessidadeId {
    final $$NecessidadesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.necessidadeId,
        referencedTable: $db.necessidades,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NecessidadesTableOrderingComposer(
              $db: $db,
              $table: $db.necessidades,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DiagnosticosTableAnnotationComposer
    extends Composer<_$AppDatabase, $DiagnosticosTable> {
  $$DiagnosticosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<double> get frequencia => $composableBuilder(
      column: $table.frequencia, builder: (column) => column);

  $$NecessidadesTableAnnotationComposer get necessidadeId {
    final $$NecessidadesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.necessidadeId,
        referencedTable: $db.necessidades,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NecessidadesTableAnnotationComposer(
              $db: $db,
              $table: $db.necessidades,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> diagnosticoSinalRefs<T extends Object>(
      Expression<T> Function($$DiagnosticoSinalTableAnnotationComposer a) f) {
    final $$DiagnosticoSinalTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.diagnosticoSinal,
        getReferencedColumn: (t) => t.diagnosticoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosticoSinalTableAnnotationComposer(
              $db: $db,
              $table: $db.diagnosticoSinal,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> diagnosticoResultadoRefs<T extends Object>(
      Expression<T> Function($$DiagnosticoResultadoTableAnnotationComposer a)
          f) {
    final $$DiagnosticoResultadoTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.diagnosticoResultado,
            getReferencedColumn: (t) => t.diagnosticoId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DiagnosticoResultadoTableAnnotationComposer(
                  $db: $db,
                  $table: $db.diagnosticoResultado,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> diagnosticoIntervencaoRefs<T extends Object>(
      Expression<T> Function($$DiagnosticoIntervencaoTableAnnotationComposer a)
          f) {
    final $$DiagnosticoIntervencaoTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.diagnosticoIntervencao,
            getReferencedColumn: (t) => t.diagnosticoId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DiagnosticoIntervencaoTableAnnotationComposer(
                  $db: $db,
                  $table: $db.diagnosticoIntervencao,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$DiagnosticosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DiagnosticosTable,
    Diagnostico,
    $$DiagnosticosTableFilterComposer,
    $$DiagnosticosTableOrderingComposer,
    $$DiagnosticosTableAnnotationComposer,
    $$DiagnosticosTableCreateCompanionBuilder,
    $$DiagnosticosTableUpdateCompanionBuilder,
    (Diagnostico, $$DiagnosticosTableReferences),
    Diagnostico,
    PrefetchHooks Function(
        {bool necessidadeId,
        bool diagnosticoSinalRefs,
        bool diagnosticoResultadoRefs,
        bool diagnosticoIntervencaoRefs})> {
  $$DiagnosticosTableTableManager(_$AppDatabase db, $DiagnosticosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiagnosticosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DiagnosticosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DiagnosticosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> descricao = const Value.absent(),
            Value<int> necessidadeId = const Value.absent(),
            Value<double?> frequencia = const Value.absent(),
          }) =>
              DiagnosticosCompanion(
            id: id,
            descricao: descricao,
            necessidadeId: necessidadeId,
            frequencia: frequencia,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String descricao,
            required int necessidadeId,
            Value<double?> frequencia = const Value.absent(),
          }) =>
              DiagnosticosCompanion.insert(
            id: id,
            descricao: descricao,
            necessidadeId: necessidadeId,
            frequencia: frequencia,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DiagnosticosTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {necessidadeId = false,
              diagnosticoSinalRefs = false,
              diagnosticoResultadoRefs = false,
              diagnosticoIntervencaoRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (diagnosticoSinalRefs) db.diagnosticoSinal,
                if (diagnosticoResultadoRefs) db.diagnosticoResultado,
                if (diagnosticoIntervencaoRefs) db.diagnosticoIntervencao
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
                      dynamic>>(state) {
                if (necessidadeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.necessidadeId,
                    referencedTable:
                        $$DiagnosticosTableReferences._necessidadeIdTable(db),
                    referencedColumn: $$DiagnosticosTableReferences
                        ._necessidadeIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (diagnosticoSinalRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$DiagnosticosTableReferences
                            ._diagnosticoSinalRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DiagnosticosTableReferences(db, table, p0)
                                .diagnosticoSinalRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.diagnosticoId == item.id),
                        typedResults: items),
                  if (diagnosticoResultadoRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$DiagnosticosTableReferences
                            ._diagnosticoResultadoRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DiagnosticosTableReferences(db, table, p0)
                                .diagnosticoResultadoRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.diagnosticoId == item.id),
                        typedResults: items),
                  if (diagnosticoIntervencaoRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$DiagnosticosTableReferences
                            ._diagnosticoIntervencaoRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DiagnosticosTableReferences(db, table, p0)
                                .diagnosticoIntervencaoRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.diagnosticoId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$DiagnosticosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DiagnosticosTable,
    Diagnostico,
    $$DiagnosticosTableFilterComposer,
    $$DiagnosticosTableOrderingComposer,
    $$DiagnosticosTableAnnotationComposer,
    $$DiagnosticosTableCreateCompanionBuilder,
    $$DiagnosticosTableUpdateCompanionBuilder,
    (Diagnostico, $$DiagnosticosTableReferences),
    Diagnostico,
    PrefetchHooks Function(
        {bool necessidadeId,
        bool diagnosticoSinalRefs,
        bool diagnosticoResultadoRefs,
        bool diagnosticoIntervencaoRefs})>;
typedef $$DiagnosticoSinalTableCreateCompanionBuilder
    = DiagnosticoSinalCompanion Function({
  required int diagnosticoId,
  required int sinalId,
  Value<int> rowid,
});
typedef $$DiagnosticoSinalTableUpdateCompanionBuilder
    = DiagnosticoSinalCompanion Function({
  Value<int> diagnosticoId,
  Value<int> sinalId,
  Value<int> rowid,
});

final class $$DiagnosticoSinalTableReferences extends BaseReferences<
    _$AppDatabase, $DiagnosticoSinalTable, DiagnosticoSinalData> {
  $$DiagnosticoSinalTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $DiagnosticosTable _diagnosticoIdTable(_$AppDatabase db) =>
      db.diagnosticos.createAlias($_aliasNameGenerator(
          db.diagnosticoSinal.diagnosticoId, db.diagnosticos.id));

  $$DiagnosticosTableProcessedTableManager? get diagnosticoId {
    if ($_item.diagnosticoId == null) return null;
    final manager = $$DiagnosticosTableTableManager($_db, $_db.diagnosticos)
        .filter((f) => f.id($_item.diagnosticoId!));
    final item = $_typedResult.readTableOrNull(_diagnosticoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $SinaisTable _sinalIdTable(_$AppDatabase db) => db.sinais.createAlias(
      $_aliasNameGenerator(db.diagnosticoSinal.sinalId, db.sinais.id));

  $$SinaisTableProcessedTableManager? get sinalId {
    if ($_item.sinalId == null) return null;
    final manager = $$SinaisTableTableManager($_db, $_db.sinais)
        .filter((f) => f.id($_item.sinalId!));
    final item = $_typedResult.readTableOrNull(_sinalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DiagnosticoSinalTableFilterComposer
    extends Composer<_$AppDatabase, $DiagnosticoSinalTable> {
  $$DiagnosticoSinalTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$DiagnosticosTableFilterComposer get diagnosticoId {
    final $$DiagnosticosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.diagnosticoId,
        referencedTable: $db.diagnosticos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosticosTableFilterComposer(
              $db: $db,
              $table: $db.diagnosticos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SinaisTableFilterComposer get sinalId {
    final $$SinaisTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sinalId,
        referencedTable: $db.sinais,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SinaisTableFilterComposer(
              $db: $db,
              $table: $db.sinais,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DiagnosticoSinalTableOrderingComposer
    extends Composer<_$AppDatabase, $DiagnosticoSinalTable> {
  $$DiagnosticoSinalTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$DiagnosticosTableOrderingComposer get diagnosticoId {
    final $$DiagnosticosTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.diagnosticoId,
        referencedTable: $db.diagnosticos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosticosTableOrderingComposer(
              $db: $db,
              $table: $db.diagnosticos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SinaisTableOrderingComposer get sinalId {
    final $$SinaisTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sinalId,
        referencedTable: $db.sinais,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SinaisTableOrderingComposer(
              $db: $db,
              $table: $db.sinais,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DiagnosticoSinalTableAnnotationComposer
    extends Composer<_$AppDatabase, $DiagnosticoSinalTable> {
  $$DiagnosticoSinalTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$DiagnosticosTableAnnotationComposer get diagnosticoId {
    final $$DiagnosticosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.diagnosticoId,
        referencedTable: $db.diagnosticos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosticosTableAnnotationComposer(
              $db: $db,
              $table: $db.diagnosticos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SinaisTableAnnotationComposer get sinalId {
    final $$SinaisTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sinalId,
        referencedTable: $db.sinais,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SinaisTableAnnotationComposer(
              $db: $db,
              $table: $db.sinais,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DiagnosticoSinalTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DiagnosticoSinalTable,
    DiagnosticoSinalData,
    $$DiagnosticoSinalTableFilterComposer,
    $$DiagnosticoSinalTableOrderingComposer,
    $$DiagnosticoSinalTableAnnotationComposer,
    $$DiagnosticoSinalTableCreateCompanionBuilder,
    $$DiagnosticoSinalTableUpdateCompanionBuilder,
    (DiagnosticoSinalData, $$DiagnosticoSinalTableReferences),
    DiagnosticoSinalData,
    PrefetchHooks Function({bool diagnosticoId, bool sinalId})> {
  $$DiagnosticoSinalTableTableManager(
      _$AppDatabase db, $DiagnosticoSinalTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiagnosticoSinalTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DiagnosticoSinalTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DiagnosticoSinalTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> diagnosticoId = const Value.absent(),
            Value<int> sinalId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DiagnosticoSinalCompanion(
            diagnosticoId: diagnosticoId,
            sinalId: sinalId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int diagnosticoId,
            required int sinalId,
            Value<int> rowid = const Value.absent(),
          }) =>
              DiagnosticoSinalCompanion.insert(
            diagnosticoId: diagnosticoId,
            sinalId: sinalId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DiagnosticoSinalTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({diagnosticoId = false, sinalId = false}) {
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
                      dynamic>>(state) {
                if (diagnosticoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.diagnosticoId,
                    referencedTable: $$DiagnosticoSinalTableReferences
                        ._diagnosticoIdTable(db),
                    referencedColumn: $$DiagnosticoSinalTableReferences
                        ._diagnosticoIdTable(db)
                        .id,
                  ) as T;
                }
                if (sinalId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.sinalId,
                    referencedTable:
                        $$DiagnosticoSinalTableReferences._sinalIdTable(db),
                    referencedColumn:
                        $$DiagnosticoSinalTableReferences._sinalIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$DiagnosticoSinalTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DiagnosticoSinalTable,
    DiagnosticoSinalData,
    $$DiagnosticoSinalTableFilterComposer,
    $$DiagnosticoSinalTableOrderingComposer,
    $$DiagnosticoSinalTableAnnotationComposer,
    $$DiagnosticoSinalTableCreateCompanionBuilder,
    $$DiagnosticoSinalTableUpdateCompanionBuilder,
    (DiagnosticoSinalData, $$DiagnosticoSinalTableReferences),
    DiagnosticoSinalData,
    PrefetchHooks Function({bool diagnosticoId, bool sinalId})>;
typedef $$ResultadosTableCreateCompanionBuilder = ResultadosCompanion Function({
  Value<int> id,
  required String descricao,
});
typedef $$ResultadosTableUpdateCompanionBuilder = ResultadosCompanion Function({
  Value<int> id,
  Value<String> descricao,
});

final class $$ResultadosTableReferences
    extends BaseReferences<_$AppDatabase, $ResultadosTable, Resultado> {
  $$ResultadosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$DiagnosticoResultadoTable,
      List<DiagnosticoResultadoData>> _diagnosticoResultadoRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.diagnosticoResultado,
          aliasName: $_aliasNameGenerator(
              db.resultados.id, db.diagnosticoResultado.resultadoId));

  $$DiagnosticoResultadoTableProcessedTableManager
      get diagnosticoResultadoRefs {
    final manager =
        $$DiagnosticoResultadoTableTableManager($_db, $_db.diagnosticoResultado)
            .filter((f) => f.resultadoId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_diagnosticoResultadoRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ResultadoIndicadorTable,
      List<ResultadoIndicadorData>> _resultadoIndicadorRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.resultadoIndicador,
          aliasName: $_aliasNameGenerator(
              db.resultados.id, db.resultadoIndicador.resultadoId));

  $$ResultadoIndicadorTableProcessedTableManager get resultadoIndicadorRefs {
    final manager =
        $$ResultadoIndicadorTableTableManager($_db, $_db.resultadoIndicador)
            .filter((f) => f.resultadoId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_resultadoIndicadorRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ResultadosTableFilterComposer
    extends Composer<_$AppDatabase, $ResultadosTable> {
  $$ResultadosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnFilters(column));

  Expression<bool> diagnosticoResultadoRefs(
      Expression<bool> Function($$DiagnosticoResultadoTableFilterComposer f)
          f) {
    final $$DiagnosticoResultadoTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.diagnosticoResultado,
        getReferencedColumn: (t) => t.resultadoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosticoResultadoTableFilterComposer(
              $db: $db,
              $table: $db.diagnosticoResultado,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> resultadoIndicadorRefs(
      Expression<bool> Function($$ResultadoIndicadorTableFilterComposer f) f) {
    final $$ResultadoIndicadorTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.resultadoIndicador,
        getReferencedColumn: (t) => t.resultadoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ResultadoIndicadorTableFilterComposer(
              $db: $db,
              $table: $db.resultadoIndicador,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ResultadosTableOrderingComposer
    extends Composer<_$AppDatabase, $ResultadosTable> {
  $$ResultadosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnOrderings(column));
}

class $$ResultadosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ResultadosTable> {
  $$ResultadosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  Expression<T> diagnosticoResultadoRefs<T extends Object>(
      Expression<T> Function($$DiagnosticoResultadoTableAnnotationComposer a)
          f) {
    final $$DiagnosticoResultadoTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.diagnosticoResultado,
            getReferencedColumn: (t) => t.resultadoId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DiagnosticoResultadoTableAnnotationComposer(
                  $db: $db,
                  $table: $db.diagnosticoResultado,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> resultadoIndicadorRefs<T extends Object>(
      Expression<T> Function($$ResultadoIndicadorTableAnnotationComposer a) f) {
    final $$ResultadoIndicadorTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.resultadoIndicador,
            getReferencedColumn: (t) => t.resultadoId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ResultadoIndicadorTableAnnotationComposer(
                  $db: $db,
                  $table: $db.resultadoIndicador,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$ResultadosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ResultadosTable,
    Resultado,
    $$ResultadosTableFilterComposer,
    $$ResultadosTableOrderingComposer,
    $$ResultadosTableAnnotationComposer,
    $$ResultadosTableCreateCompanionBuilder,
    $$ResultadosTableUpdateCompanionBuilder,
    (Resultado, $$ResultadosTableReferences),
    Resultado,
    PrefetchHooks Function(
        {bool diagnosticoResultadoRefs, bool resultadoIndicadorRefs})> {
  $$ResultadosTableTableManager(_$AppDatabase db, $ResultadosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ResultadosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ResultadosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ResultadosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> descricao = const Value.absent(),
          }) =>
              ResultadosCompanion(
            id: id,
            descricao: descricao,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String descricao,
          }) =>
              ResultadosCompanion.insert(
            id: id,
            descricao: descricao,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ResultadosTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {diagnosticoResultadoRefs = false,
              resultadoIndicadorRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (diagnosticoResultadoRefs) db.diagnosticoResultado,
                if (resultadoIndicadorRefs) db.resultadoIndicador
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (diagnosticoResultadoRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$ResultadosTableReferences
                            ._diagnosticoResultadoRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ResultadosTableReferences(db, table, p0)
                                .diagnosticoResultadoRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.resultadoId == item.id),
                        typedResults: items),
                  if (resultadoIndicadorRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$ResultadosTableReferences
                            ._resultadoIndicadorRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ResultadosTableReferences(db, table, p0)
                                .resultadoIndicadorRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.resultadoId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ResultadosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ResultadosTable,
    Resultado,
    $$ResultadosTableFilterComposer,
    $$ResultadosTableOrderingComposer,
    $$ResultadosTableAnnotationComposer,
    $$ResultadosTableCreateCompanionBuilder,
    $$ResultadosTableUpdateCompanionBuilder,
    (Resultado, $$ResultadosTableReferences),
    Resultado,
    PrefetchHooks Function(
        {bool diagnosticoResultadoRefs, bool resultadoIndicadorRefs})>;
typedef $$DiagnosticoResultadoTableCreateCompanionBuilder
    = DiagnosticoResultadoCompanion Function({
  required int diagnosticoId,
  required int resultadoId,
  Value<int> rowid,
});
typedef $$DiagnosticoResultadoTableUpdateCompanionBuilder
    = DiagnosticoResultadoCompanion Function({
  Value<int> diagnosticoId,
  Value<int> resultadoId,
  Value<int> rowid,
});

final class $$DiagnosticoResultadoTableReferences extends BaseReferences<
    _$AppDatabase, $DiagnosticoResultadoTable, DiagnosticoResultadoData> {
  $$DiagnosticoResultadoTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $DiagnosticosTable _diagnosticoIdTable(_$AppDatabase db) =>
      db.diagnosticos.createAlias($_aliasNameGenerator(
          db.diagnosticoResultado.diagnosticoId, db.diagnosticos.id));

  $$DiagnosticosTableProcessedTableManager? get diagnosticoId {
    if ($_item.diagnosticoId == null) return null;
    final manager = $$DiagnosticosTableTableManager($_db, $_db.diagnosticos)
        .filter((f) => f.id($_item.diagnosticoId!));
    final item = $_typedResult.readTableOrNull(_diagnosticoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ResultadosTable _resultadoIdTable(_$AppDatabase db) =>
      db.resultados.createAlias($_aliasNameGenerator(
          db.diagnosticoResultado.resultadoId, db.resultados.id));

  $$ResultadosTableProcessedTableManager? get resultadoId {
    if ($_item.resultadoId == null) return null;
    final manager = $$ResultadosTableTableManager($_db, $_db.resultados)
        .filter((f) => f.id($_item.resultadoId!));
    final item = $_typedResult.readTableOrNull(_resultadoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DiagnosticoResultadoTableFilterComposer
    extends Composer<_$AppDatabase, $DiagnosticoResultadoTable> {
  $$DiagnosticoResultadoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$DiagnosticosTableFilterComposer get diagnosticoId {
    final $$DiagnosticosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.diagnosticoId,
        referencedTable: $db.diagnosticos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosticosTableFilterComposer(
              $db: $db,
              $table: $db.diagnosticos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ResultadosTableFilterComposer get resultadoId {
    final $$ResultadosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.resultadoId,
        referencedTable: $db.resultados,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ResultadosTableFilterComposer(
              $db: $db,
              $table: $db.resultados,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DiagnosticoResultadoTableOrderingComposer
    extends Composer<_$AppDatabase, $DiagnosticoResultadoTable> {
  $$DiagnosticoResultadoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$DiagnosticosTableOrderingComposer get diagnosticoId {
    final $$DiagnosticosTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.diagnosticoId,
        referencedTable: $db.diagnosticos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosticosTableOrderingComposer(
              $db: $db,
              $table: $db.diagnosticos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ResultadosTableOrderingComposer get resultadoId {
    final $$ResultadosTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.resultadoId,
        referencedTable: $db.resultados,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ResultadosTableOrderingComposer(
              $db: $db,
              $table: $db.resultados,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DiagnosticoResultadoTableAnnotationComposer
    extends Composer<_$AppDatabase, $DiagnosticoResultadoTable> {
  $$DiagnosticoResultadoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$DiagnosticosTableAnnotationComposer get diagnosticoId {
    final $$DiagnosticosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.diagnosticoId,
        referencedTable: $db.diagnosticos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosticosTableAnnotationComposer(
              $db: $db,
              $table: $db.diagnosticos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ResultadosTableAnnotationComposer get resultadoId {
    final $$ResultadosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.resultadoId,
        referencedTable: $db.resultados,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ResultadosTableAnnotationComposer(
              $db: $db,
              $table: $db.resultados,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DiagnosticoResultadoTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DiagnosticoResultadoTable,
    DiagnosticoResultadoData,
    $$DiagnosticoResultadoTableFilterComposer,
    $$DiagnosticoResultadoTableOrderingComposer,
    $$DiagnosticoResultadoTableAnnotationComposer,
    $$DiagnosticoResultadoTableCreateCompanionBuilder,
    $$DiagnosticoResultadoTableUpdateCompanionBuilder,
    (DiagnosticoResultadoData, $$DiagnosticoResultadoTableReferences),
    DiagnosticoResultadoData,
    PrefetchHooks Function({bool diagnosticoId, bool resultadoId})> {
  $$DiagnosticoResultadoTableTableManager(
      _$AppDatabase db, $DiagnosticoResultadoTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiagnosticoResultadoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DiagnosticoResultadoTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DiagnosticoResultadoTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> diagnosticoId = const Value.absent(),
            Value<int> resultadoId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DiagnosticoResultadoCompanion(
            diagnosticoId: diagnosticoId,
            resultadoId: resultadoId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int diagnosticoId,
            required int resultadoId,
            Value<int> rowid = const Value.absent(),
          }) =>
              DiagnosticoResultadoCompanion.insert(
            diagnosticoId: diagnosticoId,
            resultadoId: resultadoId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DiagnosticoResultadoTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {diagnosticoId = false, resultadoId = false}) {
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
                      dynamic>>(state) {
                if (diagnosticoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.diagnosticoId,
                    referencedTable: $$DiagnosticoResultadoTableReferences
                        ._diagnosticoIdTable(db),
                    referencedColumn: $$DiagnosticoResultadoTableReferences
                        ._diagnosticoIdTable(db)
                        .id,
                  ) as T;
                }
                if (resultadoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.resultadoId,
                    referencedTable: $$DiagnosticoResultadoTableReferences
                        ._resultadoIdTable(db),
                    referencedColumn: $$DiagnosticoResultadoTableReferences
                        ._resultadoIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$DiagnosticoResultadoTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $DiagnosticoResultadoTable,
        DiagnosticoResultadoData,
        $$DiagnosticoResultadoTableFilterComposer,
        $$DiagnosticoResultadoTableOrderingComposer,
        $$DiagnosticoResultadoTableAnnotationComposer,
        $$DiagnosticoResultadoTableCreateCompanionBuilder,
        $$DiagnosticoResultadoTableUpdateCompanionBuilder,
        (DiagnosticoResultadoData, $$DiagnosticoResultadoTableReferences),
        DiagnosticoResultadoData,
        PrefetchHooks Function({bool diagnosticoId, bool resultadoId})>;
typedef $$IndicadoresTableCreateCompanionBuilder = IndicadoresCompanion
    Function({
  Value<int> id,
  required String descricao,
});
typedef $$IndicadoresTableUpdateCompanionBuilder = IndicadoresCompanion
    Function({
  Value<int> id,
  Value<String> descricao,
});

final class $$IndicadoresTableReferences
    extends BaseReferences<_$AppDatabase, $IndicadoresTable, Indicadore> {
  $$IndicadoresTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ResultadoIndicadorTable,
      List<ResultadoIndicadorData>> _resultadoIndicadorRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.resultadoIndicador,
          aliasName: $_aliasNameGenerator(
              db.indicadores.id, db.resultadoIndicador.indicadorId));

  $$ResultadoIndicadorTableProcessedTableManager get resultadoIndicadorRefs {
    final manager =
        $$ResultadoIndicadorTableTableManager($_db, $_db.resultadoIndicador)
            .filter((f) => f.indicadorId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_resultadoIndicadorRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$IndicadoresTableFilterComposer
    extends Composer<_$AppDatabase, $IndicadoresTable> {
  $$IndicadoresTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnFilters(column));

  Expression<bool> resultadoIndicadorRefs(
      Expression<bool> Function($$ResultadoIndicadorTableFilterComposer f) f) {
    final $$ResultadoIndicadorTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.resultadoIndicador,
        getReferencedColumn: (t) => t.indicadorId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ResultadoIndicadorTableFilterComposer(
              $db: $db,
              $table: $db.resultadoIndicador,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$IndicadoresTableOrderingComposer
    extends Composer<_$AppDatabase, $IndicadoresTable> {
  $$IndicadoresTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnOrderings(column));
}

class $$IndicadoresTableAnnotationComposer
    extends Composer<_$AppDatabase, $IndicadoresTable> {
  $$IndicadoresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  Expression<T> resultadoIndicadorRefs<T extends Object>(
      Expression<T> Function($$ResultadoIndicadorTableAnnotationComposer a) f) {
    final $$ResultadoIndicadorTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.resultadoIndicador,
            getReferencedColumn: (t) => t.indicadorId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ResultadoIndicadorTableAnnotationComposer(
                  $db: $db,
                  $table: $db.resultadoIndicador,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$IndicadoresTableTableManager extends RootTableManager<
    _$AppDatabase,
    $IndicadoresTable,
    Indicadore,
    $$IndicadoresTableFilterComposer,
    $$IndicadoresTableOrderingComposer,
    $$IndicadoresTableAnnotationComposer,
    $$IndicadoresTableCreateCompanionBuilder,
    $$IndicadoresTableUpdateCompanionBuilder,
    (Indicadore, $$IndicadoresTableReferences),
    Indicadore,
    PrefetchHooks Function({bool resultadoIndicadorRefs})> {
  $$IndicadoresTableTableManager(_$AppDatabase db, $IndicadoresTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IndicadoresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IndicadoresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IndicadoresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> descricao = const Value.absent(),
          }) =>
              IndicadoresCompanion(
            id: id,
            descricao: descricao,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String descricao,
          }) =>
              IndicadoresCompanion.insert(
            id: id,
            descricao: descricao,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$IndicadoresTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({resultadoIndicadorRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (resultadoIndicadorRefs) db.resultadoIndicador
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (resultadoIndicadorRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$IndicadoresTableReferences
                            ._resultadoIndicadorRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$IndicadoresTableReferences(db, table, p0)
                                .resultadoIndicadorRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.indicadorId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$IndicadoresTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $IndicadoresTable,
    Indicadore,
    $$IndicadoresTableFilterComposer,
    $$IndicadoresTableOrderingComposer,
    $$IndicadoresTableAnnotationComposer,
    $$IndicadoresTableCreateCompanionBuilder,
    $$IndicadoresTableUpdateCompanionBuilder,
    (Indicadore, $$IndicadoresTableReferences),
    Indicadore,
    PrefetchHooks Function({bool resultadoIndicadorRefs})>;
typedef $$ResultadoIndicadorTableCreateCompanionBuilder
    = ResultadoIndicadorCompanion Function({
  required int resultadoId,
  required int indicadorId,
  Value<int> rowid,
});
typedef $$ResultadoIndicadorTableUpdateCompanionBuilder
    = ResultadoIndicadorCompanion Function({
  Value<int> resultadoId,
  Value<int> indicadorId,
  Value<int> rowid,
});

final class $$ResultadoIndicadorTableReferences extends BaseReferences<
    _$AppDatabase, $ResultadoIndicadorTable, ResultadoIndicadorData> {
  $$ResultadoIndicadorTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ResultadosTable _resultadoIdTable(_$AppDatabase db) =>
      db.resultados.createAlias($_aliasNameGenerator(
          db.resultadoIndicador.resultadoId, db.resultados.id));

  $$ResultadosTableProcessedTableManager? get resultadoId {
    if ($_item.resultadoId == null) return null;
    final manager = $$ResultadosTableTableManager($_db, $_db.resultados)
        .filter((f) => f.id($_item.resultadoId!));
    final item = $_typedResult.readTableOrNull(_resultadoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $IndicadoresTable _indicadorIdTable(_$AppDatabase db) =>
      db.indicadores.createAlias($_aliasNameGenerator(
          db.resultadoIndicador.indicadorId, db.indicadores.id));

  $$IndicadoresTableProcessedTableManager? get indicadorId {
    if ($_item.indicadorId == null) return null;
    final manager = $$IndicadoresTableTableManager($_db, $_db.indicadores)
        .filter((f) => f.id($_item.indicadorId!));
    final item = $_typedResult.readTableOrNull(_indicadorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ResultadoIndicadorTableFilterComposer
    extends Composer<_$AppDatabase, $ResultadoIndicadorTable> {
  $$ResultadoIndicadorTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ResultadosTableFilterComposer get resultadoId {
    final $$ResultadosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.resultadoId,
        referencedTable: $db.resultados,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ResultadosTableFilterComposer(
              $db: $db,
              $table: $db.resultados,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$IndicadoresTableFilterComposer get indicadorId {
    final $$IndicadoresTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.indicadorId,
        referencedTable: $db.indicadores,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IndicadoresTableFilterComposer(
              $db: $db,
              $table: $db.indicadores,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ResultadoIndicadorTableOrderingComposer
    extends Composer<_$AppDatabase, $ResultadoIndicadorTable> {
  $$ResultadoIndicadorTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ResultadosTableOrderingComposer get resultadoId {
    final $$ResultadosTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.resultadoId,
        referencedTable: $db.resultados,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ResultadosTableOrderingComposer(
              $db: $db,
              $table: $db.resultados,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$IndicadoresTableOrderingComposer get indicadorId {
    final $$IndicadoresTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.indicadorId,
        referencedTable: $db.indicadores,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IndicadoresTableOrderingComposer(
              $db: $db,
              $table: $db.indicadores,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ResultadoIndicadorTableAnnotationComposer
    extends Composer<_$AppDatabase, $ResultadoIndicadorTable> {
  $$ResultadoIndicadorTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ResultadosTableAnnotationComposer get resultadoId {
    final $$ResultadosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.resultadoId,
        referencedTable: $db.resultados,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ResultadosTableAnnotationComposer(
              $db: $db,
              $table: $db.resultados,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$IndicadoresTableAnnotationComposer get indicadorId {
    final $$IndicadoresTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.indicadorId,
        referencedTable: $db.indicadores,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IndicadoresTableAnnotationComposer(
              $db: $db,
              $table: $db.indicadores,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ResultadoIndicadorTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ResultadoIndicadorTable,
    ResultadoIndicadorData,
    $$ResultadoIndicadorTableFilterComposer,
    $$ResultadoIndicadorTableOrderingComposer,
    $$ResultadoIndicadorTableAnnotationComposer,
    $$ResultadoIndicadorTableCreateCompanionBuilder,
    $$ResultadoIndicadorTableUpdateCompanionBuilder,
    (ResultadoIndicadorData, $$ResultadoIndicadorTableReferences),
    ResultadoIndicadorData,
    PrefetchHooks Function({bool resultadoId, bool indicadorId})> {
  $$ResultadoIndicadorTableTableManager(
      _$AppDatabase db, $ResultadoIndicadorTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ResultadoIndicadorTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ResultadoIndicadorTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ResultadoIndicadorTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> resultadoId = const Value.absent(),
            Value<int> indicadorId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ResultadoIndicadorCompanion(
            resultadoId: resultadoId,
            indicadorId: indicadorId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int resultadoId,
            required int indicadorId,
            Value<int> rowid = const Value.absent(),
          }) =>
              ResultadoIndicadorCompanion.insert(
            resultadoId: resultadoId,
            indicadorId: indicadorId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ResultadoIndicadorTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({resultadoId = false, indicadorId = false}) {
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
                      dynamic>>(state) {
                if (resultadoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.resultadoId,
                    referencedTable: $$ResultadoIndicadorTableReferences
                        ._resultadoIdTable(db),
                    referencedColumn: $$ResultadoIndicadorTableReferences
                        ._resultadoIdTable(db)
                        .id,
                  ) as T;
                }
                if (indicadorId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.indicadorId,
                    referencedTable: $$ResultadoIndicadorTableReferences
                        ._indicadorIdTable(db),
                    referencedColumn: $$ResultadoIndicadorTableReferences
                        ._indicadorIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ResultadoIndicadorTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ResultadoIndicadorTable,
    ResultadoIndicadorData,
    $$ResultadoIndicadorTableFilterComposer,
    $$ResultadoIndicadorTableOrderingComposer,
    $$ResultadoIndicadorTableAnnotationComposer,
    $$ResultadoIndicadorTableCreateCompanionBuilder,
    $$ResultadoIndicadorTableUpdateCompanionBuilder,
    (ResultadoIndicadorData, $$ResultadoIndicadorTableReferences),
    ResultadoIndicadorData,
    PrefetchHooks Function({bool resultadoId, bool indicadorId})>;
typedef $$IntervencoesTableCreateCompanionBuilder = IntervencoesCompanion
    Function({
  Value<int> id,
  required String descricao,
});
typedef $$IntervencoesTableUpdateCompanionBuilder = IntervencoesCompanion
    Function({
  Value<int> id,
  Value<String> descricao,
});

final class $$IntervencoesTableReferences
    extends BaseReferences<_$AppDatabase, $IntervencoesTable, Intervencoe> {
  $$IntervencoesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$DiagnosticoIntervencaoTable,
      List<DiagnosticoIntervencaoData>> _diagnosticoIntervencaoRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.diagnosticoIntervencao,
          aliasName: $_aliasNameGenerator(
              db.intervencoes.id, db.diagnosticoIntervencao.intervencaoId));

  $$DiagnosticoIntervencaoTableProcessedTableManager
      get diagnosticoIntervencaoRefs {
    final manager = $$DiagnosticoIntervencaoTableTableManager(
            $_db, $_db.diagnosticoIntervencao)
        .filter((f) => f.intervencaoId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_diagnosticoIntervencaoRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$IntervencaoAcaoTable, List<IntervencaoAcaoData>>
      _intervencaoAcaoRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.intervencaoAcao,
              aliasName: $_aliasNameGenerator(
                  db.intervencoes.id, db.intervencaoAcao.intervencaoId));

  $$IntervencaoAcaoTableProcessedTableManager get intervencaoAcaoRefs {
    final manager =
        $$IntervencaoAcaoTableTableManager($_db, $_db.intervencaoAcao)
            .filter((f) => f.intervencaoId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_intervencaoAcaoRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$IntervencoesTableFilterComposer
    extends Composer<_$AppDatabase, $IntervencoesTable> {
  $$IntervencoesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnFilters(column));

  Expression<bool> diagnosticoIntervencaoRefs(
      Expression<bool> Function($$DiagnosticoIntervencaoTableFilterComposer f)
          f) {
    final $$DiagnosticoIntervencaoTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.diagnosticoIntervencao,
            getReferencedColumn: (t) => t.intervencaoId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DiagnosticoIntervencaoTableFilterComposer(
                  $db: $db,
                  $table: $db.diagnosticoIntervencao,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> intervencaoAcaoRefs(
      Expression<bool> Function($$IntervencaoAcaoTableFilterComposer f) f) {
    final $$IntervencaoAcaoTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.intervencaoAcao,
        getReferencedColumn: (t) => t.intervencaoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IntervencaoAcaoTableFilterComposer(
              $db: $db,
              $table: $db.intervencaoAcao,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$IntervencoesTableOrderingComposer
    extends Composer<_$AppDatabase, $IntervencoesTable> {
  $$IntervencoesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnOrderings(column));
}

class $$IntervencoesTableAnnotationComposer
    extends Composer<_$AppDatabase, $IntervencoesTable> {
  $$IntervencoesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  Expression<T> diagnosticoIntervencaoRefs<T extends Object>(
      Expression<T> Function($$DiagnosticoIntervencaoTableAnnotationComposer a)
          f) {
    final $$DiagnosticoIntervencaoTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.diagnosticoIntervencao,
            getReferencedColumn: (t) => t.intervencaoId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DiagnosticoIntervencaoTableAnnotationComposer(
                  $db: $db,
                  $table: $db.diagnosticoIntervencao,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> intervencaoAcaoRefs<T extends Object>(
      Expression<T> Function($$IntervencaoAcaoTableAnnotationComposer a) f) {
    final $$IntervencaoAcaoTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.intervencaoAcao,
        getReferencedColumn: (t) => t.intervencaoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IntervencaoAcaoTableAnnotationComposer(
              $db: $db,
              $table: $db.intervencaoAcao,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$IntervencoesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $IntervencoesTable,
    Intervencoe,
    $$IntervencoesTableFilterComposer,
    $$IntervencoesTableOrderingComposer,
    $$IntervencoesTableAnnotationComposer,
    $$IntervencoesTableCreateCompanionBuilder,
    $$IntervencoesTableUpdateCompanionBuilder,
    (Intervencoe, $$IntervencoesTableReferences),
    Intervencoe,
    PrefetchHooks Function(
        {bool diagnosticoIntervencaoRefs, bool intervencaoAcaoRefs})> {
  $$IntervencoesTableTableManager(_$AppDatabase db, $IntervencoesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IntervencoesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IntervencoesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IntervencoesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> descricao = const Value.absent(),
          }) =>
              IntervencoesCompanion(
            id: id,
            descricao: descricao,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String descricao,
          }) =>
              IntervencoesCompanion.insert(
            id: id,
            descricao: descricao,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$IntervencoesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {diagnosticoIntervencaoRefs = false,
              intervencaoAcaoRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (diagnosticoIntervencaoRefs) db.diagnosticoIntervencao,
                if (intervencaoAcaoRefs) db.intervencaoAcao
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (diagnosticoIntervencaoRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$IntervencoesTableReferences
                            ._diagnosticoIntervencaoRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$IntervencoesTableReferences(db, table, p0)
                                .diagnosticoIntervencaoRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.intervencaoId == item.id),
                        typedResults: items),
                  if (intervencaoAcaoRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$IntervencoesTableReferences
                            ._intervencaoAcaoRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$IntervencoesTableReferences(db, table, p0)
                                .intervencaoAcaoRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.intervencaoId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$IntervencoesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $IntervencoesTable,
    Intervencoe,
    $$IntervencoesTableFilterComposer,
    $$IntervencoesTableOrderingComposer,
    $$IntervencoesTableAnnotationComposer,
    $$IntervencoesTableCreateCompanionBuilder,
    $$IntervencoesTableUpdateCompanionBuilder,
    (Intervencoe, $$IntervencoesTableReferences),
    Intervencoe,
    PrefetchHooks Function(
        {bool diagnosticoIntervencaoRefs, bool intervencaoAcaoRefs})>;
typedef $$DiagnosticoIntervencaoTableCreateCompanionBuilder
    = DiagnosticoIntervencaoCompanion Function({
  required int diagnosticoId,
  required int intervencaoId,
  Value<int> rowid,
});
typedef $$DiagnosticoIntervencaoTableUpdateCompanionBuilder
    = DiagnosticoIntervencaoCompanion Function({
  Value<int> diagnosticoId,
  Value<int> intervencaoId,
  Value<int> rowid,
});

final class $$DiagnosticoIntervencaoTableReferences extends BaseReferences<
    _$AppDatabase, $DiagnosticoIntervencaoTable, DiagnosticoIntervencaoData> {
  $$DiagnosticoIntervencaoTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $DiagnosticosTable _diagnosticoIdTable(_$AppDatabase db) =>
      db.diagnosticos.createAlias($_aliasNameGenerator(
          db.diagnosticoIntervencao.diagnosticoId, db.diagnosticos.id));

  $$DiagnosticosTableProcessedTableManager? get diagnosticoId {
    if ($_item.diagnosticoId == null) return null;
    final manager = $$DiagnosticosTableTableManager($_db, $_db.diagnosticos)
        .filter((f) => f.id($_item.diagnosticoId!));
    final item = $_typedResult.readTableOrNull(_diagnosticoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $IntervencoesTable _intervencaoIdTable(_$AppDatabase db) =>
      db.intervencoes.createAlias($_aliasNameGenerator(
          db.diagnosticoIntervencao.intervencaoId, db.intervencoes.id));

  $$IntervencoesTableProcessedTableManager? get intervencaoId {
    if ($_item.intervencaoId == null) return null;
    final manager = $$IntervencoesTableTableManager($_db, $_db.intervencoes)
        .filter((f) => f.id($_item.intervencaoId!));
    final item = $_typedResult.readTableOrNull(_intervencaoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DiagnosticoIntervencaoTableFilterComposer
    extends Composer<_$AppDatabase, $DiagnosticoIntervencaoTable> {
  $$DiagnosticoIntervencaoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$DiagnosticosTableFilterComposer get diagnosticoId {
    final $$DiagnosticosTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.diagnosticoId,
        referencedTable: $db.diagnosticos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosticosTableFilterComposer(
              $db: $db,
              $table: $db.diagnosticos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$IntervencoesTableFilterComposer get intervencaoId {
    final $$IntervencoesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.intervencaoId,
        referencedTable: $db.intervencoes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IntervencoesTableFilterComposer(
              $db: $db,
              $table: $db.intervencoes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DiagnosticoIntervencaoTableOrderingComposer
    extends Composer<_$AppDatabase, $DiagnosticoIntervencaoTable> {
  $$DiagnosticoIntervencaoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$DiagnosticosTableOrderingComposer get diagnosticoId {
    final $$DiagnosticosTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.diagnosticoId,
        referencedTable: $db.diagnosticos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosticosTableOrderingComposer(
              $db: $db,
              $table: $db.diagnosticos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$IntervencoesTableOrderingComposer get intervencaoId {
    final $$IntervencoesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.intervencaoId,
        referencedTable: $db.intervencoes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IntervencoesTableOrderingComposer(
              $db: $db,
              $table: $db.intervencoes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DiagnosticoIntervencaoTableAnnotationComposer
    extends Composer<_$AppDatabase, $DiagnosticoIntervencaoTable> {
  $$DiagnosticoIntervencaoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$DiagnosticosTableAnnotationComposer get diagnosticoId {
    final $$DiagnosticosTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.diagnosticoId,
        referencedTable: $db.diagnosticos,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DiagnosticosTableAnnotationComposer(
              $db: $db,
              $table: $db.diagnosticos,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$IntervencoesTableAnnotationComposer get intervencaoId {
    final $$IntervencoesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.intervencaoId,
        referencedTable: $db.intervencoes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IntervencoesTableAnnotationComposer(
              $db: $db,
              $table: $db.intervencoes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DiagnosticoIntervencaoTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DiagnosticoIntervencaoTable,
    DiagnosticoIntervencaoData,
    $$DiagnosticoIntervencaoTableFilterComposer,
    $$DiagnosticoIntervencaoTableOrderingComposer,
    $$DiagnosticoIntervencaoTableAnnotationComposer,
    $$DiagnosticoIntervencaoTableCreateCompanionBuilder,
    $$DiagnosticoIntervencaoTableUpdateCompanionBuilder,
    (DiagnosticoIntervencaoData, $$DiagnosticoIntervencaoTableReferences),
    DiagnosticoIntervencaoData,
    PrefetchHooks Function({bool diagnosticoId, bool intervencaoId})> {
  $$DiagnosticoIntervencaoTableTableManager(
      _$AppDatabase db, $DiagnosticoIntervencaoTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiagnosticoIntervencaoTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$DiagnosticoIntervencaoTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DiagnosticoIntervencaoTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> diagnosticoId = const Value.absent(),
            Value<int> intervencaoId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DiagnosticoIntervencaoCompanion(
            diagnosticoId: diagnosticoId,
            intervencaoId: intervencaoId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int diagnosticoId,
            required int intervencaoId,
            Value<int> rowid = const Value.absent(),
          }) =>
              DiagnosticoIntervencaoCompanion.insert(
            diagnosticoId: diagnosticoId,
            intervencaoId: intervencaoId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DiagnosticoIntervencaoTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {diagnosticoId = false, intervencaoId = false}) {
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
                      dynamic>>(state) {
                if (diagnosticoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.diagnosticoId,
                    referencedTable: $$DiagnosticoIntervencaoTableReferences
                        ._diagnosticoIdTable(db),
                    referencedColumn: $$DiagnosticoIntervencaoTableReferences
                        ._diagnosticoIdTable(db)
                        .id,
                  ) as T;
                }
                if (intervencaoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.intervencaoId,
                    referencedTable: $$DiagnosticoIntervencaoTableReferences
                        ._intervencaoIdTable(db),
                    referencedColumn: $$DiagnosticoIntervencaoTableReferences
                        ._intervencaoIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$DiagnosticoIntervencaoTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $DiagnosticoIntervencaoTable,
        DiagnosticoIntervencaoData,
        $$DiagnosticoIntervencaoTableFilterComposer,
        $$DiagnosticoIntervencaoTableOrderingComposer,
        $$DiagnosticoIntervencaoTableAnnotationComposer,
        $$DiagnosticoIntervencaoTableCreateCompanionBuilder,
        $$DiagnosticoIntervencaoTableUpdateCompanionBuilder,
        (DiagnosticoIntervencaoData, $$DiagnosticoIntervencaoTableReferences),
        DiagnosticoIntervencaoData,
        PrefetchHooks Function({bool diagnosticoId, bool intervencaoId})>;
typedef $$AcoesTableCreateCompanionBuilder = AcoesCompanion Function({
  Value<int> id,
  required String descricao,
});
typedef $$AcoesTableUpdateCompanionBuilder = AcoesCompanion Function({
  Value<int> id,
  Value<String> descricao,
});

final class $$AcoesTableReferences
    extends BaseReferences<_$AppDatabase, $AcoesTable, Acoe> {
  $$AcoesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$IntervencaoAcaoTable, List<IntervencaoAcaoData>>
      _intervencaoAcaoRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.intervencaoAcao,
              aliasName:
                  $_aliasNameGenerator(db.acoes.id, db.intervencaoAcao.acaoId));

  $$IntervencaoAcaoTableProcessedTableManager get intervencaoAcaoRefs {
    final manager =
        $$IntervencaoAcaoTableTableManager($_db, $_db.intervencaoAcao)
            .filter((f) => f.acaoId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_intervencaoAcaoRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$AcoesTableFilterComposer extends Composer<_$AppDatabase, $AcoesTable> {
  $$AcoesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnFilters(column));

  Expression<bool> intervencaoAcaoRefs(
      Expression<bool> Function($$IntervencaoAcaoTableFilterComposer f) f) {
    final $$IntervencaoAcaoTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.intervencaoAcao,
        getReferencedColumn: (t) => t.acaoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IntervencaoAcaoTableFilterComposer(
              $db: $db,
              $table: $db.intervencaoAcao,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$AcoesTableOrderingComposer
    extends Composer<_$AppDatabase, $AcoesTable> {
  $$AcoesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao => $composableBuilder(
      column: $table.descricao, builder: (column) => ColumnOrderings(column));
}

class $$AcoesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcoesTable> {
  $$AcoesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  Expression<T> intervencaoAcaoRefs<T extends Object>(
      Expression<T> Function($$IntervencaoAcaoTableAnnotationComposer a) f) {
    final $$IntervencaoAcaoTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.intervencaoAcao,
        getReferencedColumn: (t) => t.acaoId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IntervencaoAcaoTableAnnotationComposer(
              $db: $db,
              $table: $db.intervencaoAcao,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$AcoesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AcoesTable,
    Acoe,
    $$AcoesTableFilterComposer,
    $$AcoesTableOrderingComposer,
    $$AcoesTableAnnotationComposer,
    $$AcoesTableCreateCompanionBuilder,
    $$AcoesTableUpdateCompanionBuilder,
    (Acoe, $$AcoesTableReferences),
    Acoe,
    PrefetchHooks Function({bool intervencaoAcaoRefs})> {
  $$AcoesTableTableManager(_$AppDatabase db, $AcoesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcoesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcoesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcoesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> descricao = const Value.absent(),
          }) =>
              AcoesCompanion(
            id: id,
            descricao: descricao,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String descricao,
          }) =>
              AcoesCompanion.insert(
            id: id,
            descricao: descricao,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$AcoesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({intervencaoAcaoRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (intervencaoAcaoRefs) db.intervencaoAcao
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (intervencaoAcaoRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$AcoesTableReferences
                            ._intervencaoAcaoRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$AcoesTableReferences(db, table, p0)
                                .intervencaoAcaoRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.acaoId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$AcoesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AcoesTable,
    Acoe,
    $$AcoesTableFilterComposer,
    $$AcoesTableOrderingComposer,
    $$AcoesTableAnnotationComposer,
    $$AcoesTableCreateCompanionBuilder,
    $$AcoesTableUpdateCompanionBuilder,
    (Acoe, $$AcoesTableReferences),
    Acoe,
    PrefetchHooks Function({bool intervencaoAcaoRefs})>;
typedef $$IntervencaoAcaoTableCreateCompanionBuilder = IntervencaoAcaoCompanion
    Function({
  required int intervencaoId,
  required int acaoId,
  Value<int> rowid,
});
typedef $$IntervencaoAcaoTableUpdateCompanionBuilder = IntervencaoAcaoCompanion
    Function({
  Value<int> intervencaoId,
  Value<int> acaoId,
  Value<int> rowid,
});

final class $$IntervencaoAcaoTableReferences extends BaseReferences<
    _$AppDatabase, $IntervencaoAcaoTable, IntervencaoAcaoData> {
  $$IntervencaoAcaoTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $IntervencoesTable _intervencaoIdTable(_$AppDatabase db) =>
      db.intervencoes.createAlias($_aliasNameGenerator(
          db.intervencaoAcao.intervencaoId, db.intervencoes.id));

  $$IntervencoesTableProcessedTableManager? get intervencaoId {
    if ($_item.intervencaoId == null) return null;
    final manager = $$IntervencoesTableTableManager($_db, $_db.intervencoes)
        .filter((f) => f.id($_item.intervencaoId!));
    final item = $_typedResult.readTableOrNull(_intervencaoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $AcoesTable _acaoIdTable(_$AppDatabase db) => db.acoes.createAlias(
      $_aliasNameGenerator(db.intervencaoAcao.acaoId, db.acoes.id));

  $$AcoesTableProcessedTableManager? get acaoId {
    if ($_item.acaoId == null) return null;
    final manager = $$AcoesTableTableManager($_db, $_db.acoes)
        .filter((f) => f.id($_item.acaoId!));
    final item = $_typedResult.readTableOrNull(_acaoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$IntervencaoAcaoTableFilterComposer
    extends Composer<_$AppDatabase, $IntervencaoAcaoTable> {
  $$IntervencaoAcaoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$IntervencoesTableFilterComposer get intervencaoId {
    final $$IntervencoesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.intervencaoId,
        referencedTable: $db.intervencoes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IntervencoesTableFilterComposer(
              $db: $db,
              $table: $db.intervencoes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$AcoesTableFilterComposer get acaoId {
    final $$AcoesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.acaoId,
        referencedTable: $db.acoes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AcoesTableFilterComposer(
              $db: $db,
              $table: $db.acoes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$IntervencaoAcaoTableOrderingComposer
    extends Composer<_$AppDatabase, $IntervencaoAcaoTable> {
  $$IntervencaoAcaoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$IntervencoesTableOrderingComposer get intervencaoId {
    final $$IntervencoesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.intervencaoId,
        referencedTable: $db.intervencoes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IntervencoesTableOrderingComposer(
              $db: $db,
              $table: $db.intervencoes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$AcoesTableOrderingComposer get acaoId {
    final $$AcoesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.acaoId,
        referencedTable: $db.acoes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AcoesTableOrderingComposer(
              $db: $db,
              $table: $db.acoes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$IntervencaoAcaoTableAnnotationComposer
    extends Composer<_$AppDatabase, $IntervencaoAcaoTable> {
  $$IntervencaoAcaoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$IntervencoesTableAnnotationComposer get intervencaoId {
    final $$IntervencoesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.intervencaoId,
        referencedTable: $db.intervencoes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IntervencoesTableAnnotationComposer(
              $db: $db,
              $table: $db.intervencoes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$AcoesTableAnnotationComposer get acaoId {
    final $$AcoesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.acaoId,
        referencedTable: $db.acoes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AcoesTableAnnotationComposer(
              $db: $db,
              $table: $db.acoes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$IntervencaoAcaoTableTableManager extends RootTableManager<
    _$AppDatabase,
    $IntervencaoAcaoTable,
    IntervencaoAcaoData,
    $$IntervencaoAcaoTableFilterComposer,
    $$IntervencaoAcaoTableOrderingComposer,
    $$IntervencaoAcaoTableAnnotationComposer,
    $$IntervencaoAcaoTableCreateCompanionBuilder,
    $$IntervencaoAcaoTableUpdateCompanionBuilder,
    (IntervencaoAcaoData, $$IntervencaoAcaoTableReferences),
    IntervencaoAcaoData,
    PrefetchHooks Function({bool intervencaoId, bool acaoId})> {
  $$IntervencaoAcaoTableTableManager(
      _$AppDatabase db, $IntervencaoAcaoTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IntervencaoAcaoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IntervencaoAcaoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IntervencaoAcaoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> intervencaoId = const Value.absent(),
            Value<int> acaoId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              IntervencaoAcaoCompanion(
            intervencaoId: intervencaoId,
            acaoId: acaoId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int intervencaoId,
            required int acaoId,
            Value<int> rowid = const Value.absent(),
          }) =>
              IntervencaoAcaoCompanion.insert(
            intervencaoId: intervencaoId,
            acaoId: acaoId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$IntervencaoAcaoTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({intervencaoId = false, acaoId = false}) {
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
                      dynamic>>(state) {
                if (intervencaoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.intervencaoId,
                    referencedTable: $$IntervencaoAcaoTableReferences
                        ._intervencaoIdTable(db),
                    referencedColumn: $$IntervencaoAcaoTableReferences
                        ._intervencaoIdTable(db)
                        .id,
                  ) as T;
                }
                if (acaoId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.acaoId,
                    referencedTable:
                        $$IntervencaoAcaoTableReferences._acaoIdTable(db),
                    referencedColumn:
                        $$IntervencaoAcaoTableReferences._acaoIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$IntervencaoAcaoTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $IntervencaoAcaoTable,
    IntervencaoAcaoData,
    $$IntervencaoAcaoTableFilterComposer,
    $$IntervencaoAcaoTableOrderingComposer,
    $$IntervencaoAcaoTableAnnotationComposer,
    $$IntervencaoAcaoTableCreateCompanionBuilder,
    $$IntervencaoAcaoTableUpdateCompanionBuilder,
    (IntervencaoAcaoData, $$IntervencaoAcaoTableReferences),
    IntervencaoAcaoData,
    PrefetchHooks Function({bool intervencaoId, bool acaoId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$NecessidadesTableTableManager get necessidades =>
      $$NecessidadesTableTableManager(_db, _db.necessidades);
  $$SinaisTableTableManager get sinais =>
      $$SinaisTableTableManager(_db, _db.sinais);
  $$DiagnosticosTableTableManager get diagnosticos =>
      $$DiagnosticosTableTableManager(_db, _db.diagnosticos);
  $$DiagnosticoSinalTableTableManager get diagnosticoSinal =>
      $$DiagnosticoSinalTableTableManager(_db, _db.diagnosticoSinal);
  $$ResultadosTableTableManager get resultados =>
      $$ResultadosTableTableManager(_db, _db.resultados);
  $$DiagnosticoResultadoTableTableManager get diagnosticoResultado =>
      $$DiagnosticoResultadoTableTableManager(_db, _db.diagnosticoResultado);
  $$IndicadoresTableTableManager get indicadores =>
      $$IndicadoresTableTableManager(_db, _db.indicadores);
  $$ResultadoIndicadorTableTableManager get resultadoIndicador =>
      $$ResultadoIndicadorTableTableManager(_db, _db.resultadoIndicador);
  $$IntervencoesTableTableManager get intervencoes =>
      $$IntervencoesTableTableManager(_db, _db.intervencoes);
  $$DiagnosticoIntervencaoTableTableManager get diagnosticoIntervencao =>
      $$DiagnosticoIntervencaoTableTableManager(
          _db, _db.diagnosticoIntervencao);
  $$AcoesTableTableManager get acoes =>
      $$AcoesTableTableManager(_db, _db.acoes);
  $$IntervencaoAcaoTableTableManager get intervencaoAcao =>
      $$IntervencaoAcaoTableTableManager(_db, _db.intervencaoAcao);
}
