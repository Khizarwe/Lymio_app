import 'package:dio/dio.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/services/secure_storage_service.dart';
import '../../domain/entities/auth_tokens.dart';
import '../../domain/repositories/auth_repository.dart';

/// Data-layer implementation of [AuthRepository].
///
/// Uses [Dio] for HTTP calls and [SecureStorageService] to persist tokens.
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._storage) {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: const Duration(
          seconds: AppConstants.connectTimeoutSeconds,
        ),
        receiveTimeout: const Duration(
          seconds: AppConstants.receiveTimeoutSeconds,
        ),
        headers: {'Content-Type': 'application/json'},
      ),
    );
    _dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        error: true,
      ),
    );
  }

  final SecureStorageService _storage;
  late final Dio _dio;

  // ── AuthRepository ─────────────────────────────────────────────────────────

  @override
  Future<bool> isAuthenticated() async {
    final token = await _storage.read(StorageKeys.accessToken);
    return token != null && token.isNotEmpty;
  }

  @override
  Future<AuthTokens> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        AppConstants.loginEndpoint,
        data: {'email': email, 'password': password},
      );
      return AuthTokens.fromJson(response.data!);
    } on DioException catch (e) {
      throw _mapDioError(e);
    }
  }

  @override
  Future<AuthTokens> signup({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        AppConstants.registerEndpoint,
        data: {
          'email': email,
          'password': password,
          'firstName': firstName,
          'lastName': lastName,
        },
      );
      return AuthTokens.fromJson(response.data!);
    } on DioException catch (e) {
      throw _mapDioError(e);
    }
  }

  @override
  Future<AuthTokens> refreshTokens() async {
    final currentRefreshToken = await _storage.read(StorageKeys.refreshToken);

    if (currentRefreshToken == null) {
      throw const RefreshTokenException('No refresh token found');
    }

    try {
      final response = await _dio.post<Map<String, dynamic>>(
        AppConstants.refreshEndpoint,
        data: {'refreshToken': currentRefreshToken},
      );

      // Refresh endpoint returns same shape as login/register
      return AuthTokens.fromJson(response.data!);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw const RefreshTokenException(
          'Session expired. Please log in again.',
        );
      }
      throw _mapDioError(e);
    }
  }

  @override
  Future<void> saveTokens(AuthTokens tokens) async {
    await _storage.write(StorageKeys.accessToken, tokens.accessToken);
    await _storage.write(StorageKeys.refreshToken, tokens.refreshToken);
    // Persist user display name
    await _storage.write(StorageKeys.userFirstName, tokens.user.firstName);
    await _storage.write(StorageKeys.userLastName, tokens.user.lastName);
  }

  @override
  Future<AuthTokens?> getTokens() async {
    final access = await _storage.read(StorageKeys.accessToken);
    final refresh = await _storage.read(StorageKeys.refreshToken);

    if (access == null || refresh == null) return null;

    // We can't reconstruct user/expiresIn from storage alone here;
    // return minimal tokens adequate for refresh flow checks.
    return null; // Caller should use isAuthenticated() + refreshTokens()
  }

  @override
  Future<void> clearTokens() async {
    await _storage.delete(StorageKeys.accessToken);
    await _storage.delete(StorageKeys.refreshToken);
    await _storage.delete(StorageKeys.userFirstName);
    await _storage.delete(StorageKeys.userLastName);
  }

  @override
  Future<String?> getUserFirstName() async {
    return _storage.read(StorageKeys.userFirstName);
  }

  @override
  Future<bool> isOnboardingCompleted() async {
    final value = await _storage.read(StorageKeys.onboardingCompleted);
    return value == 'true';
  }

  @override
  Future<void> setOnboardingCompleted(bool value) async {
    await _storage.write(StorageKeys.onboardingCompleted, value.toString());
  }

  // ── Error mapping ─────────────────────────────────────────────────────────

  AppException _mapDioError(DioException e) {
    final statusCode = e.response?.statusCode;
    var serverMessage = 'Unexpected error';
    if (e.response?.data is Map) {
      final msg = (e.response!.data as Map)['message'];
      if (msg is List) {
        serverMessage = msg.join('\n');
      } else if (msg is String) {
        serverMessage = msg;
      }
    }

    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return const _AuthException('Connection timed out. Please try again.');
    }

    return switch (statusCode) {
      400 => _AuthException(serverMessage),
      401 => _AuthException(serverMessage),
      409 => _AuthException(serverMessage),
      422 => _AuthException(serverMessage),
      500 ||
      null => const _AuthException('Server error. Please try again later.'),
      _ => _AuthException('$serverMessage ($statusCode)'),
    };
  }
}

// ---------------------------------------------------------------------------
// Exceptions
// ---------------------------------------------------------------------------

final class _AuthException extends AppException {
  const _AuthException(super.message);
}

final class RefreshTokenException extends AppException {
  const RefreshTokenException(super.message);
}
