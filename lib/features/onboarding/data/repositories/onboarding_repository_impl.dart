import 'package:travel_booking_app/features/onboarding/data/datasources/onboarding_local_data_source.dart';
import 'package:travel_booking_app/features/onboarding/domain/repositories/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingLocalDataSource localDataSource;

  OnboardingRepositoryImpl({required this.localDataSource});

  @override
  Future<void> cacheOnboardingSelection() async {
    await localDataSource.cacheOnboardingSelection();
  }

  @override
  bool isOnboardingCached() {
    return localDataSource.isOnboardingCached();
  }
}
