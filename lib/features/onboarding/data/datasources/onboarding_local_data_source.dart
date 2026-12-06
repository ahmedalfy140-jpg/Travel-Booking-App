import 'package:hive_ce/hive.dart';

abstract class OnboardingLocalDataSource {
  Future<void> cacheOnboardingSelection();
  bool isOnboardingCached();
}

class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  final Box<bool> onboardingBox;

  OnboardingLocalDataSourceImpl({required this.onboardingBox});

  static const String _kOnboardingKey = 'onboarding_completed';

  @override
  Future<void> cacheOnboardingSelection() async {
    await onboardingBox.put(_kOnboardingKey, true);
  }

  @override
  bool isOnboardingCached() {
    return onboardingBox.get(_kOnboardingKey, defaultValue: false) ?? false;
  }
}
