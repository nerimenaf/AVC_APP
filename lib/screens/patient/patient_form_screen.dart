import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/patient.dart';
import '../../providers/patient_provider.dart';

class PatientFormScreen extends StatefulWidget {
  final Patient? patient;

  const PatientFormScreen({super.key, this.patient});

  @override
  State<PatientFormScreen> createState() => _PatientFormScreenState();
}

class _PatientFormScreenState extends State<PatientFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nomController;
  late TextEditingController prenomController;
  late TextEditingController telephoneController;
  late TextEditingController dateController;

  String sexe = "Homme";

  @override
  void initState() {
    super.initState();

    nomController = TextEditingController();
    prenomController = TextEditingController();
    telephoneController = TextEditingController();
    dateController = TextEditingController();

    // ✅ Pré-remplir si modification
    if (widget.patient != null) {
      nomController.text = widget.patient!.nom;
      prenomController.text = widget.patient!.prenom;
      telephoneController.text = widget.patient!.telephone;
      dateController.text = widget.patient!.dateNaissance;
      sexe = widget.patient!.sexe;
    }
  }

  @override
  void dispose() {
    nomController.dispose();
    prenomController.dispose();
    telephoneController.dispose();
    dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.patient == null ? "Add Patient" : "Edit Patient"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // ✅ NOM
              TextFormField(
                controller: nomController,
                decoration: const InputDecoration(labelText: "Nom"),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Nom obligatoire";
                  }
                  if (value.trim().length < 2) {
                    return "Minimum 2 caractères";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              // ✅ PRENOM
              TextFormField(
                controller: prenomController,
                decoration: const InputDecoration(labelText: "Prénom"),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Prénom obligatoire";
                  }
                  if (value.trim().length < 2) {
                    return "Minimum 2 caractères";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              // ✅ TELEPHONE
              TextFormField(
                controller: telephoneController,
                decoration: const InputDecoration(labelText: "Téléphone"),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Téléphone obligatoire";
                  }

                  final phoneRegex = RegExp(r'^[0-9]{8,15}$');

                  if (!phoneRegex.hasMatch(value.trim())) {
                    return "Numéro invalide (8-15 chiffres)";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              // ✅ DATE DE NAISSANCE
              TextFormField(
                controller: dateController,
                decoration: const InputDecoration(
                  labelText: "Date de naissance (JJ/MM/AAAA)",
                ),
                keyboardType: TextInputType.datetime,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Date obligatoire";
                  }

                  final dateRegex = RegExp(r'^\d{2}/\d{2}/\d{4}$');

                  if (!dateRegex.hasMatch(value.trim())) {
                    return "Format JJ/MM/AAAA";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              // ✅ SEXE
              DropdownButtonFormField<String>(
                value: sexe,
                decoration: const InputDecoration(labelText: "Sexe"),
                items: const [
                  DropdownMenuItem(value: "Homme", child: Text("Homme")),
                  DropdownMenuItem(value: "Femme", child: Text("Femme")),
                ],
                onChanged: (value) {
                  setState(() {
                    sexe = value!;
                  });
                },
              ),

              const SizedBox(height: 25),

              // ✅ SAVE BUTTON
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final patient = Patient(
                      id: widget.patient?.id,
                      nom: nomController.text.trim(),
                      prenom: prenomController.text.trim(),
                      telephone: telephoneController.text.trim(),
                      sexe: sexe,
                      dateNaissance: dateController.text.trim(),
                    );

                    final provider =
                        Provider.of<PatientProvider>(context, listen: false);

                    if (widget.patient == null) {
                      await provider.addPatient(patient);
                    } else {
                      await provider.updatePatient(patient);
                    }

                    Navigator.pop(context);
                  }
                },
                child: const Text("Enregistrer"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
