/// Entitățile din Domain: clase simple, fără Flutter și fără JSON.

class HeaderInfo {
  final String date;
  final String greeting;
  final bool hasUnread;

  const HeaderInfo({
    required this.date,
    required this.greeting,
    required this.hasUnread,
  });
}

class Challenge {
  final String title;
  final String activity;
  final int completed;
  final int total;
  final double progress;

  const Challenge({
    required this.title,
    required this.activity,
    required this.completed,
    required this.total,
    required this.progress,
  });
}

class FeaturedPlan {
  final String id;
  final String title;
  final String duration;
  final String frequency;
  final String actionLabel;
  final String imageUrl;

  const FeaturedPlan({
    required this.id,
    required this.title,
    required this.duration,
    required this.frequency,
    required this.actionLabel,
    required this.imageUrl,
  });
}

class FilterOption {
  final String id;
  final String name;
  final bool selected;

  const FilterOption({
    required this.id,
    required this.name,
    required this.selected,
  });
}

class Program {
  final String id;
  final String title;

  /// id-ul unui filtru (yoga, cardio...) sau "other".
  final String category;
  final int calories;
  final int minutes;
  final bool isPro;
  final String imageUrl;

  const Program({
    required this.id,
    required this.title,
    required this.category,
    required this.calories,
    required this.minutes,
    required this.isPro,
    required this.imageUrl,
  });
}

/// Tot ce vine de la endpoint-ul /feed.
class Feed {
  final HeaderInfo header;
  final Challenge challenge;
  final List<FeaturedPlan> featuredPlans;
  final List<FilterOption> filters;
  final List<Program> programs;

  const Feed({
    required this.header,
    required this.challenge,
    required this.featuredPlans,
    required this.filters,
    required this.programs,
  });
}
