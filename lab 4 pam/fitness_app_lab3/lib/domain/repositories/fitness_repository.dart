import '../entities/feed.dart';
import '../entities/gym_details.dart';

/// Contractul din Domain: ce date poate oferi aplicația.
/// Implementarea (HTTP) e în stratul Data; Domain nu știe de ea.
abstract class FitnessRepository {
  Future<Feed> getFeed();
  Future<GymDetails> getGymDetails();
}
