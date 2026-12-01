import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/failures/failure.dart';
import '../../domain/usecases/get_feed.dart';
import 'feed_state.dart';

/// Legătura dintre UI (Home) și Domain: cere datele prin use case.
class FeedCubit extends Cubit<FeedState> {
  FeedCubit(this._getFeed) : super(const FeedState());

  final GetFeed _getFeed;

  /// Cere datele de la API: Loading -> Success sau Error.
  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    try {
      final feed = await _getFeed();
      if (isClosed) return;

      // Filtrul marcat "selected": true de server devine filtrul inițial.
      final selected = feed.filters.where((f) => f.selected).toList();

      emit(state.copyWith(
        status: LoadStatus.success,
        feed: feed,
        filterId: selected.isEmpty ? 'all' : selected.first.id,
      ));
    } on Failure catch (failure) {
      if (isClosed) return;
      emit(state.copyWith(status: LoadStatus.error, error: failure.message));
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(
        status: LoadStatus.error,
        error: 'Something unexpected happened.',
      ));
    }
  }

  void search(String query) => emit(state.copyWith(query: query));

  void setFilter(String filterId) =>
      emit(state.copyWith(filterId: filterId));

  void setSort(SortOption sort) => emit(state.copyWith(sort: sort));

  void toggleOnlyFavorites() =>
      emit(state.copyWith(onlyFavorites: !state.onlyFavorites));

  /// Adaugă sau scoate un program din favorite.
  void toggleFavorite(String id) {
    final favorites = {...state.favorites};
    if (!favorites.remove(id)) {
      favorites.add(id);
    }
    emit(state.copyWith(favorites: favorites));
  }

  /// Șterge căutarea și filtrele (folosit din ecranul "Empty").
  void resetFilters() {
    emit(state.copyWith(
      query: '',
      filterId: 'all',
      onlyFavorites: false,
    ));
  }
}
