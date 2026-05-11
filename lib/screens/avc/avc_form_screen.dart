import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/avc_dossier.dart';
import '../../providers/avc_provider.dart';

class AvcFormScreen extends StatefulWidget {
  final int patientId;
  final AvcDossier? existingDossier;

  const AvcFormScreen({
    super.key,
    required this.patientId,
    this.existingDossier,
  });

  @override
  State<AvcFormScreen> createState() => _AvcFormScreenState();
}

class _AvcFormScreenState extends State<AvcFormScreen> {
  int currentStep = 0;
  int? dossierId;
  @override
  void initState() {
    super.initState();

    if (widget.existingDossier != null) {
      final d = widget.existingDossier!;

      dossierId = d.id;

      origine = d.origine;
      statutSocial = d.statutSocial;
      scoreMRS = d.scoreMRS;

      hypertension = d.hypertension;
      diabete = d.diabete;
      avcAnterieur = d.avcAnterieur;
      traitements = d.traitements;

      dateAvc = d.dateAvc;
      heureAvc = d.heureAvc;
      transport = d.transport;
      delai = d.delai;

      glycemie = d.glycemie;
      pression = d.pressionArterielle;
      nihss = d.nihss;
      glasgow = d.glasgow;

      typeImagerie = d.typeImagerie;
      occlusion = d.occlusion;
      aspects = d.aspects;

      thrombolyse = d.thrombolyse;
      medicament = d.medicament;
      thrombectomie = d.thrombectomie;
      heureIntervention = d.heureIntervention;

      nihssFin = d.nihssFin;
      nihss24h = d.nihss24h;
      nihssSortie = d.nihssSortie;
      dureeHospitalisation = d.dureeHospitalisation;
      deces = d.deces;
    }
  }

  // STEP 1
  String origine = "Urbaine";
  String statutSocial = "Actif";
  int scoreMRS = 0;

  // STEP 2
  bool hypertension = false;
  bool diabete = false;
  bool avcAnterieur = false;
  String traitements = "";

  // STEP 3
  String dateAvc = "";
  String heureAvc = "";
  String transport = "Ambulance";
  int delai = 0;

  // STEP 4
  double glycemie = 0;
  String pression = "";
  int nihss = 0;
  int glasgow = 15;

  // STEP 5
  String typeImagerie = "TDM";
  bool occlusion = false;
  int aspects = 0;

  // STEP 6
  bool thrombolyse = false;
  String medicament = "";
  bool thrombectomie = false;
  String heureIntervention = "";

  // STEP 7
  int nihssFin = 0;
  int nihss24h = 0;
  int nihssSortie = 0;
  int dureeHospitalisation = 0;
  bool deces = false;

  // ✅ VALIDATION PER STEP
  bool validateCurrentStep() {
    switch (currentStep) {
      case 2:
        if (dateAvc.isEmpty || heureAvc.isEmpty) {
          showError("Date et heure AVC obligatoires");
          return false;
        }
        if (delai <= 0) {
          showError("Délai invalide");
          return false;
        }
        return true;

      case 3:
        if (glycemie <= 0) {
          showError("Glycémie invalide");
          return false;
        }
        if (nihss < 0 || nihss > 42) {
          showError("NIHSS doit être entre 0 et 42");
          return false;
        }
        if (glasgow < 3 || glasgow > 15) {
          showError("Glasgow doit être entre 3 et 15");
          return false;
        }
        return true;

      default:
        return true;
    }
  }

  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.red,
        content: Text(message),
      ),
    );
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        dateAvc = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  Future<void> pickTime() async {
    final picked =
        await showTimePicker(context: context, initialTime: TimeOfDay.now());

    if (picked != null) {
      setState(() {
        heureAvc = picked.format(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dossier AVC")),
      body: Stepper(
        currentStep: currentStep,
        onStepContinue: () async {
          if (!validateCurrentStep()) return;

          if (currentStep < 6) {
            await saveDraft(); // ✅ auto-save draft

            setState(() => currentStep++);
          } else {
            saveDossier();
          }
        },
        onStepCancel: () {
          if (currentStep > 0) {
            setState(() => currentStep--);
          }
        },
        controlsBuilder: (context, details) {
          return Row(
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(120, 45),
                ),
                onPressed: details.onStepContinue,
                child: Text(currentStep == 6 ? "Terminer" : "Suivant"),
              ),
              const SizedBox(width: 10),
              if (currentStep > 0)
                TextButton(
                  onPressed: details.onStepCancel,
                  child: const Text("Précédent"),
                )
            ],
          );
        },
        steps: [
          // ✅ STEP 1
          Step(
            title: const Text("1/7 Données épidémiologiques"),
            content: Column(
              children: [
                DropdownButtonFormField(
                  value: origine,
                  items: const [
                    DropdownMenuItem(value: "Urbaine", child: Text("Urbaine")),
                    DropdownMenuItem(value: "Rurale", child: Text("Rurale")),
                  ],
                  onChanged: (v) => origine = v!,
                ),
                DropdownButtonFormField(
                  value: statutSocial,
                  items: const [
                    DropdownMenuItem(value: "Actif", child: Text("Actif")),
                    DropdownMenuItem(
                        value: "Retraité", child: Text("Retraité")),
                  ],
                  onChanged: (v) => statutSocial = v!,
                ),
                DropdownButtonFormField(
                  value: scoreMRS,
                  items: List.generate(
                    6,
                    (i) => DropdownMenuItem(value: i, child: Text("mRS $i")),
                  ),
                  onChanged: (v) => scoreMRS = v!,
                ),
              ],
            ),
          ),

          // ✅ STEP 2
          Step(
            title: const Text("2/7 Antécédents"),
            content: Column(
              children: [
                SwitchListTile(
                  title: const Text("Hypertension"),
                  value: hypertension,
                  onChanged: (v) => setState(() => hypertension = v),
                ),
                SwitchListTile(
                  title: const Text("Diabète"),
                  value: diabete,
                  onChanged: (v) => setState(() => diabete = v),
                ),
                SwitchListTile(
                  title: const Text("AVC antérieur"),
                  value: avcAnterieur,
                  onChanged: (v) => setState(() => avcAnterieur = v),
                ),
                TextField(
                  decoration: const InputDecoration(labelText: "Traitements"),
                  onChanged: (v) => traitements = v,
                ),
              ],
            ),
          ),

          // ✅ STEP 3
          Step(
            title: const Text("3/7 Phase pré-hospitalière"),
            content: Column(
              children: [
                ListTile(
                  title: Text(
                      dateAvc.isEmpty ? "Choisir date AVC" : "Date: $dateAvc"),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: pickDate,
                ),
                ListTile(
                  title: Text(heureAvc.isEmpty
                      ? "Choisir heure AVC"
                      : "Heure: $heureAvc"),
                  trailing: const Icon(Icons.access_time),
                  onTap: pickTime,
                ),
                DropdownButtonFormField(
                  value: transport,
                  items: const [
                    DropdownMenuItem(
                        value: "Ambulance", child: Text("Ambulance")),
                    DropdownMenuItem(value: "Privé", child: Text("Privé")),
                  ],
                  onChanged: (v) => transport = v!,
                ),
                TextField(
                  decoration: const InputDecoration(labelText: "Délai (min)"),
                  keyboardType: TextInputType.number,
                  onChanged: (v) => delai = int.tryParse(v) ?? 0,
                ),
              ],
            ),
          ),

          // ✅ STEP 4
          Step(
            title: const Text("4/7 Paramètres cliniques"),
            content: Column(
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: "Glycémie"),
                  keyboardType: TextInputType.number,
                  onChanged: (v) => glycemie = double.tryParse(v) ?? 0,
                ),
                TextField(
                  decoration:
                      const InputDecoration(labelText: "Pression artérielle"),
                  onChanged: (v) => pression = v,
                ),
                TextField(
                  decoration: const InputDecoration(labelText: "NIHSS (0-42)"),
                  keyboardType: TextInputType.number,
                  onChanged: (v) => nihss = int.tryParse(v) ?? 0,
                ),
                TextField(
                  decoration:
                      const InputDecoration(labelText: "Glasgow (3-15)"),
                  keyboardType: TextInputType.number,
                  onChanged: (v) => glasgow = int.tryParse(v) ?? 15,
                ),
              ],
            ),
          ),

          // ✅ STEP 5
          Step(
            title: const Text("5/7 Imagerie"),
            content: Column(
              children: [
                DropdownButtonFormField(
                  value: typeImagerie,
                  items: const [
                    DropdownMenuItem(value: "TDM", child: Text("TDM")),
                    DropdownMenuItem(value: "IRM", child: Text("IRM")),
                  ],
                  onChanged: (v) => typeImagerie = v!,
                ),
                SwitchListTile(
                  title: const Text("Occlusion détectée"),
                  value: occlusion,
                  onChanged: (v) => setState(() => occlusion = v),
                ),
                TextField(
                  decoration: const InputDecoration(labelText: "Score ASPECTS"),
                  keyboardType: TextInputType.number,
                  onChanged: (v) => aspects = int.tryParse(v) ?? 0,
                ),
              ],
            ),
          ),

          // ✅ STEP 6
          Step(
            title: const Text("6/7 Traitement"),
            content: Column(
              children: [
                SwitchListTile(
                  title: const Text("Thrombolyse"),
                  value: thrombolyse,
                  onChanged: (v) => setState(() => thrombolyse = v),
                ),
                TextField(
                  decoration: const InputDecoration(labelText: "Médicament"),
                  onChanged: (v) => medicament = v,
                ),
                SwitchListTile(
                  title: const Text("Thrombectomie"),
                  value: thrombectomie,
                  onChanged: (v) => setState(() => thrombectomie = v),
                ),
                TextField(
                  decoration:
                      const InputDecoration(labelText: "Heure intervention"),
                  onChanged: (v) => heureIntervention = v,
                ),
              ],
            ),
          ),

          // ✅ STEP 7
          Step(
            title: const Text("7/7 Évolution"),
            content: Column(
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: "NIHSS fin"),
                  keyboardType: TextInputType.number,
                  onChanged: (v) => nihssFin = int.tryParse(v) ?? 0,
                ),
                TextField(
                  decoration: const InputDecoration(labelText: "NIHSS 24h"),
                  keyboardType: TextInputType.number,
                  onChanged: (v) => nihss24h = int.tryParse(v) ?? 0,
                ),
                TextField(
                  decoration: const InputDecoration(labelText: "NIHSS sortie"),
                  keyboardType: TextInputType.number,
                  onChanged: (v) => nihssSortie = int.tryParse(v) ?? 0,
                ),
                TextField(
                  decoration: const InputDecoration(
                      labelText: "Durée hospitalisation (jours)"),
                  keyboardType: TextInputType.number,
                  onChanged: (v) => dureeHospitalisation = int.tryParse(v) ?? 0,
                ),
                SwitchListTile(
                  title: const Text("Décès"),
                  value: deces,
                  onChanged: (v) => setState(() => deces = v),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> saveDraft() async {
    final provider = Provider.of<AvcProvider>(context, listen: false);

    final dossier = AvcDossier(
      id: dossierId,
      patientId: widget.patientId,
      status: "Brouillon",
      origine: origine,
      statutSocial: statutSocial,
      scoreMRS: scoreMRS,
      hypertension: hypertension,
      diabete: diabete,
      avcAnterieur: avcAnterieur,
      traitements: traitements,
      dateAvc: dateAvc,
      heureAvc: heureAvc,
      transport: transport,
      delai: delai,
      glycemie: glycemie,
      pressionArterielle: pression,
      nihss: nihss,
      glasgow: glasgow,
      typeImagerie: typeImagerie,
      occlusion: occlusion,
      aspects: aspects,
      thrombolyse: thrombolyse,
      medicament: medicament,
      thrombectomie: thrombectomie,
      heureIntervention: heureIntervention,
      nihssFin: nihssFin,
      nihss24h: nihss24h,
      nihssSortie: nihssSortie,
      dureeHospitalisation: dureeHospitalisation,
      deces: deces,
    );

    if (dossierId == null) {
      // ✅ FIRST TIME → INSERT
      final id = await provider.addDossierReturnId(dossier);
      dossierId = id;
    } else {
      // ✅ AFTER THAT → UPDATE SAME ROW
      await provider.updateDossier(dossier);
    }
  }

  Future<void> saveDossier() async {
    if (dateAvc.isEmpty || heureAvc.isEmpty) {
      showError("Date et heure AVC obligatoires");
      return;
    }

    final provider = Provider.of<AvcProvider>(context, listen: false);

    final dossier = AvcDossier(
      id: dossierId,
      patientId: widget.patientId,
      status: "Synchronisé",
      origine: origine,
      statutSocial: statutSocial,
      scoreMRS: scoreMRS,
      hypertension: hypertension,
      diabete: diabete,
      avcAnterieur: avcAnterieur,
      traitements: traitements,
      dateAvc: dateAvc,
      heureAvc: heureAvc,
      transport: transport,
      delai: delai,
      glycemie: glycemie,
      pressionArterielle: pression,
      nihss: nihss,
      glasgow: glasgow,
      typeImagerie: typeImagerie,
      occlusion: occlusion,
      aspects: aspects,
      thrombolyse: thrombolyse,
      medicament: medicament,
      thrombectomie: thrombectomie,
      heureIntervention: heureIntervention,
      nihssFin: nihssFin,
      nihss24h: nihss24h,
      nihssSortie: nihssSortie,
      dureeHospitalisation: dureeHospitalisation,
      deces: deces,
    );

    if (dossierId == null) {
      final id = await provider.addDossierReturnId(dossier);
      dossierId = id;
    } else {
      await provider.updateDossier(dossier);
    }

    Navigator.pop(context);
  }
}
