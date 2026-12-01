class Amenity {
  final String id;
  final String name;

  const Amenity({required this.id, required this.name});
}

/// Tot ce vine de la endpoint-ul /feed/details.
class GymDetails {
  final String id;
  final String name;
  final String location;
  final String heroImageUrl;
  final double rating;
  final int reviewCount;
  final String description;
  final bool descriptionExpanded;
  final List<Amenity> amenities;
  final String priceLabel;
  final String reserveLabel;
  final bool reserveEnabled;

  const GymDetails({
    required this.id,
    required this.name,
    required this.location,
    required this.heroImageUrl,
    required this.rating,
    required this.reviewCount,
    required this.description,
    required this.descriptionExpanded,
    required this.amenities,
    required this.priceLabel,
    required this.reserveLabel,
    required this.reserveEnabled,
  });
}
