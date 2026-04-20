import 'auth_user.dart';

/// Entity representing the server's auth response (login or register).
class AuthTokens {
  const AuthTokens({
    required this.accessToken,
    required this.refreshToken,
    required this.expiresIn,
    required this.user,
  });

  final String accessToken;
  final String refreshToken;

  /// Token validity in seconds.
  final int expiresIn;

  /// The authenticated user's profile.
  final AuthUser user;

  factory AuthTokens.fromJson(Map<String, dynamic> json) {
    // Handle the case where the response is wrapped in a 'data' object
    final source = json.containsKey('data')
        ? json['data'] as Map<String, dynamic>
        : json;

    return AuthTokens(
      accessToken: source['accessToken'] as String,
      refreshToken: source['refreshToken'] as String,
      expiresIn: (source['expiresIn'] as num).toInt(),
      user: AuthUser.fromJson(source['user'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
    'accessToken': accessToken,
    'refreshToken': refreshToken,
    'expiresIn': expiresIn,
    'user': user.toJson(),
  };
}
