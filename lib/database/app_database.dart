import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'dart:io';

part 'app_database.g.dart';

// -----------------  Tabelas  -----------------

class Necessidades extends Table {
  IntColumn get id    => integer().autoIncrement()();
  TextColumn get nome => text()();
}

class Sinais extends Table {
  IntColumn get id   => integer().autoIncrement()();
  TextColumn get descricao => text()();
}

class Diagnosticos extends Table {
  IntColumn get id             => integer().autoIncrement()();
  TextColumn get descricao     => text()();
  IntColumn get necessidadeId  => integer().references(Necessidades, #id)();
  RealColumn get frequencia    => real().nullable()(); // % do CSV
}

class DiagnosticoSinal extends Table {
  IntColumn get diagnosticoId => integer().references(Diagnosticos, #id)();
  IntColumn get sinalId       => integer().references(Sinais, #id)();
  @override
  Set<Column> get primaryKey => {diagnosticoId, sinalId};
}

class Resultados extends Table {
  IntColumn get id         => integer().autoIncrement()();
  TextColumn get descricao => text()();
}

class DiagnosticoResultado extends Table {
  IntColumn get diagnosticoId => integer().references(Diagnosticos, #id)();
  IntColumn get resultadoId   => integer().references(Resultados, #id)();
  @override
  Set<Column> get primaryKey => {diagnosticoId, resultadoId};
}

class Indicadores extends Table {
  IntColumn get id         => integer().autoIncrement()();
  TextColumn get descricao => text()();
}

class ResultadoIndicador extends Table {
  IntColumn get resultadoId  => integer().references(Resultados, #id)();
  IntColumn get indicadorId  => integer().references(Indicadores, #id)();
  @override
  Set<Column> get primaryKey => {resultadoId, indicadorId};
}

class Intervencoes extends Table {
  IntColumn get id         => integer().autoIncrement()();
  TextColumn get descricao => text()();
}

class DiagnosticoIntervencao extends Table {
  IntColumn get diagnosticoId => integer().references(Diagnosticos, #id)();
  IntColumn get intervencaoId => integer().references(Intervencoes, #id)();
  @override
  Set<Column> get primaryKey => {diagnosticoId, intervencaoId};
}

class Acoes extends Table {
  IntColumn get id         => integer().autoIncrement()();
  TextColumn get descricao => text()();
}

class IntervencaoAcao extends Table {
  IntColumn get intervencaoId => integer().references(Intervencoes, #id)();
  IntColumn get acaoId        => integer().references(Acoes, #id)();
  @override
  Set<Column> get primaryKey => {intervencaoId, acaoId};
}

// --------------  Instância do banco --------------

@DriftDatabase(
  tables: [
    Necessidades,
    Sinais,
    Diagnosticos,
    DiagnosticoSinal,
    Resultados,
    DiagnosticoResultado,
    Indicadores,
    ResultadoIndicador,
    Intervencoes,
    DiagnosticoIntervencao,
    Acoes,
    IntervencaoAcao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_open());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _open() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'app_db.sqlite'));
    return NativeDatabase(file);
  });
}
