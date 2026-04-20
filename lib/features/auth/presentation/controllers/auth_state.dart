/// Sealed state model for authentication operations.
///
/// Used by [AuthController] to broadcast the current phase of an auth flow
/// to the presentation layer.
sealed class AuthState {
  const AuthState();
}

/// The controller is idle — no operation is running.
final class AuthIdle extends AuthState {
  const AuthIdle();
}

/// An auth operation (login / signup) is in progress.
final class AuthLoading extends AuthState {
  const AuthLoading();
}

/// The operation completed successfully.
final class AuthSuccess extends AuthState {
  const AuthSuccess();
}

/// The operation failed with [message] describing the reason.
final class AuthError extends AuthState {
  const AuthError(this.message);

  final String message;
}
