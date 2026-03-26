class AppBootstrapState {
  const AppBootstrapState({
    required this.isConfigured,
    required this.userId,
    required this.onboardingComplete,
  });

  final bool isConfigured;
  final String? userId;
  final bool onboardingComplete;
}
