// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Connexion",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              TextFormField(
                decoration: const InputDecoration(labelText: "Email"),
                onSaved: (value) => email = value!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "Mot de passe"),
                obscureText: true,
                onSaved: (value) => password = value!,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  _formKey.currentState!.save();

                  final auth =
                      Provider.of<AuthProvider>(context, listen: false);

                  bool success = await auth.login(email, password);

                  if (success) {
                    // ✅ do nothing
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Email ou mot de passe incorrect")),
                    );
                  }
                },
                child: const Text("Se connecter"),
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () async {
                  _formKey.currentState!.save();

                  final auth =
                      Provider.of<AuthProvider>(context, listen: false);

                  bool success = await auth.login(email, password);

                  if (!success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Email ou mot de passe incorrect")),
                    );
                  }
                },
                child: const Text("Pas de compte ? Créer un compte"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
