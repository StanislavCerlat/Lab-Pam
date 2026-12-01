import '../entities/feed.dart';
import '../repositories/fitness_repository.dart';

/// Caz de utilizare: "obține feed-ul pentru Home".
class GetFeed {
  final FitnessRepository _repository;
  const GetFeed(this._repository);

  Future<Feed> call() => _repository.getFeed();
}
