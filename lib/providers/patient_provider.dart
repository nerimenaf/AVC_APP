import 'package:flutter/material.dart';
import '../models/patient.dart';
import '../services/database_service.dart';

class PatientProvider extends ChangeNotifier {
  List<Patient> patients = [];

  Future<void> fetchPatients() async {
    final db = await DatabaseService.database;
    final maps = await db.query('patients');

    patients = maps.map((e) => Patient.fromMap(e)).toList();

    filteredPatients = List.from(patients);

    notifyListeners();
  }

  Future<void> addPatient(Patient patient) async {
    final db = await DatabaseService.database;
    await db.insert('patients', patient.toMap());
    await fetchPatients();
  }

  Future<void> deletePatient(int id) async {
    final db = await DatabaseService.database;
    await db.delete('patients', where: 'id = ?', whereArgs: [id]);
    await fetchPatients();
  }

  Future<void> updatePatient(Patient patient) async {
    final db = await DatabaseService.database;
    await db.update(
      'patients',
      patient.toMap(),
      where: 'id = ?',
      whereArgs: [patient.id],
    );
    await fetchPatients();
  }

  List<Patient> filteredPatients = [];

  void searchPatients(String query) {
    if (query.isEmpty) {
      filteredPatients = List.from(patients);
    } else {
      filteredPatients = patients.where((p) {
        return p.nom.toLowerCase().contains(query.toLowerCase()) ||
            p.prenom.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }

    notifyListeners();
  }
}
