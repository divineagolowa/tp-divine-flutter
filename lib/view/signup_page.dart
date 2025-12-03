import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:email_validator/email_validator.dart';
import '../routes/app_routes.dart';
import '../services/auth_service.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final emailController = TextEditingController();
  final passController = TextEditingController();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthService>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Créer un compte")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: passController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Mot de passe",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            loading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () async {
                      final email = emailController.text.trim();
                      final pass = passController.text.trim();

                      if (!EmailValidator.validate(email)) {
                        _error("Email invalide");
                        return;
                      }

                      if (pass.length < 6) {
                        _error(
                          "Le mot de passe doit contenir au moins 6 caractères.",
                        );
                        return;
                      }

                      setState(() => loading = true);

                      try {
                        await auth.signup(email, pass);
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.login,
                        );
                      } catch (e) {
                        _error("Erreur : ${e.toString()}");
                      }

                      setState(() => loading = false);
                    },
                    child: const Text("Créer le compte"),
                  ),
          ],
        ),
      ),
    );
  }

  void _error(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}
