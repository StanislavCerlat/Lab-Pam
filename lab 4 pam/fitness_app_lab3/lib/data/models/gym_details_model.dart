import '../../domain/entities/gym_details.dart';

class AmenityModel extends Amenity {
  const AmenityModel({required super.id, required super.name});

  factory AmenityModel.fromJson(Map<String, dynamic> json) {
    return AmenityModel(
      id: json['id'] as String,
      name: json['name'] as String,
    );
  }
}

class GymDetailsModel extends GymDetails {
  const GymDetailsModel({
    required super.id,
    required super.name,
    required super.location,
    required super.heroImageUrl,
    required super.rating,
    required super.reviewCount,
    required super.description,
    required super.descriptionExpanded,
    required super.amenities,
    required super.priceLabel,
    required super.reserveLabel,
    required super.reserveEnabled,
  });

  /// Construiește obiectul din răspunsul JSON al endpoint-ului /feed/details.
  factory GymDetailsModel.fromJson(Map<String, dynamic> json) {
    final gym = json['gym'] as Map<String, dynamic>;
    final actions = json['actions'] as Map<String, dynamic>;
    final pricing = gym['pricing'] as Map<String, dynamic>;
    final reserve = actions['reserve'] as Map<String, dynamic>;

    return GymDetailsModel(
      id: gym['id'] as String,
      name: gym['name'] as String,
      location: gym['location'] as String,
      heroImageUrl: gym['heroImageUrl'] as String,
      rating: (gym['rating'] as num).toDouble(),
      reviewCount: gym['reviewCount'] as int,
      description: gym['description'] as String,
      descriptionExpanded: gym['descriptionExpanded'] as bool? ?? false,
      amenities: (gym['amenities'] as List)
          .map((a) => AmenityModel.fromJson(a as Map<String, dynamic>))
          .toList(),
      priceLabel: pricing['formatted'] as String,
      reserveLabel: reserve['label'] as String,
      reserveEnabled: reserve['enabled'] as bool? ?? true,
    );
  }
}
