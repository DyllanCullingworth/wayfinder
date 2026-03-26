class UserHistorySnapshot {
  const UserHistorySnapshot({
    this.recentDailyTeachingIds = const {},
    this.recentGuideTeachingIds = const {},
    this.recentViewedTeachingIds = const {},
    this.savedTeachingIds = const {},
    this.favoriteThemes = const {},
    this.favoriteTraditions = const {},
    this.recentSourceIds = const {},
  });

  final Set<String> recentDailyTeachingIds;
  final Set<String> recentGuideTeachingIds;
  final Set<String> recentViewedTeachingIds;
  final Set<String> savedTeachingIds;
  final Set<String> favoriteThemes;
  final Set<String> favoriteTraditions;
  final Set<String> recentSourceIds;
}
