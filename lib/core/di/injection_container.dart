import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:travel_booking_app/core/network/interceptors/api_interceptors.dart';
import 'package:travel_booking_app/features/destinations/data/datasources/destination_local_data_source.dart';
import 'package:travel_booking_app/features/destinations/data/repositories/destination_repository_impl.dart';
import 'package:travel_booking_app/features/destinations/domain/repositories/destination_repositories.dart';
import 'package:travel_booking_app/features/destinations/domain/usecase/get_attraction.dart';
import 'package:travel_booking_app/features/destinations/presentaion/manager/cubit/cubit/destination_cubit.dart';
import 'package:travel_booking_app/features/destinations/presentaion/manager/cubit/cubit/destinations_list_cubit.dart';
import 'package:travel_booking_app/features/hotels/data/datasources/booking_local_data_source.dart';
import 'package:travel_booking_app/features/hotels/data/datasources/hotel_remote_data_source.dart';
import 'package:travel_booking_app/features/hotels/data/repositories/hotel_repository_impl.dart';
import 'package:travel_booking_app/features/hotels/domain/repositories/hotel_repository.dart';
import 'package:travel_booking_app/features/hotels/domain/usecases/create_booking_usecase.dart';
import 'package:travel_booking_app/features/hotels/domain/usecases/get_hotels_usecase.dart';
import 'package:travel_booking_app/features/hotels/presentation/manager/hotels_cubit.dart';
import 'package:travel_booking_app/features/onboarding/data/datasources/onboarding_local_data_source.dart';
import 'package:travel_booking_app/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:travel_booking_app/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:travel_booking_app/features/onboarding/presentation/manager/onboarding_cubit.dart';

import '../network/api/api_consumer.dart';
import '../network/api/dio_consumer.dart';

import '../network/network_config.dart';

import '../../features/destinations/data/datasources/destination_remote_data_source.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  await Hive.initFlutter();
  final bookingsBox = await Hive.openBox<Map>('hotel_bookings');
  sl.registerSingleton<Box<Map>>(bookingsBox);

  final onboardingBox = await Hive.openBox<bool>('onboarding');
  sl.registerSingleton<Box<bool>>(onboardingBox);

  // Dio configuration
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: NetworkConfig.baseUrl,
        connectTimeout: NetworkConfig.connectTimeout,
        receiveTimeout: NetworkConfig.receiveTimeout,
        sendTimeout: NetworkConfig.sendTimeout,
        headers: NetworkConfig.defaultHeaders,
        responseType: ResponseType.json,
      ),
    );

    dio.interceptors.add(ApiInterceptors());

    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseHeader: false,
          responseBody: true,
          error: true,
          compact: true,
          maxWidth: 100,
        ),
      );
    }

    return dio;
  });

  // API Consumer
  sl.registerLazySingleton<ApiConsumer>(() => DioConsumer(dio: sl<Dio>()));

  // Destinations Feature

  sl.registerLazySingleton<DestinationRemoteDataSource>(
    () => DestinationRemoteDataSource(apiConsumer: sl<ApiConsumer>()),
  );

  sl.registerLazySingleton<DestinationRepositories>(
    () => Destinationrepositoryimpl(
      dataSource: sl<DestinationRemoteDataSource>(),
    ),
  );

  sl.registerLazySingleton<GetAttractionUseCase>(
    () => GetAttractionUseCase(sl<DestinationRepositories>()),
  );
  sl.registerFactory<DestinationCubit>(
    () => DestinationCubit(getAttractionsUseCase: sl<GetAttractionUseCase>()),
  );
  sl.registerLazySingleton<DestinationLocalDataSource>(
    () => DestinationLocalDataSource(),
  );

  sl.registerFactory<DestinationsListCubit>(
    () => DestinationsListCubit(
      destinationLocalDataSource: sl<DestinationLocalDataSource>(),
    ),
  );

  sl.registerLazySingleton<HotelRemoteDataSource>(
    () => HotelRemoteDataSource(apiConsumer: sl<ApiConsumer>()),
  );
  sl.registerLazySingleton<BookingLocalDataSource>(
    () => BookingLocalDataSource(bookingsBox: sl<Box<Map>>()),
  );
  sl.registerLazySingleton<HotelRepository>(
    () => HotelRepositoryImpl(
      remoteDataSource: sl<HotelRemoteDataSource>(),
      bookingLocalDataSource: sl<BookingLocalDataSource>(),
    ),
  );
  sl.registerLazySingleton<GetHotelsUseCase>(
    () => GetHotelsUseCase(sl<HotelRepository>()),
  );
  sl.registerLazySingleton<CreateBookingUseCase>(
    () => CreateBookingUseCase(sl<HotelRepository>()),
  );
  sl.registerFactory<HotelsCubit>(
    () => HotelsCubit(getHotelsUseCase: sl<GetHotelsUseCase>()),
  );

  // Onboarding Feature
  sl.registerLazySingleton<OnboardingLocalDataSource>(
    () => OnboardingLocalDataSourceImpl(onboardingBox: sl<Box<bool>>()),
  );
  sl.registerLazySingleton<OnboardingRepository>(
    () => OnboardingRepositoryImpl(localDataSource: sl<OnboardingLocalDataSource>()),
  );
  sl.registerLazySingleton<OnboardingCubit>(
    () => OnboardingCubit(repository: sl<OnboardingRepository>()),
  );
}

