import 'package:flutter/material.dart';

import '../../domain/entities/certificate.dart';
import '../../domain/entities/company.dart';
import '../../domain/entities/participant.dart';
import '../theme/app_colors.dart';
import 'certificates_page.dart';
import 'companies_page.dart';
import 'courses_page.dart';
import 'overview_page.dart';
import 'participants_page.dart';

class AdminShell extends StatefulWidget {
  const AdminShell({super.key});
  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int index = 0;
  final companies = <Company>[
    const Company('a', 'Client A', 42, 200, 68, 35, [
      'HSE',
      'Qualité',
      'Opérations',
    ], true),
    const Company('b', 'Client B', 25, 50, 52, 18, ['HSE', 'Qualité'], true),
    const Company('c', 'Client C', 60, 100, 75, 71, [
      'HSE',
      'Qualité',
      'Opérations',
    ], true),
    const Company(
      'd',
      'Client D',
      12,
      20,
      30,
      4,
      ['HSE'],
      true,
      contractStatus: 'Expire bientôt',
    ),
  ];
  final participants = <Participant>[
    const Participant('x-1', 'Mounir', 'x', 'HSE'),
    const Participant('x-2', 'Ahmed', 'x', 'HSE'),
    const Participant('x-3', 'Nadia Ben Salem', 'x', 'HSE'),
    const Participant('x-4', 'Karim Trabelsi', 'x', 'HSE'),
    const Participant('y-1', 'Salma', 'y', 'Qualité'),
    const Participant('y-2', 'Safe', 'y', 'Qualité'),
    const Participant('y-3', 'Rania Haddad', 'y', 'Qualité'),
  ];
  final certificates = <Certificate>[
    const Certificate('c8', 'x-4', '2026-11-04', 'TRABELSIKARIM-008'),
    const Certificate('c7', 'x-3', '2026-11-02', 'GHARBIINES-007'),
    const Certificate('c5', 'y-1', '2026-10-28', 'SALMA-005'),
  ];
  final nav = const [
    (Icons.grid_view_rounded, 'Vue globale'),
    (Icons.business_outlined, 'Sociétés'),
    (Icons.people_outline, 'Participants'),
    (Icons.menu_book_outlined, 'Cours'),
    (Icons.verified_outlined, 'Certificats'),
  ];

  Future<void> addCompany() async {
    final name = TextEditingController();
    final count = TextEditingController(text: '1');
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Ajouter une société'),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: name,
                decoration: const InputDecoration(labelText: 'Nom'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: count,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Participants'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Ajouter'),
          ),
        ],
      ),
    );
    if (confirmed == true && name.text.trim().isNotEmpty) {
      setState(() {
        final id = 'company-${companies.length + 1}';
        final number = int.tryParse(count.text) ?? 1;
        companies.add(
          Company(id, name.text.trim(), number, number, 0, 0, const [
            'HSE',
          ], true),
        );
        for (var i = 0; i < number; i++) {
          participants.add(
            Participant('$id-$i', 'Participant ${i + 1}', id, 'HSE'),
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final page = [
      OverviewPage(companies, participants, certificates),
      CompaniesPage(companies),
      ParticipantsPage(companies, participants),
      CoursesPage(participants),
      CertificatesPage(companies, participants, certificates),
    ][index];

    return Scaffold(
      body: Row(
        children: [
          if (wide)
            SizedBox(
              width: 280,
              child: Material(
                color: Colors.white,
                child: Column(
                  children: [
                    SizedBox(
                      height: 96,
                      child: Center(
                        child: Image.asset('assets/nour-logo.png', width: 178),
                      ),
                    ),
                    const Divider(height: 1),
                    // const Padding(
                    //   padding: EdgeInsets.fromLTRB(20, 24, 20, 8),
                    //   child: Align(
                    //     alignment: Alignment.centerLeft,
                    //     child: Text(
                    //       'NAVIGATION',
                    //       style: TextStyle(
                    //         fontSize: 11,
                    //         fontWeight: FontWeight.w800,
                    //         letterSpacing: 2,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    for (var i = 0; i < nav.length; i++)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 3,
                        ),
                        child: ListTile(
                          selected: i == index,
                          selectedTileColor: mint,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          leading: Icon(
                            nav[i].$1,
                            color: i == index ? teal : forest,
                          ),
                          title: Text(
                            nav[i].$2,
                            style: TextStyle(
                              fontWeight: i == index
                                  ? FontWeight.w800
                                  : FontWeight.w600,
                            ),
                          ),
                          onTap: () => setState(() => index = i),
                        ),
                      ),
                    const Spacer(),
                    const Padding(
                      padding: EdgeInsets.all(20),
                      child: Row(
                        children: [
                          CircleAvatar(radius: 4, backgroundColor: teal),
                          SizedBox(width: 8),
                          Text(
                            'Plateforme opérationnelle',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Expanded(
            child: Column(
              children: [
                Container(
                  height: 96,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      bottom: BorderSide(color: Color(0xFFE3ECE8)),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          nav[index].$2,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      FilledButton.icon(
                        onPressed: addCompany,
                        icon: const Icon(Icons.add),
                        label: Text(wide ? 'Ajouter une société' : 'Ajouter'),
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: forest,
                          side: const BorderSide(color: Color(0xFFE3ECE8)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const CircleAvatar(
                        backgroundColor: forest,
                        child: Text(
                          'HA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (!wide)
                  SizedBox(
                    height: 64,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      children: [
                        for (var i = 0; i < nav.length; i)
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              selected: index == i,
                              label: Text(nav[i].$2),
                              selectedColor: mint,
                              onSelected: (_) => setState(() => index = i),
                            ),
                          ),
                      ],
                    ),
                  ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(wide ? 40 : 20),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1180),
                        child: page,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget pageHeading(String eyebrow, String title, String description) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      eyebrow,
      style: const TextStyle(
        color: teal,
        fontSize: 12,
        fontWeight: FontWeight.w800,
        letterSpacing: 2,
      ),
    ),
    const SizedBox(height: 8),
    Text(
      title,
      style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w800),
    ),
    const SizedBox(height: 8),
    Text(
      description,
      style: const TextStyle(color: Color(0xFF6B8580), fontSize: 16),
    ),
  ],
);

Widget card(Widget child) => Container(
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: const Color(0xFFE3ECE8)),
    boxShadow: const [BoxShadow(color: Color(0x080F3B36), blurRadius: 12)],
  ),
  padding: const EdgeInsets.all(24),
  child: child,
);
