import '../../domain/entities/feed.dart';

/// Modelele din Data: extind entitățile din Domain și știu să se
/// construiască din JSON (deserializare). Domain nu știe nimic de JSON.

class HeaderInfoModel extends HeaderInfo {
  const HeaderInfoModel({
    required super.date,
    required super.greeting,
    required super.hasUnread,
  });

  factory HeaderInfoModel.fromJson(Map<String, dynamic> json) {
    final notification = json['notification'] as Map<String, dynamic>;
    return HeaderInfoModel(
      date: json['date'] as String,
      greeting: json['greeting'] as String,
      hasUnread: notification['hasUnread'] as bool? ?? false,
    );
  }
}

class ChallengeModel extends Challenge {
  const ChallengeModel({
    required super.title,
    required super.activity,
    required super.completed,
    required super.total,
    required super.progress,
  });

  factory ChallengeModel.fromJson(Map<String, dynamic> json) {
    return ChallengeModel(
      title: json['title'] as String,
      activity: json['activity'] as String,
      completed: json['completed'] as int,
      total: json['total'] as int,
      progress: (json['progress'] as num).toDouble(),
    );
  }
}

class FeaturedPlanModel extends FeaturedPlan {
  const FeaturedPlanModel({
    required super.id,
    required super.title,
    required super.duration,
    required super.frequency,
    required super.actionLabel,
    required super.imageUrl,
  });

  factory FeaturedPlanModel.fromJson(Map<String, dynamic> json) {
    return FeaturedPlanModel(
      id: json['id'] as String,
      title: json['title'] as String,
      duration: json['duration'] as String,
      frequency: json['frequency'] as String,
      actionLabel: json['actionLabel'] as String,
      imageUrl: json['imageUrl'] as String,
    );
  }
}

class FilterOptionModel extends FilterOption {
  const FilterOptionModel({
    required super.id,
    required super.name,
    required super.selected,
  });

  factory FilterOptionModel.fromJson(Map<String, dynamic> json) {
    return FilterOptionModel(
      id: json['id'] as String,
      name: json['name'] as String,
      selected: json['selected'] as bool? ?? false,
    );
  }
}

class ProgramModel extends Program {
  const ProgramModel({
    required super.id,
    required super.title,
    required super.category,
    required super.calories,
    required super.minutes,
    required super.isPro,
    required super.imageUrl,
  });

  factory ProgramModel.fromJson(
    Map<String, dynamic> json, {
    required String category,
  }) {
    return ProgramModel(
      id: json['id'] as String,
      title: json['title'] as String,
      category: category,
      calories: json['calories'] as int,
      minutes: json['durationMinutes'] as int,
      isPro: json['isPro'] as bool? ?? false,
      imageUrl: json['imageUrl'] as String,
    );
  }
}

class FeedModel extends Feed {
  const FeedModel({
    required super.header,
    required super.challenge,
    required super.featuredPlans,
    required super.filters,
    required super.programs,
  });

  /// Construiește tot feed-ul din răspunsul JSON al endpoint-ului /feed.
  factory FeedModel.fromJson(Map<String, dynamic> json) {
    final programsJson = json['workoutPrograms'] as Map<String, dynamic>;

    final filters = (programsJson['filters'] as List)
        .map((f) => FilterOptionModel.fromJson(f as Map<String, dynamic>))
        .toList();

    final programs = (programsJson['items'] as List).map((item) {
      final map = item as Map<String, dynamic>;
      return ProgramModel.fromJson(map, category: _categoryFor(map, filters));
    }).toList();

    return FeedModel(
      header: HeaderInfoModel.fromJson(json['header'] as Map<String, dynamic>),
      challenge: ChallengeModel.fromJson(
        json['todaysChallenge'] as Map<String, dynamic>,
      ),
      featuredPlans: (json['featuredPlans'] as List)
          .map((p) => FeaturedPlanModel.fromJson(p as Map<String, dynamic>))
          .toList(),
      filters: filters,
      programs: programs,
    );
  }

  /// API-ul nu trimite un câmp "category", deci o deducem din titlu
  /// (ex. "Cardio Training" -> "cardio"). Dacă nu se potrivește: "other".
  static String _categoryFor(
    Map<String, dynamic> item,
    List<FilterOption> filters,
  ) {
    final explicit = item['category'] as String?;
    if (explicit != null) return explicit;

    final title = (item['title'] as String).toLowerCase();
    for (final filter in filters) {
      if (filter.id != 'all' && title.contains(filter.id)) {
        return filter.id;
      }
    }
    return 'other';
  }
}
