import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/app_ui.dart';

class ClientDashboardPage extends StatelessWidget {
  const ClientDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final rows = [
      ('Ahmed B.', 'Sécurité sur site', 'HSE', 100, 'Terminé', 90),
      ('Sana M.', 'Audits internes', 'Qualité', 60, 'En cours', null),
      (
        'Karim T.',
        'Maintenance',
        'Opérations (technique)',
        0,
        'Non commencé',
        null,
      ),
      ('Youssef K.', 'Normes ISO 9001', 'Qualité', 100, 'Quiz échoué', 55),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Client A · Tableau de bord RH',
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
                  'ESPACE RH · CLIENT A',
                  'Suivi des employés',
                  'Progression, statuts et certificats de vos participants.',
                ),
                const SizedBox(height: 28),
                LayoutBuilder(
                  builder: (_, constraints) {
                    final count = constraints.maxWidth >= 900 ? 3 : 1;
                    final values = [
                      ('42 / 200', 'comptes utilisés', Icons.people_outline),
                      ('68 %', 'taux de complétion', Icons.trending_up),
                      (
                        '35',
                        'certificats délivrés',
                        Icons.workspace_premium_outlined,
                      ),
                    ];
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: values.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: count,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: wide ? 2 : 3,
                      ),
                      itemBuilder: (_, i) => card(
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: mint,
                              foregroundColor: teal,
                              child: Icon(values[i].$3),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    values[i].$1,
                                    style: const TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    values[i].$2,
                                    style: const TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 28),
                card(
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Progression des employés',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 16),
                      for (final row in rows)
                        Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFBFDFC),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: LayoutBuilder(
                            builder: (_, c) => c.maxWidth >= 700
                                ? Row(
                                    children: [
                                      Expanded(
                                        flex: 2,
                                        child: Text(
                                          row.$1,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 3,
                                        child: Text('${row.$2} · ${row.$3}'),
                                      ),
                                      Expanded(
                                        child: LinearProgressIndicator(
                                          value: row.$4 / 100,
                                          minHeight: 8,
                                          backgroundColor: mint,
                                          color: teal,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      SizedBox(width: 110, child: Text(row.$5)),
                                      SizedBox(
                                        width: 50,
                                        child: Text(row.$6?.toString() ?? '-'),
                                      ),
                                    ],
                                  )
                                : Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        row.$1,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      Text('${row.$2} · ${row.$3}'),
                                      const SizedBox(height: 12),
                                      LinearProgressIndicator(
                                        value: row.$4 / 100,
                                        minHeight: 8,
                                        backgroundColor: mint,
                                        color: teal,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        '${row.$4} % · ${row.$5} · ${row.$6?.toString() ?? '-'}',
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
