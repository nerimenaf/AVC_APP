import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/patient.dart';
import '../../providers/avc_provider.dart';
import 'avc_form_screen.dart';
import '../../services/pdf_service.dart';

class AvcListScreen extends StatefulWidget {
  final Patient patient;

  const AvcListScreen({super.key, required this.patient});

  @override
  State<AvcListScreen> createState() => _AvcListScreenState();
}

class _AvcListScreenState extends State<AvcListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => Provider.of<AvcProvider>(context, listen: false)
        .fetchByPatient(widget.patient.id!));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dossiers AVC - ${widget.patient.nom}"),
      ),
      body: Consumer<AvcProvider>(
        builder: (context, provider, child) {
          if (provider.dossiers.isEmpty) {
            return const Center(child: Text("Aucun dossier AVC"));
          }

          return ListView.builder(
            itemCount: provider.dossiers.length,
            itemBuilder: (context, index) {
              final d = provider.dossiers[index];
              return Card(
                child: ListTile(
                  title: Text("Date: ${d.dateAvc}"),
                  subtitle: Text("NIHSS: ${d.nihss}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ✅ Générer & Partager
                      IconButton(
                        icon: const Icon(Icons.share, color: Colors.blue),
                        onPressed: () {
                          PdfService.shareAvcReport(widget.patient, d);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AvcFormScreen(
                patientId: widget.patient.id!,
              ),
            ),
          );

          Provider.of<AvcProvider>(context, listen: false)
              .fetchByPatient(widget.patient.id!);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
