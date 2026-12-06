import 'package:flutter/material.dart';

import '../../domain/entities/participant.dart';
import '../theme/app_colors.dart';
import '../widgets/app_ui.dart';

class CoursesPage extends StatelessWidget {
  final List<Participant> participants;
  const CoursesPage(this.participants, {super.key});
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Cours disponibles',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 16),
      LayoutBuilder(
        builder: (_, c) => Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            courseCard(
              'HSE',
              'Santé, sécurité au travail et maîtrise des risques environnementaux.',
              92,
              participants.where((p) => p.course == 'HSE').length,
              4,
              c.maxWidth >= 700 ? (c.maxWidth - 16) / 2 : c.maxWidth,
            ),
            courseCard(
              'Qualité',
              'Fondamentaux du management de la qualité et amélioration continue.',
              63,
              participants.where((p) => p.course == 'Qualité').length,
              2,
              c.maxWidth >= 700 ? (c.maxWidth - 16) / 2 : c.maxWidth,
            ),
            courseCard(
              'Opérations (technique)',
              'Procédures techniques, maintenance et utilisation des équipements.',
              48,
              participants.where((p) => p.course == 'Opérations').length,
              1,
              c.maxWidth >= 700 ? (c.maxWidth - 16) / 2 : c.maxWidth,
            ),
          ],
        ),
      ),
    ],
  );

  Widget courseCard(
    String title,
    String description,
    int completion,
    int participantsCount,
    int certificates,
    double width,
  ) => SizedBox(
    width: width,
    child: card(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: mint,
                foregroundColor: teal,
                child: Icon(Icons.shield_outlined),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Text(
                '$completion%',
                style: const TextStyle(
                  fontSize: 30,
                  color: teal,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(description, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: completion / 100,
              minHeight: 8,
              backgroundColor: mint,
              color: teal,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Text('$participantsCount participants'),
              const SizedBox(width: 32),
              Text('$certificates certificats'),
            ],
          ),
        ],
      ),
    ),
  );
}
