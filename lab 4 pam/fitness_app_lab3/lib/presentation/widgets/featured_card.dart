import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../domain/entities/feed.dart';
import 'app_image.dart';

/// Cardul mare din secțiunea "Featured Plan".
class FeaturedCard extends StatelessWidget {
  final FeaturedPlan plan;
  final VoidCallback onTap;

  const FeaturedCard({super.key, required this.plan, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 296,
        height: 144,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppImage(plan.imageUrl),
            Container(color: const Color(0x73000000)), // întunecă poza
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plan.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: t(18, FontWeight.w700, Colors.white,
                            height: 1.4, tight: false),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.calendar_today_outlined,
                              size: 14, color: Colors.white),
                          const SizedBox(width: 4),
                          Text(plan.duration,
                              style: t(12, FontWeight.w400, Colors.white)),
                          const SizedBox(width: 8),
                          Container(
                            width: 4,
                            height: 4,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.fitness_center,
                              size: 14, color: Colors.white),
                          const SizedBox(width: 4),
                          Text(plan.frequency,
                              style: t(12, FontWeight.w400, Colors.white)),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 6.5),
                    decoration: BoxDecoration(
                      color: C.primary,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(plan.actionLabel,
                        style: t(12, FontWeight.w600, Colors.white)),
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
