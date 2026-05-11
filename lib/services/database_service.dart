import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'avc_database.db');

    return await openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE patients(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nom TEXT,
            prenom TEXT,
            telephone TEXT,
            sexe TEXT,
            dateNaissance TEXT,
            profession TEXT,
            statutMatrimonial TEXT
          )
        ''');
        await db.execute('''
    CREATE TABLE users(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT,
      email TEXT UNIQUE,
      password TEXT
    )
  ''');
        await db.execute('''
CREATE TABLE avc(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  patientId INTEGER,

  origine TEXT,
  statutSocial TEXT,
  scoreMRS INTEGER,

  hypertension INTEGER,
  diabete INTEGER,
  avcAnterieur INTEGER,
  traitements TEXT,

  dateAvc TEXT,
  heureAvc TEXT,
  transport TEXT,
  delai INTEGER,

  glycemie REAL,
  pressionArterielle TEXT,
  nihss INTEGER,
  glasgow INTEGER,

  typeImagerie TEXT,
  occlusion INTEGER,
  aspects INTEGER,

  thrombolyse INTEGER,
  medicament TEXT,
  thrombectomie INTEGER,
  heureIntervention TEXT,

  nihssFin INTEGER,
  nihss24h INTEGER,
  nihssSortie INTEGER,
  dureeHospitalisation INTEGER,
  deces INTEGER,

  status TEXT,

  FOREIGN KEY(patientId) REFERENCES patients(id)
)
''');
      },
    );
  }

  // ✅ INSERT
  static Future<int> insertPatient(Map<String, dynamic> patient) async {
    final db = await database;
    return await db.insert('patients', patient);
  }

  // ✅ READ
  static Future<List<Map<String, dynamic>>> getPatients() async {
    final db = await database;
    return await db.query('patients', orderBy: 'id DESC');
  }

  // ✅ DELETE
  static Future<int> deletePatient(int id) async {
    final db = await database;
    return await db.delete(
      'patients',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<int> updatePatient(Map<String, dynamic> patient) async {
    final db = await database;
    return await db.update(
      'patients',
      patient,
      where: 'id = ?',
      whereArgs: [patient['id']],
    );
  }

  // ✅ INSERT DOSSIER AVC
  static Future<int> insertAvcDossier(Map<String, dynamic> dossier) async {
    final db = await database;
    return await db.insert('avc', dossier);
  }

// ✅ GET DOSSIERS PAR PATIENT
  static Future<List<Map<String, dynamic>>> getDossiersByPatient(
      int patientId) async {
    final db = await database;
    return await db.query(
      'avc',
      where: 'patientId = ?',
      whereArgs: [patientId],
      orderBy: 'id DESC',
    );
  }
}
