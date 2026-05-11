import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/patient_provider.dart';
import 'patient_detail_screen.dart';

class PatientListScreen extends StatefulWidget {
  final bool autoFocusSearch;

  const PatientListScreen({
    super.key,
    this.autoFocusSearch = false,
  });

  @override
  State<PatientListScreen> createState() => _PatientListScreenState();
}

class _PatientListScreenState extends State<PatientListScreen> {
  late TextEditingController searchController;
  late FocusNode searchFocus;
  @override
  void initState() {
    super.initState();

    searchController = TextEditingController();
    searchFocus = FocusNode();

    Provider.of<PatientProvider>(context, listen: false).fetchPatients();

    // ✅ Auto focus if coming from search button
    if (widget.autoFocusSearch) {
      Future.delayed(const Duration(milliseconds: 300), () {
        searchFocus.requestFocus();
      });
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PatientProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Liste des patients")),
      body: Column(
        children: [
          // ✅ SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: searchController,
              focusNode: searchFocus,
              decoration: InputDecoration(
                hintText: "Rechercher un patient...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (value) {
                provider.searchPatients(value);
              },
            ),
          ),

          // ✅ LIST
          Expanded(
            child: ListView.builder(
              itemCount: provider.filteredPatients.length,
              itemBuilder: (context, index) {
                final p = provider.filteredPatients[index];

                return Card(
                  child: ListTile(
                    title: Text("${p.nom} ${p.prenom}"),
                    subtitle: Text(p.dateNaissance),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PatientDetailScreen(patient: p),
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
    );
  }
}
