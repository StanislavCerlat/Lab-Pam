import '../entities/gym_details.dart';
import '../repositories/fitness_repository.dart';

/// Caz de utilizare: "obține detaliile sălii".
class GetGymDetails {
  final FitnessRepository _repository;
  const GetGymDetails(this._repository);

  Future<GymDetails> call() => _repository.getGymDetails();
}
