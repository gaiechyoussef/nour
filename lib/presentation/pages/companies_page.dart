import 'package:flutter/material.dart';

import '../../domain/entities/company.dart';
import '../theme/app_colors.dart';
import '../widgets/app_ui.dart';

class CompaniesPage extends StatelessWidget {
  final List<Company> companies;
  const CompaniesPage(this.companies, {super.key});
  @override
  Widget build(BuildContext context) => card(
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Sociétés clientes',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        const Text(
          'Progression consolidée des participants par société',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 20),
        for (final company in companies)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFBFDFC),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: mint,
                      foregroundColor: teal,
                      child: Text(
                        company.name[company.name.indexOf(' ') + 1]
                            .toUpperCase(),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        company.name,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                    Text(
                      '${company.accounts} / ${company.capacity}',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: company.contractStatus == 'Actif'
                            ? mint
                            : const Color(0xFFFFF1DC),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        company.contractStatus,
                        style: TextStyle(
                          color: company.contractStatus == 'Actif'
                              ? teal
                              : const Color(0xFF9A6500),
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: company.completion / 100,
                    minHeight: 8,
                    backgroundColor: mint,
                    color: teal,
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text('${company.completion}%'),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}
