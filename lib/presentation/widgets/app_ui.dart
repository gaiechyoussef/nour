import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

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
