import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(const FitnessApp());

// ───────────────────────── Culori (din Figma) ─────────────────────────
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

// Stil text: Plus Jakarta Sans. `tight` = letter-spacing -0.02em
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

class FitnessApp extends StatelessWidget {
  const FitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fitness',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: C.primary,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomePage(),
    );
  }
}

// ───────────────────────── Imagine cu fallback ─────────────────────────
// Dacă poza nu există în assets/images/, afișează un gradient închis.
class AppImage extends StatelessWidget {
  final String name;
  const AppImage(this.name, {super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/$name',
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stack) => Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4A4F5C), Color(0xFF14151B)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
    );
  }
}

// ───────────────────────── ECRAN 1: HOME ─────────────────────────
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _open(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const DetailPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    const side = EdgeInsets.symmetric(horizontal: 24);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 16, bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(padding: side, child: _Header()),
              const SizedBox(height: 29),
              const Padding(padding: side, child: _ChallengeCard()),
              const SizedBox(height: 24),
              const Padding(padding: side, child: _SectionTitle('Featured')),
              const SizedBox(height: 16),
              SizedBox(
                height: 144,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: side,
                  children: [
                    _FeaturedCard(onTap: () => _open(context)),
                    const SizedBox(width: 16),
                    _FeaturedCard(onTap: () => _open(context)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Padding(padding: side, child: _SectionTitle('Programs')),
              const SizedBox(height: 16),
              const SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: side,
                child: Row(
                  children: [
                    _FilterChip('Popular', selected: true),
                    SizedBox(width: 12),
                    _FilterChip('Boxing'),
                    SizedBox(width: 12),
                    _FilterChip('Cardio'),
                    SizedBox(width: 12),
                    _FilterChip('Cycling'),
                    SizedBox(width: 12),
                    _FilterChip('Yoga'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: side,
                child: Row(
                  children: [
                    Expanded(
                      child: _ProgramCard(
                        image: 'woman-working-out-gym-3.jpg',
                        title: 'Boxing',
                        onTap: () => _open(context),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _ProgramCard(
                        image: 'woman-working-out-gym-5.jpg',
                        title: 'Boxing Cardio Mix',
                        pro: true,
                        onTap: () => _open(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Friday, 20 May', style: t(14, FontWeight.w400, C.g400)),
            const SizedBox(height: 4),
            Text('Good Morning',
                style: t(18, FontWeight.w700, C.g900,
                    height: 1.4, tight: false)),
          ],
        ),
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: C.g100),
          ),
          child: Stack(
            children: [
              const Center(
                child: Icon(Icons.notifications_none_rounded,
                    size: 24, color: C.g900),
              ),
              Positioned(
                left: 26,
                top: 15,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: C.error,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  const _ChallengeCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 83,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: C.g900,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Today's Challenge",
                  style: t(14, FontWeight.w400, C.g300)),
              const SizedBox(height: 4),
              Text('Running',
                  style: t(18, FontWeight.w700, Colors.white,
                      height: 1.4, tight: false)),
            ],
          ),
          SizedBox(
            width: 50,
            height: 50,
            child: Stack(
              alignment: Alignment.center,
              children: [
                const SizedBox.expand(
                  child: CircularProgressIndicator(
                    value: 0.75, // 15 / 20
                    strokeWidth: 4,
                    backgroundColor: C.g700,
                    color: C.primary,
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Text('15/20', style: t(12, FontWeight.w500, Colors.white)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(title, style: t(18, FontWeight.w600, C.g900)),
        Text('See All', style: t(14, FontWeight.w600, C.primary)),
      ],
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  final VoidCallback onTap;
  const _FeaturedCard({required this.onTap});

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
            const AppImage('young-fitness-man-studio.jpg'),
            Container(color: const Color(0x59000000)), // întunecă poza
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Massive Upper Body',
                          style: t(18, FontWeight.w700, Colors.white,
                              height: 1.4, tight: false)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.fitness_center,
                              size: 16, color: Colors.white),
                          const SizedBox(width: 4),
                          Text('5 week',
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
                          Text('4x/week',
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
                    child: Text('Start Now',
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

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  const _FilterChip(this.label, {this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: selected ? C.primary : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: selected ? null : Border.all(color: C.g100),
      ),
      child: Text(
        label,
        style: t(14, FontWeight.w500, selected ? Colors.white : C.g400),
      ),
    );
  }
}

class _ProgramCard extends StatelessWidget {
  final String image;
  final String title;
  final bool pro;
  final VoidCallback onTap;

  const _ProgramCard({
    required this.image,
    required this.title,
    required this.onTap,
    this.pro = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 184,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppImage(image),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x00000000), Color(0xCC000000)],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  pro ? const _ProPill() : const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title,
                            style: t(16, FontWeight.w600, Colors.white)),
                        const SizedBox(height: 4),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _Meta(Icons.local_fire_department_outlined,
                                '210 kcl'),
                            _Meta(Icons.schedule, '120 min'),
                          ],
                        ),
                      ],
                    ),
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

class _ProPill extends StatelessWidget {
  const _ProPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: C.primary50,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.workspace_premium, size: 14, color: C.primary),
          const SizedBox(width: 3),
          Text('Pro', style: t(12, FontWeight.w500, C.primary)),
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  final IconData icon;
  final String text;
  const _Meta(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: C.g200),
        const SizedBox(width: 3),
        Text(text, style: t(11, FontWeight.w600, C.g200)),
      ],
    );
  }
}

// ───────────────────────── ECRAN 2: DETALII ─────────────────────────
class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const _BookBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poza de sus + bara cu butoane
            SizedBox(
              height: 350,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const AppImage('woman-doing-squats-smith-machine.jpg'),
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
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Rating + titlu + locație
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
                            Text('4.5 (1,232 reviews)',
                                style: t(14, FontWeight.w600, C.g900)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text('Mid City Gym Training',
                            style: t(24, FontWeight.w700, C.g900,
                                height: 1.5, tight: false)),
                        const SizedBox(height: 8),
                        Text('California, New York',
                            style: t(14, FontWeight.w400, C.g400)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  // Descriere
                  Text.rich(
                    TextSpan(
                      style: t(14, FontWeight.w400, C.g400),
                      children: [
                        const TextSpan(
                          text: 'Lorem ipsum dolor sit amet consectetur. '
                              'Blandit vitae aliquet eros laoreet quam '
                              'sollicitudin. Duis non eu habitant id vel nisi '
                              'eget amet tellus... ',
                        ),
                        TextSpan(
                          text: 'Read more',
                          style: t(14, FontWeight.w600, C.primary),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Amenities
                  Text('Amenities', style: t(18, FontWeight.w600, C.g900)),
                  const SizedBox(height: 16),
                  const Row(
                    children: [
                      Expanded(child: _Amenity(Icons.hot_tub, 'Steam Room')),
                      SizedBox(width: 16),
                      Expanded(child: _Amenity(Icons.checklist, 'Programs')),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Row(
                    children: [
                      Expanded(child: _Amenity(Icons.wifi, 'Free Wi-fi')),
                      SizedBox(width: 16),
                      Expanded(child: _Amenity(Icons.shower, 'Showers')),
                    ],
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

class _Amenity extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Amenity(this.icon, this.label);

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
          Icon(icon, size: 20, color: C.g400),
          const SizedBox(width: 8),
          Flexible(
            child: Text(label,
                overflow: TextOverflow.ellipsis,
                style: t(14, FontWeight.w400, C.g400)),
          ),
        ],
      ),
    );
  }
}

class _BookBar extends StatelessWidget {
  const _BookBar();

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
                Text('\$69.00 /week',
                    style: t(18, FontWeight.w700, C.g900,
                        height: 1.4, tight: false)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Welcome to the gym! 💪')),
                );
              },
              child: Container(
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: C.primary,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x0F0D0D12),
                      blurRadius: 2,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
                child: Text('Join Now',
                    style: t(16, FontWeight.w600, Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}