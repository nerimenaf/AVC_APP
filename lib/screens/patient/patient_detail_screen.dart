import 'package:avc_app/screens/avc/avc_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/patient.dart';
import '../../providers/patient_provider.dart';
import '../../providers/avc_provider.dart';
import '../avc/avc_form_screen.dart';
import 'patient_form_screen.dart';

class PatientDetailScreen extends StatefulWidget {
  final Patient patient;

  const PatientDetailScreen({super.key, required this.patient});

  @override
  State<PatientDetailScreen> createState() => _PatientDetailScreenState();
}

class _PatientDetailScreenState extends State<PatientDetailScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<AvcProvider>(context, listen: false)
        .fetchByPatient(widget.patient.id!);
  }

  @override
  Widget build(BuildContext context) {
    final avcProvider = Provider.of<AvcProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Détails Patient"),
        actions: [
          // ✅ EDIT
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PatientFormScreen(patient: widget.patient),
                ),
              );
            },
          ),

          // ✅ DELETE
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              await Provider.of<PatientProvider>(context, listen: false)
                  .deletePatient(widget.patient.id!);

              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text("${widget.patient.nom} ${widget.patient.prenom}"),
              subtitle: Text(
                  "Téléphone: ${widget.patient.telephone}\nDate naissance: ${widget.patient.dateNaissance}"),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(10),
            child: Text(
              "Dossiers AVC",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: avcProvider.dossiers.length,
              itemBuilder: (context, index) {
                final d = avcProvider.dossiers[index];

                return Card(
                  child: ListTile(
                    title: Text("Date: ${d.dateAvc}"),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("NIHSS: ${d.nihss}"),
                        Text(
                          d.status,
                          style: TextStyle(
                            color: d.status == "Synchronisé"
                                ? Colors.green
                                : Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AvcDetailScreen(
                            dossier: d,
                            patient: widget.patient,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AvcFormScreen(patientId: widget.patient.id!),
            ),
          );
        },
      ),
    );
  }
}
