import '../../domain/entities/feed.dart';

/// Starea încărcării datelor. Empty se deduce din lista filtrată (vezi UI).
enum LoadStatus { loading, success, error }

enum SortOption { none, titleAz, caloriesDesc, durationAsc }

extension SortOptionLabel on SortOption {
  String get label => switch (this) {
        SortOption.none => 'Default',
        SortOption.titleAz => 'Name (A-Z)',
        SortOption.caloriesDesc => 'Calories (high to low)',
        SortOption.durationAsc => 'Duration (short to long)',
      };
}

/// Tot ce "știe" ecranul Home la un moment dat.
class FeedState {
  final LoadStatus status;
  final Feed? feed;
  final String query;
  final String filterId;
  final SortOption sort;
  final Set<String> favorites;
  final bool onlyFavorites;
  final String? error;

  const FeedState({
    this.status = LoadStatus.loading,
    this.feed,
    this.query = '',
    this.filterId = 'all',
    this.sort = SortOption.none,
    this.favorites = const {},
    this.onlyFavorites = false,
    this.error,
  });

  /// Creează o copie cu câteva câmpuri schimbate (starea nu se modifică pe loc).
  FeedState copyWith({
    LoadStatus? status,
    Feed? feed,
    String? query,
    String? filterId,
    SortOption? sort,
    Set<String>? favorites,
    bool? onlyFavorites,
    String? error,
  }) {
    return FeedState(
      status: status ?? this.status,
      feed: feed ?? this.feed,
      query: query ?? this.query,
      filterId: filterId ?? this.filterId,
      sort: sort ?? this.sort,
      favorites: favorites ?? this.favorites,
      onlyFavorites: onlyFavorites ?? this.onlyFavorites,
      error: error,
    );
  }

  /// Lista afișată: căutare + filtrare + favorite + sortare.
  List<Program> get visiblePrograms {
    final programs = feed?.programs ?? const <Program>[];
    final q = query.trim().toLowerCase();

    final list = programs.where((p) {
      final matchesQuery = q.isEmpty || p.title.toLowerCase().contains(q);
      final matchesFilter = filterId == 'all' || p.category == filterId;
      final matchesFavorite = !onlyFavorites || favorites.contains(p.id);
      return matchesQuery && matchesFilter && matchesFavorite;
    }).toList();

    switch (sort) {
      case SortOption.none:
        break;
      case SortOption.titleAz:
        list.sort((a, b) => a.title.compareTo(b.title));
      case SortOption.caloriesDesc:
        list.sort((a, b) => b.calories.compareTo(a.calories));
      case SortOption.durationAsc:
        list.sort((a, b) => a.minutes.compareTo(b.minutes));
    }
    return list;
  }
}
