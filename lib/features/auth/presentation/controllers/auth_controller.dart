import 'package:flutter/foundation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/utils/app_strings.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/login_use_case.dart';
import '../../domain/usecases/refresh_tokens_use_case.dart';
import '../../domain/usecases/signup_use_case.dart';
import 'auth_state.dart';

export 'auth_state.dart';

/// Presentation-layer controller for all authentication flows.
///
/// Extends [ChangeNotifier] so the UI can react via [ListenableBuilder]
/// without any additional state-management packages.
///
/// Lifecycle (login or signup)
/// ---------------------------
/// 1. UI calls [login] or [signup] with credentials.
/// 2. Controller emits [AuthLoading].
/// 3. On success → saves token → emits [AuthSuccess].
/// 4. On failure → emits [AuthError] with a user-facing message.
/// 5. UI reads [state] and calls [reset] to return to [AuthIdle].
class AuthController extends ChangeNotifier {
  AuthController({
    required LoginUseCase loginUseCase,
    required SignupUseCase signupUseCase,
    required RefreshTokensUseCase refreshTokensUseCase,
    required AuthRepository authRepository,
  }) : _loginUseCase = loginUseCase,
       _signupUseCase = signupUseCase,
       _refreshTokensUseCase = refreshTokensUseCase,
       _authRepository = authRepository;

  final LoginUseCase _loginUseCase;
  final SignupUseCase _signupUseCase;
  final RefreshTokensUseCase _refreshTokensUseCase;
  final AuthRepository _authRepository;

  AuthState _state = const AuthIdle();

  /// Current state of the last authentication operation.
  AuthState get state => _state;

  bool get isLoading => _state is AuthLoading;

  // ── Public actions ─────────────────────────────────────────────────────────

  /// Attempts to authenticate the user with [email] and [password].
  ///
  /// Emits [AuthLoading] → [AuthSuccess] or [AuthError].
  Future<void> login({required String email, required String password}) async {
    _emit(const AuthLoading());

    try {
      final tokens = await _loginUseCase(email: email, password: password);
      await _authRepository.saveTokens(tokens);
      _emit(const AuthSuccess());
    } on AppException catch (e) {
      _emit(AuthError(e.message));
    } catch (_) {
      _emit(const AuthError(AppStrings.errorGeneric));
    }
  }

  /// Registers a new account with the supplied profile details.
  Future<void> signup({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    _emit(const AuthLoading());

    try {
      final tokens = await _signupUseCase(
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: password,
      );
      await _authRepository.saveTokens(tokens);
      _emit(const AuthSuccess());
    } on AppException catch (e) {
      _emit(AuthError(e.message));
    } catch (_) {
      _emit(const AuthError(AppStrings.errorGeneric));
    }
  }

  /// Attempts to refresh the current session tokens.
  ///
  /// This can be called automatically by a network interceptor or
  /// manually if a 401 response is detected.
  Future<void> refreshToken() async {
    try {
      await _refreshTokensUseCase();
      // On success we don't necessarily need to emit Success unless
      // the UI is specifically waiting for a refresh state.
    } on AppException catch (_) {
      // If refresh fails, we must force logout
      await logout();
      _emit(const AuthError('Session expired. Please login again.'));
    } catch (_) {
      await logout();
      _emit(const AuthError(AppStrings.errorGeneric));
    }
  }

  /// Logs out the user by clearing tokens.
  Future<void> logout() async {
    await _authRepository.clearTokens();
    _emit(const AuthIdle());
  }

  /// Resets the state back to [AuthIdle].
  ///
  /// Call this after the UI has handled [AuthSuccess] or [AuthError] to
  /// prevent stale state from triggering reactions on re-subscription.
  void reset() => _emit(const AuthIdle());

  // ── Internal ───────────────────────────────────────────────────────────────

  void _emit(AuthState newState) {
    if (_state == newState) return;
    _state = newState;
    notifyListeners();
  }
}
