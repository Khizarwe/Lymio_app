import 'package:get_it/get_it.dart';

import '../../core/services/app_navigator.dart';
import '../../core/services/secure_storage_service.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/data/services/secure_storage_service_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/check_auth_use_case.dart';
import '../../features/auth/domain/usecases/login_use_case.dart';
import '../../features/auth/domain/usecases/refresh_tokens_use_case.dart';
import '../../features/auth/domain/usecases/signup_use_case.dart';
import '../../features/auth/presentation/controllers/auth_controller.dart';

/// Global service locator. All dependencies are registered here.
final GetIt sl = GetIt.instance;

Future<void> initializeDependencyInjection() async {
  // ── Navigation ─────────────────────────────────────────────────────────────
  // Singleton: the same GlobalKey must be shared across the whole app.
  sl.registerLazySingleton<AppNavigator>(() => AppNavigator());

  // ── Core services ──────────────────────────────────────────────────────────
  sl.registerLazySingleton<SecureStorageService>(
    () => SecureStorageServiceImpl(),
  );

  // ── Auth — data ────────────────────────────────────────────────────────────
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<SecureStorageService>()),
  );

  // ── Auth — domain ──────────────────────────────────────────────────────────
  sl.registerLazySingleton<CheckAuthUseCase>(
    () => CheckAuthUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<SignupUseCase>(
    () => SignupUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<RefreshTokensUseCase>(
    () => RefreshTokensUseCase(sl<AuthRepository>()),
  );

  // ── Auth — presentation ────────────────────────────────────────────────────
  // Factory: a fresh controller (and a fresh ChangeNotifier) for every screen
  // instance so there is no stale-state leak across navigation events.
  sl.registerFactory<AuthController>(
    () => AuthController(
      loginUseCase: sl<LoginUseCase>(),
      signupUseCase: sl<SignupUseCase>(),
      refreshTokensUseCase: sl<RefreshTokensUseCase>(),
      authRepository: sl<AuthRepository>(),
    ),
  );

  // ── Future features (uncomment as implemented) ─────────────────────────────
  // sl.registerLazySingleton<ScanRepository>(() => ScanRepositoryImpl(sl()));
  // sl.registerLazySingleton<StartScanUseCase>(() => StartScanUseCase(sl()));
}
