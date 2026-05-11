import 'dart:io';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../models/avc_dossier.dart';
import '../models/patient.dart';

class PdfService {
  static Future<File> generateAvcReportFile(
      Patient patient, AvcDossier dossier) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        margin: const pw.EdgeInsets.all(32),
        build: (context) => [
          // ✅ HEADER
          pw.Center(
            child: pw.Text(
              "RAPPORT MÉDICAL - AVC ISCHÉMIQUE",
              style: pw.TextStyle(
                fontSize: 22,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),

          pw.SizedBox(height: 20),

          pw.Divider(),

          // ✅ PATIENT INFO
          sectionTitle("INFORMATIONS PATIENT"),

          infoRow("Nom complet", "${patient.nom} ${patient.prenom}"),
          infoRow("Sexe", patient.sexe),
          infoRow("Téléphone", patient.telephone),
          infoRow("Date de naissance", patient.dateNaissance),

          pw.SizedBox(height: 20),

          // ✅ EPIDEMIOLOGIE
          sectionTitle("DONNÉES ÉPIDÉMIOLOGIQUES"),

          infoRow("Origine", dossier.origine),
          infoRow("Statut social", dossier.statutSocial),
          infoRow("Score mRS", dossier.scoreMRS.toString()),

          pw.SizedBox(height: 15),

          // ✅ ANTECEDENTS
          sectionTitle("ANTÉCÉDENTS MÉDICAUX"),

          infoRow("Hypertension", dossier.hypertension ? "Oui" : "Non"),
          infoRow("Diabète", dossier.diabete ? "Oui" : "Non"),
          infoRow("AVC antérieur", dossier.avcAnterieur ? "Oui" : "Non"),
          infoRow("Traitements", dossier.traitements),

          pw.SizedBox(height: 15),

          // ✅ PRE HOSPITAL
          sectionTitle("PHASE PRÉ-HOSPITALIÈRE"),

          infoRow("Date AVC", dossier.dateAvc),
          infoRow("Heure AVC", dossier.heureAvc),
          infoRow("Transport", dossier.transport),
          infoRow("Délai (minutes)", dossier.delai.toString()),

          pw.SizedBox(height: 15),

          // ✅ PARAMETRES
          sectionTitle("PARAMÈTRES CLINIQUES INITIAUX"),

          infoRow("Glycémie", "${dossier.glycemie}"),
          infoRow("Pression artérielle", dossier.pressionArterielle),
          infoRow("Score NIHSS", dossier.nihss.toString()),
          infoRow("Score Glasgow", dossier.glasgow.toString()),

          pw.SizedBox(height: 15),

          // ✅ IMAGERIE
          sectionTitle("IMAGERIE DIAGNOSTIQUE"),

          infoRow("Type imagerie", dossier.typeImagerie),
          infoRow("Occlusion détectée", dossier.occlusion ? "Oui" : "Non"),
          infoRow("Score ASPECTS", dossier.aspects.toString()),

          pw.SizedBox(height: 15),

          // ✅ TRAITEMENT
          sectionTitle("TRAITEMENT"),

          infoRow("Thrombolyse", dossier.thrombolyse ? "Oui" : "Non"),
          infoRow("Médicament", dossier.medicament),
          infoRow("Thrombectomie", dossier.thrombectomie ? "Oui" : "Non"),
          infoRow("Heure intervention", dossier.heureIntervention),

          pw.SizedBox(height: 15),

          // ✅ EVOLUTION
          sectionTitle("ÉVOLUTION"),

          infoRow("NIHSS fin intervention", dossier.nihssFin.toString()),
          infoRow("NIHSS à 24h", dossier.nihss24h.toString()),
          infoRow("NIHSS à la sortie", dossier.nihssSortie.toString()),
          infoRow("Durée hospitalisation (jours)",
              dossier.dureeHospitalisation.toString()),
          infoRow("Décès", dossier.deces ? "Oui" : "Non"),

          pw.SizedBox(height: 30),

          pw.Divider(),

          pw.Center(
            child: pw.Text(
              "Document généré automatiquement par l'application mobile AVC",
              style: const pw.TextStyle(fontSize: 10),
            ),
          ),
        ],
      ),
    );

    final directory = await getApplicationDocumentsDirectory();
    final file = File("${directory.path}/rapport_avc_${patient.id}.pdf");

    await file.writeAsBytes(await pdf.save());

    return file;
  }

  // ✅ SHARE
  static Future<void> shareAvcReport(
      Patient patient, AvcDossier dossier) async {
    final file = await generateAvcReportFile(patient, dossier);

    await Share.shareXFiles(
      [XFile(file.path)],
      text: "Rapport médical AVC - ${patient.nom} ${patient.prenom}",
    );
  }

  // ✅ UI HELPERS
  static pw.Widget sectionTitle(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 5),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 16,
          fontWeight: pw.FontWeight.bold,
        ),
      ),
    );
  }

  static pw.Widget infoRow(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Expanded(
            flex: 2,
            child: pw.Text(
              "$label :",
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.Expanded(
            flex: 3,
            child: pw.Text(value.isEmpty ? "-" : value),
          ),
        ],
      ),
    );
  }
}
