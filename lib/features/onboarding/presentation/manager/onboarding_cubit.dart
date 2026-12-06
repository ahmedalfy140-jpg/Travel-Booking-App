import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_booking_app/features/onboarding/domain/repositories/onboarding_repository.dart';

enum OnboardingStatus { initial, completed }

class OnboardingCubit extends Cubit<OnboardingStatus> {
  final OnboardingRepository repository;

  OnboardingCubit({required this.repository}) : super(OnboardingStatus.initial);

  void completeOnboarding() async {
    await repository.cacheOnboardingSelection();
    emit(OnboardingStatus.completed);
  }

  bool isOnboardingCompleted() {
    return repository.isOnboardingCached();
  }
}
