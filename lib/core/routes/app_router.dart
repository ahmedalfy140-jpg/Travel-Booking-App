import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:travel_booking_app/core/di/injection_container.dart';
import 'package:travel_booking_app/features/destinations/presentaion/views/destinations_view.dart';
import 'package:travel_booking_app/features/onboarding/presentation/manager/onboarding_cubit.dart';
import 'package:travel_booking_app/features/onboarding/presentation/views/onboarding_view.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) {
          final isOnboardingCompleted = sl<OnboardingCubit>().isOnboardingCompleted();
          if (isOnboardingCompleted) {
            return const DestinationsView();
          } else {
            return BlocProvider.value(
              value: sl<OnboardingCubit>(),
              child: const OnboardingView(),
            );
          }
        },
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => BlocProvider.value(
          value: sl<OnboardingCubit>(),
          child: const OnboardingView(),
        ),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const DestinationsView(),
      ),
    ],
  );
}
