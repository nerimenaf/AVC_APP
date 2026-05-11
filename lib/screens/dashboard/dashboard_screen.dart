import 'package:avc_app/providers/patient_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../patient/patient_list_screen.dart';
import '../profile/profile_screen.dart';
import '../../providers/avc_provider.dart';
import '../../models/avc_dossier.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      buildHomePage(),
      const PatientListScreen(),
      buildSyncPage(),
      const ProfileScreen(),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("AVC App")),
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey[400],
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Accueil",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: "Patients",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sync),
            label: "Sync",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profil",
          ),
        ],
      ),
    );
  }

  // ✅ HOME PAGE
  Widget buildHomePage() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Bienvenue Docteur 👋",
            style: TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 20),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            children: [
              buildDashboardCard(
                icon: Icons.person_add,
                title: "Nouveau patient",
                onTap: () {},
              ),
              buildDashboardCard(
                icon: Icons.list,
                title: "Liste des patients",
                onTap: () {
                  setState(() {
                    currentIndex = 1;
                  });
                },
              ),
              buildDashboardCard(
                icon: Icons.search,
                title: "Rechercher",
                onTap: () {
                  setState(() {
                    currentIndex = 1;
                  });
                },
              ),
              buildDashboardCard(
                icon: Icons.sync,
                title: "Synchronisation",
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Synchronisé ✅")),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 30),
          const Text(
            "Derniers dossiers",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: FutureBuilder<List<AvcDossier>>(
              future: Provider.of<AvcProvider>(context, listen: false)
                  .fetchLatest(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final dossiers = snapshot.data!;

                if (dossiers.isEmpty) {
                  return const Text("Aucun dossier récent");
                }

                return FutureBuilder(
                  future: Provider.of<PatientProvider>(context, listen: false)
                      .fetchPatients(),
                  builder: (context, _) {
                    final patientProvider =
                        Provider.of<PatientProvider>(context, listen: false);

                    return ListView.builder(
                      itemCount: dossiers.length,
                      itemBuilder: (context, index) {
                        final d = dossiers[index];

                        final patient = patientProvider.patients.firstWhere(
                          (p) => p.id == d.patientId,
                          orElse: () => patientProvider.patients.first,
                        );

                        return ListTile(
                          title: Text("${patient.nom} ${patient.prenom}"),
                          subtitle: Text(
                            d.dateAvc.isEmpty ? "Brouillon" : d.dateAvc,
                          ),
                          trailing: Text(
                            d.status,
                            style: TextStyle(
                              color: d.status == "Synchronisé"
                                  ? Colors.green
                                  : Colors.orange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ✅ SYNC PAGE
  Widget buildSyncPage() {
    return Center(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(200, 50),
        ),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Synchronisé ✅")),
          );
        },
        child: const Text("Synchroniser les données"),
      ),
    );
  }

  Widget buildDashboardCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40),
            const SizedBox(height: 10),
            Text(title),
          ],
        ),
      ),
    );
  }
}
