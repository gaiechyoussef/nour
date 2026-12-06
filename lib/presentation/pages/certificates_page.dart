import 'package:flutter/material.dart';

import '../../domain/entities/certificate.dart';
import '../../domain/entities/company.dart';
import '../../domain/entities/participant.dart';
import '../theme/app_colors.dart';
import '../widgets/app_ui.dart';

class CertificatesPage extends StatelessWidget {
  final List<Company> companies;
  final List<Participant> participants;
  final List<Certificate> certificates;
  const CertificatesPage(
    this.companies,
    this.participants,
    this.certificates, {
    super.key,
  });
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      pageHeading(
        '',
        'Certificats',
        'Retrouvez les attestations délivrées à vos participants.',
      ),
      const SizedBox(height: 24),
      card(
        Column(
          children: [
            const Row(
              children: [
                Expanded(
                  child: Text(
                    'Derniers certificats',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                  ),
                ),
                Icon(Icons.download_outlined),
              ],
            ),
            const SizedBox(height: 16),
            for (final certificate in certificates)
              Builder(
                builder: (_) {
                  final participant = participants
                      .where((p) => p.id == certificate.participantId)
                      .firstOrNull;
                  final company = companies
                      .where((c) => c.id == participant?.companyId)
                      .firstOrNull;
                  return ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: mint,
                      foregroundColor: teal,
                      child: Icon(Icons.workspace_premium_outlined),
                    ),
                    title: Text(
                      participant?.name ?? 'Participant',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    subtitle: Text(
                      '${company?.name ?? '—'} · ${certificate.reference}',
                    ),
                    trailing: Text(
                      certificate.issuedAt,
                      style: const TextStyle(color: Colors.grey),
                    ),
                    onTap: () => showCertificateDialog(
                      context,
                      participantName: participant?.name ?? 'Participant',
                      courseName: 'Sécurité sur site',
                      category: 'HSE',
                      score: 90,
                      issuedAt: certificate.issuedAt,
                      reference: certificate.reference,
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    ],
  );
}

Future<void> showCertificateDialog(
  BuildContext context, {
  required String participantName,
  required String courseName,
  required String category,
  required int score,
  required String issuedAt,
  required String reference,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (_) => Dialog(
      insetPadding: const EdgeInsets.all(20),
      backgroundColor: Colors.transparent,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 900,
          maxHeight: MediaQuery.sizeOf(context).height - 40,
        ),
        child: CertificateDialogContent(
          participantName: participantName,
          courseName: courseName,
          category: category,
          score: score,
          issuedAt: issuedAt,
          reference: reference,
        ),
      ),
    ),
  );
}

class CertificateDialogContent extends StatelessWidget {
  final String participantName;
  final String courseName;
  final String category;
  final int score;
  final String issuedAt;
  final String reference;

  const CertificateDialogContent({
    super.key,
    required this.participantName,
    required this.courseName,
    required this.category,
    required this.score,
    required this.issuedAt,
    required this.reference,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 700;
        final titleSize = compact ? 24.0 : 38.0;
        final nameSize = compact ? 34.0 : 52.0;

        final certificate = Container(
          constraints: BoxConstraints(minHeight: compact ? 620 : 520),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFFFF),
            border: Border.all(color: const Color(0xFF63D7BF), width: 10),
          ),
          padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF91A99F), width: 2),
            ),
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 18 : 42,
              vertical: 18,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/nour-logo.png',
                  width: compact ? 150 : 210,
                  height: compact ? 70 : 90,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 12),
                Text(
                  'CERTIFICAT DE RÉUSSITE',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: const Color(0xFF15586A),
                    fontFamily: 'Serif',
                    fontSize: titleSize,
                    fontWeight: FontWeight.w600,
                    letterSpacing: compact ? 3 : 7,
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: Row(
                    children: [
                      const Expanded(
                        child: Divider(color: Color(0xFF9DDBCE), thickness: 1),
                      ),
                      Container(
                        width: 8,
                        height: 8,
                        margin: const EdgeInsets.symmetric(horizontal: 12),
                        transform: Matrix4.rotationZ(0.785398),
                        color: const Color(0xFF36A58E),
                      ),
                      const Expanded(
                        child: Divider(color: Color(0xFF9DDBCE), thickness: 1),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'DÉCERNÉ À',
                  style: TextStyle(
                    color: Color(0xFF65808A),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 4,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  participantName,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: const Color(0xFF173F4F),
                    fontFamily: 'Serif',
                    fontSize: nameSize,
                    fontWeight: FontWeight.w800,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                Container(
                  width: compact ? 260 : 460,
                  margin: const EdgeInsets.only(top: 4),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0xFF92A69F), width: 1),
                    ),
                  ),
                  height: 8,
                ),
                const SizedBox(height: 12),
                const Text(
                  'pour avoir réussi le cours',
                  style: TextStyle(color: Color(0xFF526C75), fontSize: 17),
                ),
                const SizedBox(height: 12),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  runSpacing: 8,
                  children: [
                    Text(
                      courseName,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: const Color(0xFF169A82),
                        fontFamily: 'Serif',
                        fontSize: compact ? 22 : 30,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF123F4D),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        category,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 3,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                compact
                    ? Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: _CertificateMetric(
                                  label: 'SCORE',
                                  value: '$score %',
                                ),
                              ),
                              Container(
                                width: 1,
                                height: 48,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                color: const Color(0xFFB5CBC4),
                              ),
                              Expanded(
                                child: _CertificateMetric(
                                  label: "DATE D'ÉMISSION",
                                  value: _formatDate(issuedAt),
                                ),
                              ),
                            ],
                          ),
                        ],
                      )
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: _CertificateMetric(
                                    label: 'SCORE',
                                    value: '$score %',
                                  ),
                                ),
                                Container(
                                  width: 1,
                                  height: 48,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                  ),
                                  color: const Color(0xFFB5CBC4),
                                ),
                                Expanded(
                                  child: _CertificateMetric(
                                    label: "DATE D'ÉMISSION",
                                    value: _formatDate(issuedAt),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 24),
                          const _VerifiedBadge(),
                          const SizedBox(width: 24),
                          Column(
                            children: [
                              Container(
                                width: 88,
                                height: 88,
                                padding: const EdgeInsets.all(7),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(3),
                                  border: Border.all(
                                    color: const Color(0xFF173F4F),
                                    width: 2,
                                  ),
                                ),
                                child: CustomPaint(painter: _QrPainter()),
                              ),
                              const SizedBox(height: 7),
                              Text(
                                reference,
                                style: const TextStyle(
                                  color: Color(0xFF173F4F),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
              ],
            ),
          ),
        );

        return SingleChildScrollView(child: certificate);
      },
    );
  }

  static String _formatDate(String value) {
    final date = DateTime.tryParse(value);
    if (date == null) return value;
    const months = [
      'janvier',
      'février',
      'mars',
      'avril',
      'mai',
      'juin',
      'juillet',
      'août',
      'septembre',
      'octobre',
      'novembre',
      'décembre',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}

class _CertificateMetric extends StatelessWidget {
  final String label;
  final String value;

  const _CertificateMetric({required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(
        label,
        style: const TextStyle(
          color: Color(0xFF6D8A82),
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 2,
        ),
      ),
      const SizedBox(height: 7),
      Text(
        value,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: Color(0xFF169A82),
          fontFamily: 'Serif',
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
    ],
  );
}

class _VerifiedBadge extends StatelessWidget {
  const _VerifiedBadge();

  @override
  Widget build(BuildContext context) => Container(
    width: 108,
    height: 108,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: const Color(0xFF0F7F79),
      border: Border.all(color: const Color(0xFF95E2D5), width: 9),
      boxShadow: const [
        BoxShadow(
          color: Color(0x260E5D62),
          blurRadius: 12,
          offset: Offset(0, 5),
        ),
      ],
    ),
    child: const Icon(Icons.check_rounded, color: Colors.white, size: 58),
  );
}

class _QrPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF173F4F);
    const grid = 8;
    final cell = size.width / grid;

    void square(int x, int y, [int w = 1, int h = 1]) {
      canvas.drawRect(
        Rect.fromLTWH(x * cell, y * cell, w * cell, h * cell),
        paint,
      );
    }

    void finder(int x, int y) {
      square(x, y, 2, 2);
      canvas.drawRect(
        Rect.fromLTWH((x + 0.5) * cell, (y + 0.5) * cell, cell, cell),
        Paint()..color = Colors.white,
      );
      square(x + 1, y + 1);
    }

    finder(0, 0);
    finder(6, 0);
    finder(0, 6);
    square(3, 2);
    square(4, 3);
    square(5, 4);
    square(3, 5);
    square(6, 5);
    square(7, 6);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
