import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Culorile din Figma, într-un singur loc.
class C {
  static const g900 = Color(0xFF0D0D12);
  static const g700 = Color(0xFF272835);
  static const g400 = Color(0xFF818898);
  static const g300 = Color(0xFFA4ACB9);
  static const g200 = Color(0xFFC1C7D0);
  static const g100 = Color(0xFFDFE1E7);
  static const g25 = Color(0xFFF6F8FA);
  static const primary = Color(0xFF22C55E);
  static const primary50 = Color(0xFFE9F9EF);
  static const error = Color(0xFFDF1C41);
  static const star = Color(0xFFFFBE4C);
}

/// Stil text: Plus Jakarta Sans. `tight` = letter-spacing -0.02em.
TextStyle t(double size, FontWeight weight, Color color,
    {double height = 1.55, bool tight = true}) {
  return GoogleFonts.plusJakartaSans(
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
    letterSpacing: tight ? -0.02 * size : 0,
  );
}
