import 'package:flutter/material.dart';

import '../../core/theme.dart';

/// Starea LOADING: se încarcă datele.
class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(color: C.primary),
          const SizedBox(height: 16),
          Text('Loading workouts...', style: t(14, FontWeight.w500, C.g400)),
        ],
      ),
    );
  }
}

/// Starea EMPTY: nu există rezultate pentru căutarea/filtrele curente.
class EmptyView extends StatelessWidget {
  final VoidCallback onReset;
  const EmptyView({super.key, required this.onReset});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off_rounded, size: 56, color: C.g200),
            const SizedBox(height: 12),
            Text('No workouts found',
                style: t(18, FontWeight.w600, C.g900, tight: false)),
            const SizedBox(height: 4),
            Text(
              'Try a different search or change the filters.',
              textAlign: TextAlign.center,
              style: t(14, FontWeight.w400, C.g400),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: onReset,
              child: Text('Reset filters',
                  style: t(14, FontWeight.w600, C.primary)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Starea ERROR: încărcarea a eșuat; utilizatorul poate încerca din nou.
class ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorView({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded, size: 56, color: C.error),
            const SizedBox(height: 12),
            Text('Something went wrong',
                style: t(18, FontWeight.w600, C.g900, tight: false)),
            const SizedBox(height: 4),
            Text(
              message,
              textAlign: TextAlign.center,
              style: t(14, FontWeight.w400, C.g400),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(
                backgroundColor: C.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }
}
