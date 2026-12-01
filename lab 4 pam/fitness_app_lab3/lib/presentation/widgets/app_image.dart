import 'package:flutter/material.dart';

/// Imagine de pe internet (URL din JSON).
/// Cât se încarcă sau dacă eșuează, arată un gradient închis.
class AppImage extends StatelessWidget {
  final String url;
  const AppImage(this.url, {super.key});

  Widget _placeholder() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF4A4F5C), Color(0xFF14151B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      loadingBuilder: (context, child, progress) {
        return progress == null ? child : _placeholder();
      },
      errorBuilder: (context, error, stack) => _placeholder(),
    );
  }
}
