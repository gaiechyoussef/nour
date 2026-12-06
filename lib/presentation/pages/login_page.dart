import 'package:flutter/material.dart';

import '../../domain/entities/user_role.dart';
import '../theme/app_colors.dart';
import 'admin_shell.dart';
import 'client_dashboard_page.dart';
import 'participant_training_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool obscure = true;
  bool keepSignedIn = true;
  UserRole selectedRole = UserRole.principal;

  InputDecoration field(String hint, IconData icon) => InputDecoration(
    hintText: hint,
    prefixIcon: Icon(icon, color: const Color(0xFF8CA39D)),
    filled: true,
    fillColor: Colors.white,
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFFDFEAE5)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: teal, width: 2),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final form = Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: mint,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.lock_outline, color: teal),
              ),
              const SizedBox(height: 24),
              const Text(
                'NOUR · WORK SAFETY',
                style: TextStyle(
                  color: teal,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Welcome back',
                style: TextStyle(
                  fontSize: 38,
                  height: 1.1,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Sign in to continue your safety training.',
                style: TextStyle(color: Color(0xFF738983), fontSize: 16),
              ),
              const SizedBox(height: 36),
              const Text(
                'Rôle de démonstration',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<UserRole>(
                initialValue: selectedRole,
                isDense: true,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Sélectionner un rôle',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                ),
                items: const [
                  DropdownMenuItem(
                    value: UserRole.principal,
                    child: Text('Administrateur principal'),
                  ),
                  DropdownMenuItem(
                    value: UserRole.client,
                    child: Text('Administrateur client (RH)'),
                  ),
                  DropdownMenuItem(
                    value: UserRole.participant,
                    child: Text('Participant'),
                  ),
                ],
                onChanged: (value) =>
                    setState(() => selectedRole = value ?? UserRole.principal),
              ),
              const SizedBox(height: 20),
              const Text(
                'Work email',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              TextField(
                keyboardType: TextInputType.emailAddress,
                decoration: field('you@company.com', Icons.mail_outline),
              ),
              const SizedBox(height: 20),
              const Text(
                'Password',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              TextField(
                obscureText: obscure,
                decoration: field('Enter your password', Icons.lock_outline)
                    .copyWith(
                      suffixIcon: IconButton(
                        onPressed: () => setState(() => obscure = !obscure),
                        icon: Icon(
                          obscure
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                      ),
                    ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Checkbox(
                    value: keepSignedIn,
                    activeColor: teal,
                    onChanged: (v) => setState(() => keepSignedIn = v ?? false),
                  ),
                  const Text('Keep me signed in'),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton(
                  onPressed: () {
                    final destination = switch (selectedRole) {
                      UserRole.principal => const AdminShell(),
                      UserRole.client => const ClientDashboardPage(),
                      UserRole.participant => const ParticipantTrainingPage(),
                    };
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => destination),
                    );
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: teal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Sign in',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward, size: 18),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (!wide) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 8),
              Image.asset('assets/nour-logo.png', height: 52),
              Expanded(child: form),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      body: Row(
        children: [
          Expanded(
            flex: 104,
            child: Container(
              color: const Color(0xFFF1F8F5),
              padding: const EdgeInsets.all(48),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset('assets/nour-logo.png', width: 180),
                  const SizedBox(height: 24),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Center(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(28),
                              child: Image.asset(
                                'assets/safety-training.png',
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'WORK SAFETY ADMINISTRATION',
                          style: TextStyle(
                            color: teal,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Stay safe.\nStay certified.',
                          style: TextStyle(
                            fontSize: 44,
                            height: 1.05,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Learn the essentials of workplace safety and prove it with a certificate.',
                          style: TextStyle(
                            color: Color(0xFF66817B),
                            fontSize: 17,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 96,
            child: Container(color: Colors.white, child: form),
          ),
        ],
      ),
    );
  }
}
