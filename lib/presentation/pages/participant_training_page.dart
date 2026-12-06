import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/app_ui.dart';
import 'certificates_page.dart';

class ParticipantTrainingPage extends StatelessWidget {
  const ParticipantTrainingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final courses = [
      ('Sécurité sur site', 'HSE', 100, 'Terminé'),
      ('Audits internes', 'Qualité', 60, 'En cours'),
      ('Maintenance', 'Opérations (technique)', 0, 'Non commencé'),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Espace participant',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: 'Déconnexion',
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.logout),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(wide ? 40 : 20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1180),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                pageHeading(
                  'MON APPRENTISSAGE',
                  'Bonjour, Ahmed',
                  'Suivez vos cours, vos quiz et vos certificats.',
                ),
                const SizedBox(height: 28),
                LayoutBuilder(
                  builder: (_, c) => Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      for (final course in courses)
                        SizedBox(
                          width: c.maxWidth >= 700
                              ? (c.maxWidth - 32) / 3
                              : c.maxWidth,
                          child: card(
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const CircleAvatar(
                                      backgroundColor: mint,
                                      foregroundColor: teal,
                                      child: Icon(Icons.menu_book_outlined),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        course.$1,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  course.$2,
                                  style: const TextStyle(
                                    color: teal,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                LinearProgressIndicator(
                                  value: course.$3 / 100,
                                  minHeight: 8,
                                  backgroundColor: mint,
                                  color: teal,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('${course.$3} %'),
                                    Text(
                                      course.$4,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                SizedBox(
                                  width: double.infinity,
                                  child: FilledButton(
                                    onPressed: course.$4 == 'Terminé'
                                        ? () => showCertificateDialog(
                                            context,
                                            participantName: 'Ahmed Ben Ali',
                                            courseName: course.$1,
                                            category: course.$2,
                                            score: course.$3,
                                            issuedAt: '2026-11-07',
                                            reference: 'NOUR-2026-00417',
                                          )
                                        : () {},
                                    style: FilledButton.styleFrom(
                                      backgroundColor: teal,
                                    ),
                                    child: Text(
                                      course.$4 == 'Terminé'
                                          ? 'Certificat obtenu'
                                          : 'Continuer',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
