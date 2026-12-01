import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme.dart';
import '../../domain/entities/gym_details.dart';
import '../cubit/details_cubit.dart';
import '../cubit/feed_state.dart' show LoadStatus;
import '../widgets/app_image.dart';
import '../widgets/detail_parts.dart';
import '../widgets/state_views.dart';

/// Pagina sălii. Datele vin de la /feed/details, prin DetailsCubit.
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DetailsCubit, DetailsState>(
      builder: (context, state) {
        switch (state.status) {
          case LoadStatus.loading:
            return const _StatusScaffold(child: LoadingView());

          case LoadStatus.error:
            return _StatusScaffold(
              child: ErrorView(
                message: state.error ?? 'Unknown error',
                onRetry: context.read<DetailsCubit>().load,
              ),
            );

          case LoadStatus.success:
            return _DetailContent(details: state.details!);
        }
      },
    );
  }
}

/// Ecran simplu (cu săgeată înapoi) pentru Loading și Error.
class _StatusScaffold extends StatelessWidget {
  final Widget child;
  const _StatusScaffold({required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        foregroundColor: C.g900,
      ),
      body: child,
    );
  }
}

class _DetailContent extends StatefulWidget {
  final GymDetails details;
  const _DetailContent({required this.details});

  @override
  State<_DetailContent> createState() => _DetailContentState();
}

class _DetailContentState extends State<_DetailContent> {
  /// Descrierea e restrânsă sau extinsă ("Read more").
  late bool _expanded;

  @override
  void initState() {
    super.initState();
    // Valoarea de start vine de la server (descriptionExpanded).
    _expanded = widget.details.descriptionExpanded;
  }

  String _formatCount(int n) {
    final s = n.toString();
    if (s.length <= 3) return s;
    return '${s.substring(0, s.length - 3)},${s.substring(s.length - 3)}';
  }

  @override
  Widget build(BuildContext context) {
    final gym = widget.details;

    return Scaffold(
      bottomNavigationBar: BookBar(
        priceLabel: gym.priceLabel,
        reserveLabel: gym.reserveLabel,
        enabled: gym.reserveEnabled,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poza de sus + butoanele
            SizedBox(
              height: 350,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AppImage(gym.heroImageUrl),
                  Positioned(
                    top: 0,
                    left: 24,
                    right: 24,
                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Container(
                                width: 48,
                                height: 48,
                                decoration: const BoxDecoration(
                                  color: Color(0x80FFFFFF),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.arrow_back,
                                    size: 24, color: Colors.white),
                              ),
                            ),
                            const Icon(Icons.more_vert,
                                size: 24, color: Colors.white),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Rating + nume + locație
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(bottom: 14),
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(color: C.g100)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.star_rounded,
                                size: 16, color: C.star),
                            const SizedBox(width: 8),
                            Text(
                              '${gym.rating} (${_formatCount(gym.reviewCount)} reviews)',
                              style: t(14, FontWeight.w600, C.g900),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          gym.name,
                          style: t(24, FontWeight.w700, C.g900,
                              height: 1.5, tight: false),
                        ),
                        const SizedBox(height: 8),
                        Text(gym.location,
                            style: t(14, FontWeight.w400, C.g400)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  // Descriere cu "Read more"
                  Text(
                    gym.description,
                    maxLines: _expanded ? null : 3,
                    overflow:
                        _expanded ? TextOverflow.visible : TextOverflow.ellipsis,
                    style: t(14, FontWeight.w400, C.g400),
                  ),
                  const SizedBox(height: 4),
                  GestureDetector(
                    onTap: () => setState(() => _expanded = !_expanded),
                    child: Text(
                      _expanded ? 'Show less' : 'Read more',
                      style: t(14, FontWeight.w600, C.primary),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('Amenities', style: t(18, FontWeight.w600, C.g900)),
                  const SizedBox(height: 16),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final width = (constraints.maxWidth - 16) / 2;
                      return Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: [
                          for (final amenity in gym.amenities)
                            SizedBox(
                              width: width,
                              child: AmenityTile(label: amenity.name),
                            ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
