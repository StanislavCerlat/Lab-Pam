import 'package:flutter/material.dart';

import '../../core/theme.dart';

/// Alege o iconiță în funcție de numele facilității.
IconData amenityIcon(String name) {
  final n = name.toLowerCase();
  if (n.contains('wi-fi') || n.contains('wifi')) return Icons.wifi;
  if (n.contains('shower')) return Icons.shower;
  if (n.contains('locker')) return Icons.lock_outline;
  if (n.contains('steam') || n.contains('sauna')) return Icons.hot_tub;
  if (n.contains('parking')) return Icons.local_parking;
  if (n.contains('trainer')) return Icons.person_outline;
  return Icons.check_circle_outline;
}

/// Căsuța gri cu iconiță și text (Showers, Lockers...).
class AmenityTile extends StatelessWidget {
  final String label;
  const AmenityTile({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: C.g25,
        border: Border.all(color: C.g100),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(amenityIcon(label), size: 20, color: C.g400),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: t(14, FontWeight.w400, C.g400),
            ),
          ),
        ],
      ),
    );
  }
}

/// Bara fixă de jos: preț + buton de rezervare (din JSON).
class BookBar extends StatelessWidget {
  final String priceLabel;
  final String reserveLabel;
  final bool enabled;

  const BookBar({
    super.key,
    required this.priceLabel,
    required this.reserveLabel,
    required this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).padding.bottom;
    return Container(
      padding: EdgeInsets.fromLTRB(25, 16, 25, 16 + bottom),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 100,
            offset: Offset(0, -10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Total', style: t(14, FontWeight.w500, C.g400)),
                const SizedBox(height: 4),
                Text(
                  priceLabel,
                  style: t(18, FontWeight.w700, C.g900,
                      height: 1.4, tight: false),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: GestureDetector(
              onTap: enabled
                  ? () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Reserved!')),
                      );
                    }
                  : null,
              child: Container(
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: enabled ? C.primary : C.g200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(reserveLabel,
                    style: t(16, FontWeight.w600, Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
