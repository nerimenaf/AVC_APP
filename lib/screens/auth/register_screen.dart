import 'package:avc_app/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Créer un compte")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // ✅ NAME
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Nom complet",
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Nom obligatoire";
                  }
                  if (value.trim().length < 3) {
                    return "Minimum 3 caractères";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              // ✅ EMAIL
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Email obligatoire";
                  }

                  final emailRegex =
                      RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

                  if (!emailRegex.hasMatch(value.trim())) {
                    return "Email invalide";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              // ✅ PASSWORD
              TextFormField(
                controller: passwordController,
                decoration: const InputDecoration(
                  labelText: "Mot de passe",
                ),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Mot de passe obligatoire";
                  }
                  if (value.length < 6) {
                    return "Minimum 6 caractères";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              // ✅ CONFIRM PASSWORD
              TextFormField(
                controller: confirmPasswordController,
                decoration: const InputDecoration(
                  labelText: "Confirmer mot de passe",
                ),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Confirmation obligatoire";
                  }
                  if (value != passwordController.text) {
                    return "Les mots de passe ne correspondent pas";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 25),

              // ✅ REGISTER BUTTON
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () async {
                  // ✅ VALIDATE FORM FIRST
                  if (_formKey.currentState!.validate()) {
                    final auth =
                        Provider.of<AuthProvider>(context, listen: false);

                    bool success = await auth.register(
                      nameController.text.trim(),
                      emailController.text.trim(),
                      passwordController.text.trim(),
                    );

                    if (success) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Compte créé avec succès ✅"),
                        ),
                      );
                      Navigator.pop(context);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Email déjà utilisé ❌"),
                        ),
                      );
                    }
                  }
                },
                child: const Text("S'inscrire"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
