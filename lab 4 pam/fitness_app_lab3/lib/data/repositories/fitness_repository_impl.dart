import '../../core/error/exceptions.dart';
import '../../domain/entities/feed.dart';
import '../../domain/entities/gym_details.dart';
import '../../domain/failures/failure.dart';
import '../../domain/repositories/fitness_repository.dart';
import '../datasources/fitness_remote_data_source.dart';

/// Implementează contractul din Domain folosind sursa de date HTTP.
/// Transformă excepțiile tehnice (Data) în Failure-uri (Domain).
class FitnessRepositoryImpl implements FitnessRepository {
  FitnessRepositoryImpl(this._remote);

  final FitnessRemoteDataSource _remote;

  @override
  Future<Feed> getFeed() => _guard(_remote.getFeed);

  @override
  Future<GymDetails> getGymDetails() => _guard(_remote.getGymDetails);

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on ServerException catch (e) {
      throw ServerFailure(e.statusCode);
    } on NetworkException {
      throw const NetworkFailure();
    } on FormatException {
      // JSON invalid
      throw const ParsingFailure();
    } on TypeError {
      // un câmp lipsește sau are alt tip decât cel așteptat
      throw const ParsingFailure();
    }
  }
}
