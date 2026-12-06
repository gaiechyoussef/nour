import 'package:flutter/material.dart';

import '../../domain/entities/certificate.dart';
import '../../domain/entities/company.dart';
import '../../domain/entities/participant.dart';
import '../theme/app_colors.dart';
import '../widgets/app_ui.dart';
import 'companies_page.dart';
import 'courses_page.dart';

class OverviewPage extends StatelessWidget {
  final List<Company> companies;
  final List<Participant> participants;
  final List<Certificate> certificates;
  const OverviewPage(
    this.companies,
    this.participants,
    this.certificates, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        pageHeading(
          'DASHBOARD ADMINISTRATEUR PRINCIPAL',
          'Vue d’ensemble de la plateforme',
          'Suivez les sociétés clientes, les participants et la performance des formations.',
        ),
        const SizedBox(height: 28),
        LayoutBuilder(
          builder: (_, c) {
            final count = c.maxWidth >= 900 ? 4 : 2;
            final items = [
              (
                'Sociétés clientes',
                '${companies.length}',
                'organisations suivies',
                Icons.business_outlined,
              ),
              (
                'Participants',
                '${participants.length}',
                'comptes suivis',
                Icons.people_outline,
              ),
              (
                'Certificats délivrés',
                '${certificates.length}',
                'toutes formations',
                Icons.workspace_premium_outlined,
              ),
              (
                'Cours disponibles',
                '3',
                'HSE, Qualité et Opérations',
                Icons.menu_book_outlined,
              ),
            ];
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: count,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.25,
              ),
              itemBuilder: (_, i) => card(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      backgroundColor: mint,
                      foregroundColor: teal,
                      child: Icon(items[i].$4),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      items[i].$2,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      items[i].$1,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    Text(
                      items[i].$3,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 28),
        CompaniesPage(companies),
        const SizedBox(height: 28),
        CoursesPage(participants),
      ],
    );
  }
}
