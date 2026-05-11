class AvcDossier {
  int? id;
  int patientId;
  String status;

  // Step 1
  String origine;
  String statutSocial;
  int scoreMRS;

  // Step 2
  bool hypertension;
  bool diabete;
  bool avcAnterieur;
  String traitements;

  // Step 3
  String dateAvc;
  String heureAvc;
  String transport;
  int delai;

  // Step 4
  double glycemie;
  String pressionArterielle;
  int nihss;
  int glasgow;

  // Step 5
  String typeImagerie;
  bool occlusion;
  int aspects;

  // Step 6
  bool thrombolyse;
  String medicament;
  bool thrombectomie;
  String heureIntervention;

  // Step 7
  int nihssFin;
  int nihss24h;
  int nihssSortie;
  int dureeHospitalisation;
  bool deces;

  AvcDossier({
    this.id,
    required this.patientId,
    required this.status,
    required this.origine,
    required this.statutSocial,
    required this.scoreMRS,
    required this.hypertension,
    required this.diabete,
    required this.avcAnterieur,
    required this.traitements,
    required this.dateAvc,
    required this.heureAvc,
    required this.transport,
    required this.delai,
    required this.glycemie,
    required this.pressionArterielle,
    required this.nihss,
    required this.glasgow,
    required this.typeImagerie,
    required this.occlusion,
    required this.aspects,
    required this.thrombolyse,
    required this.medicament,
    required this.thrombectomie,
    required this.heureIntervention,
    required this.nihssFin,
    required this.nihss24h,
    required this.nihssSortie,
    required this.dureeHospitalisation,
    required this.deces,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'patientId': patientId,
      'status': status,
      'origine': origine,
      'statutSocial': statutSocial,
      'scoreMRS': scoreMRS,
      'hypertension': hypertension ? 1 : 0,
      'diabete': diabete ? 1 : 0,
      'avcAnterieur': avcAnterieur ? 1 : 0,
      'traitements': traitements,
      'dateAvc': dateAvc,
      'heureAvc': heureAvc,
      'transport': transport,
      'delai': delai,
      'glycemie': glycemie,
      'pressionArterielle': pressionArterielle,
      'nihss': nihss,
      'glasgow': glasgow,
      'typeImagerie': typeImagerie,
      'occlusion': occlusion ? 1 : 0,
      'aspects': aspects,
      'thrombolyse': thrombolyse ? 1 : 0,
      'medicament': medicament,
      'thrombectomie': thrombectomie ? 1 : 0,
      'heureIntervention': heureIntervention,
      'nihssFin': nihssFin,
      'nihss24h': nihss24h,
      'nihssSortie': nihssSortie,
      'dureeHospitalisation': dureeHospitalisation,
      'deces': deces ? 1 : 0,
    };
  }

  factory AvcDossier.fromMap(Map<String, dynamic> map) {
    return AvcDossier(
      id: map['id'],
      patientId: map['patientId'],
      status: map['status'],
      origine: map['origine'],
      statutSocial: map['statutSocial'],
      scoreMRS: map['scoreMRS'],
      hypertension: map['hypertension'] == 1,
      diabete: map['diabete'] == 1,
      avcAnterieur: map['avcAnterieur'] == 1,
      traitements: map['traitements'],
      dateAvc: map['dateAvc'],
      heureAvc: map['heureAvc'],
      transport: map['transport'],
      delai: map['delai'],
      glycemie: map['glycemie'],
      pressionArterielle: map['pressionArterielle'],
      nihss: map['nihss'],
      glasgow: map['glasgow'],
      typeImagerie: map['typeImagerie'],
      occlusion: map['occlusion'] == 1,
      aspects: map['aspects'],
      thrombolyse: map['thrombolyse'] == 1,
      medicament: map['medicament'],
      thrombectomie: map['thrombectomie'] == 1,
      heureIntervention: map['heureIntervention'],
      nihssFin: map['nihssFin'],
      nihss24h: map['nihss24h'],
      nihssSortie: map['nihssSortie'],
      dureeHospitalisation: map['dureeHospitalisation'],
      deces: map['deces'] == 1,
    );
  }
}
