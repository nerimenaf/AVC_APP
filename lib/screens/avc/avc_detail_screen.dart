import 'package:avc_app/models/patient.dart';
import 'package:avc_app/screens/avc/avc_form_screen.dart';
import 'package:flutter/material.dart';
import '../../models/avc_dossier.dart';
import '../../services/pdf_service.dart';

class AvcDetailScreen extends StatelessWidget {
  final AvcDossier dossier;
  final Patient patient;

  const AvcDetailScreen({
    super.key,
    required this.dossier,
    required this.patient,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dossier AVC"),
        actions: [
          // ✅ SHARE PDF
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: () async {
              await PdfService.shareAvcReport(patient, dossier);
            },
          ),

          // ✅ EDIT DOSSIER
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AvcFormScreen(
                    patientId: patient.id!,
                    existingDossier: dossier,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sectionTitle("Données épidémiologiques"),
            Text("Origine: ${dossier.origine}"),
            Text("Statut social: ${dossier.statutSocial}"),
            Text("Score mRS: ${dossier.scoreMRS}"),
            const SizedBox(height: 20),
            sectionTitle("Antécédents"),
            Text("Hypertension: ${dossier.hypertension ? "Oui" : "Non"}"),
            Text("Diabète: ${dossier.diabete ? "Oui" : "Non"}"),
            Text("AVC antérieur: ${dossier.avcAnterieur ? "Oui" : "Non"}"),
            Text("Traitements: ${dossier.traitements}"),
            const SizedBox(height: 20),
            sectionTitle("Phase pré-hospitalière"),
            Text("Date AVC: ${dossier.dateAvc}"),
            Text("Heure AVC: ${dossier.heureAvc}"),
            Text("Transport: ${dossier.transport}"),
            Text("Délai: ${dossier.delai} min"),
            const SizedBox(height: 20),
            sectionTitle("Paramètres cliniques"),
            Text("Glycémie: ${dossier.glycemie}"),
            Text("Pression: ${dossier.pressionArterielle}"),
            Text("NIHSS: ${dossier.nihss}"),
            Text("Glasgow: ${dossier.glasgow}"),
            const SizedBox(height: 20),
            sectionTitle("Imagerie"),
            Text("Type: ${dossier.typeImagerie}"),
            Text("Occlusion: ${dossier.occlusion ? "Oui" : "Non"}"),
            Text("ASPECTS: ${dossier.aspects}"),
            const SizedBox(height: 20),
            sectionTitle("Traitement"),
            Text("Thrombolyse: ${dossier.thrombolyse ? "Oui" : "Non"}"),
            Text("Médicament: ${dossier.medicament}"),
            Text("Thrombectomie: ${dossier.thrombectomie ? "Oui" : "Non"}"),
            Text("Heure intervention: ${dossier.heureIntervention}"),
            const SizedBox(height: 20),
            sectionTitle("Évolution"),
            Text("NIHSS fin: ${dossier.nihssFin}"),
            Text("NIHSS 24h: ${dossier.nihss24h}"),
            Text("NIHSS sortie: ${dossier.nihssSortie}"),
            Text("Durée hospitalisation: ${dossier.dureeHospitalisation}"),
            Text("Décès: ${dossier.deces ? "Oui" : "Non"}"),
          ],
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
