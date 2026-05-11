class Patient {
  int? id;
  String nom;
  String prenom;
  String telephone;
  String sexe;
  String dateNaissance;

  Patient({
    this.id,
    required this.nom,
    required this.prenom,
    required this.telephone,
    required this.sexe,
    required this.dateNaissance,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nom': nom,
      'prenom': prenom,
      'telephone': telephone,
      'sexe': sexe,
      'dateNaissance': dateNaissance,
    };
  }

  factory Patient.fromMap(Map<String, dynamic> map) {
    return Patient(
      id: map['id'],
      nom: map['nom'],
      prenom: map['prenom'],
      telephone: map['telephone'],
      sexe: map['sexe'],
      dateNaissance: map['dateNaissance'],
    );
  }
}
