import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme.dart';
import '../../domain/entities/feed.dart';
import '../cubit/feed_cubit.dart';
import '../../domain/usecases/get_gym_details.dart';
import '../cubit/details_cubit.dart';
import '../cubit/feed_state.dart';
import '../widgets/featured_card.dart';
import '../widgets/filter_chip_box.dart';
import '../widgets/program_card.dart';
import '../widgets/state_views.dart';
import 'detail_screen.dart';

void _openDetail(BuildContext context) {
  // Use case-ul este injectat în main.dart și citit din arborele de widget-uri.
  final getGymDetails = context.read<GetGymDetails>();

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => BlocProvider(
        // Pagina de detalii își cere singură datele de la API.
        create: (_) => DetailsCubit(getGymDetails)..load(),
        child: const DetailScreen(),
      ),
    ),
  );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(child: _Body()),
    );
  }
}

/// Alege ce se afișează după stare: Loading / Error / Empty / Success.
class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeedCubit, FeedState>(
      builder: (context, state) {
        final cubit = context.read<FeedCubit>();

        switch (state.status) {
          case LoadStatus.loading:
            return const LoadingView();

          case LoadStatus.error:
            return ErrorView(
              message: state.error ?? 'Unknown error',
              onRetry: cubit.load,
            );

          case LoadStatus.success:
            final data = state.feed!;
            final programs = state.visiblePrograms;

            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: _TopSection(data: data, state: state),
                ),
                if (programs.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyView(onReset: cubit.resetFilters),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                    sliver: SliverGrid(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 155.5 / 184,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final program = programs[index];
                          return ProgramCard(
                            program: program,
                            isFavorite: state.favorites.contains(program.id),
                            onFavorite: () => cubit.toggleFavorite(program.id),
                            onTap: () => _openDetail(context),
                          );
                        },
                        childCount: programs.length,
                      ),
                    ),
                  ),
              ],
            );
        }
      },
    );
  }
}

/// Partea de sus a paginii: header, provocare, planuri, titlu, căutare, filtre.
class _TopSection extends StatelessWidget {
  final Feed data;
  final FeedState state;

  const _TopSection({required this.data, required this.state});

  @override
  Widget build(BuildContext context) {
    const side = EdgeInsets.symmetric(horizontal: 24);
    final cubit = context.read<FeedCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        Padding(padding: side, child: _Header(info: data.header)),
        const SizedBox(height: 29),
        Padding(
          padding: side,
          child: _ChallengeCard(challenge: data.challenge),
        ),
        const SizedBox(height: 24),
        const Padding(padding: side, child: _SectionTitle('Featured Plan')),
        const SizedBox(height: 16),
        SizedBox(
          height: 144,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: side,
            itemCount: data.featuredPlans.length,
            separatorBuilder: (context, index) => const SizedBox(width: 16),
            itemBuilder: (context, index) => FeaturedCard(
              plan: data.featuredPlans[index],
              onTap: () => _openDetail(context),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Padding(
          padding: side,
          child: _SectionTitle(
            'Workout Programs',
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                PopupMenuButton<SortOption>(
                  tooltip: 'Sort',
                  initialValue: state.sort,
                  onSelected: cubit.setSort,
                  itemBuilder: (context) => SortOption.values
                      .map((o) => PopupMenuItem<SortOption>(
                            value: o,
                            child: Text(o.label),
                          ))
                      .toList(),
                  child: const _CircleIcon(icon: Icons.sort_rounded),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: cubit.toggleOnlyFavorites,
                  child: _CircleIcon(
                    icon: state.onlyFavorites
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: state.onlyFavorites ? C.error : C.g900,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Padding(padding: side, child: _SearchField()),
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: side,
          child: Row(
            children: [
              for (final filter in data.filters)
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: GestureDetector(
                    onTap: () => cubit.setFilter(filter.id),
                    child: FilterChipBox(
                      label: filter.name,
                      selected: filter.id == state.filterId,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  final HeaderInfo info;
  const _Header({required this.info});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(info.date, style: t(14, FontWeight.w400, C.g400)),
            const SizedBox(height: 4),
            Text(info.greeting,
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
              if (info.hasUnread)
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
  final Challenge challenge;
  const _ChallengeCard({required this.challenge});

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
              Text(challenge.title, style: t(14, FontWeight.w400, C.g300)),
              const SizedBox(height: 4),
              Text(challenge.activity,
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
                SizedBox.expand(
                  child: CircularProgressIndicator(
                    value: challenge.progress,
                    strokeWidth: 4,
                    backgroundColor: C.g700,
                    color: C.primary,
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Text('${challenge.completed}/${challenge.total}',
                    style: t(12, FontWeight.w500, Colors.white)),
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
  final Widget? trailing;

  const _SectionTitle(this.title, {this.trailing});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(title, style: t(18, FontWeight.w600, C.g900)),
        trailing ??
            Text('See All', style: t(14, FontWeight.w600, C.primary)),
      ],
    );
  }
}

class _CircleIcon extends StatelessWidget {
  final IconData icon;
  final Color color;

  const _CircleIcon({required this.icon, this.color = C.g900});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: C.g100),
      ),
      child: Icon(icon, size: 20, color: color),
    );
  }
}

/// Câmpul de căutare; se golește singur la "Reset filters".
class _SearchField extends StatefulWidget {
  const _SearchField();

  @override
  State<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<_SearchField> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: color),
      );

  @override
  Widget build(BuildContext context) {
    return BlocListener<FeedCubit, FeedState>(
      listenWhen: (p, c) => p.query != c.query,
      listener: (context, state) {
        if (state.query.isEmpty && _controller.text.isNotEmpty) {
          _controller.clear();
        }
      },
      child: TextField(
        controller: _controller,
        onChanged: context.read<FeedCubit>().search,
        style: t(14, FontWeight.w400, C.g900),
        decoration: InputDecoration(
          hintText: 'Search workouts...',
          hintStyle: t(14, FontWeight.w400, C.g400),
          prefixIcon: const Icon(Icons.search, color: C.g400),
          filled: true,
          fillColor: C.g25,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
          border: _border(C.g100),
          enabledBorder: _border(C.g100),
          focusedBorder: _border(C.primary),
        ),
      ),
    );
  }
}
