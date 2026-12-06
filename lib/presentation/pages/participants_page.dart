import 'package:flutter/material.dart';

import '../../domain/entities/company.dart';
import '../../domain/entities/participant.dart';
import '../theme/app_colors.dart';
import '../widgets/app_ui.dart';

class ParticipantsPage extends StatefulWidget {
  final List<Company> companies;
  final List<Participant> participants;
  const ParticipantsPage(this.companies, this.participants, {super.key});
  @override
  State<ParticipantsPage> createState() => _ParticipantsPageState();
}

class _ParticipantsPageState extends State<ParticipantsPage> {
  String filter = 'all';
  @override
  Widget build(BuildContext context) {
    final visible = filter == 'all'
        ? widget.participants
        : widget.participants.where((p) => p.companyId == filter).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        pageHeading(
          '',
          'Participants',
          '${widget.participants.length} inscrits aux formations de sécurité.',
        ),
        const SizedBox(height: 24),
        card(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DropdownButtonFormField<String>(
                initialValue: filter,
                decoration: const InputDecoration(
                  labelText: 'Filtrer par société',
                ),
                items: [
                  const DropdownMenuItem(
                    value: 'all',
                    child: Text('Toutes les sociétés'),
                  ),
                  for (final c in widget.companies)
                    DropdownMenuItem(value: c.id, child: Text(c.name)),
                ],
                onChanged: (v) => setState(() => filter = v ?? 'all'),
              ),
              const SizedBox(height: 16),
              for (final p in visible)
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: mint,
                    foregroundColor: teal,
                    child: Icon(Icons.person_outline),
                  ),
                  title: Text(
                    p.name,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text(
                    '${widget.companies.where((c) => c.id == p.companyId).firstOrNull?.name ?? '—'} · ${p.course}',
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
