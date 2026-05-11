import 'package:flutter/material.dart';
import '../models/avc_dossier.dart';
import '../services/database_service.dart';

class AvcProvider extends ChangeNotifier {
  List<AvcDossier> dossiers = [];

  Future<void> fetchByPatient(int patientId) async {
    final db = await DatabaseService.database;

    final maps = await db.query(
      'avc',
      where: 'patientId = ?',
      whereArgs: [patientId],
    );

    dossiers = maps.map((e) => AvcDossier.fromMap(e)).toList();

    notifyListeners();
  }

  Future<int> addDossierReturnId(AvcDossier dossier) async {
    final db = await DatabaseService.database;

    final id = await db.insert('avc', dossier.toMap());

    notifyListeners();

    return id;
  }

  Future<List<AvcDossier>> fetchLatest() async {
    final db = await DatabaseService.database;

    final maps = await db.query(
      'avc',
      orderBy: 'id DESC',
      limit: 3,
    );

    return maps.map((e) => AvcDossier.fromMap(e)).toList();
  }

  Future<void> deleteDraftsByPatient(int patientId) async {
    final db = await DatabaseService.database;

    await db.delete(
      'avc',
      where: 'patientId = ? AND status = ?',
      whereArgs: [patientId, "Brouillon"],
    );
  }

  Future<void> updateDossier(AvcDossier dossier) async {
    final db = await DatabaseService.database;

    await db.update(
      'avc',
      dossier.toMap(),
      where: 'id = ?',
      whereArgs: [dossier.id],
    );

    notifyListeners();
  }

  Future<void> deleteDossier(int id) async {
    final db = await DatabaseService.database;

    await db.delete(
      'avc',
      where: 'id = ?',
      whereArgs: [id],
    );

    notifyListeners();
  }
}
