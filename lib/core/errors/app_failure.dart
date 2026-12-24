/// Typed application failures across networking, RSS parsing, storage, and audio.
sealed class AppFailure implements Exception {
  const AppFailure(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => '$runtimeType: $message';
}

final class InvalidUrlFailure extends AppFailure {
  const InvalidUrlFailure([
    super.message = 'That does not look like a valid http or https URL.',
  ]);
}

final class UnsupportedFeedFormatFailure extends AppFailure {
  const UnsupportedFeedFormatFailure([
    super.message =
        'This address does not appear to be a valid podcast RSS feed.',
  ]);
}

final class MalformedXmlFailure extends AppFailure {
  const MalformedXmlFailure([
    super.message = 'The podcast feed contains unreadable XML.',
    Object? cause,
  ]) : super(cause: cause);
}

final class NetworkFailure extends AppFailure {
  const NetworkFailure(super.message, {super.cause});
}

final class StorageFailure extends AppFailure {
  const StorageFailure(super.message, {super.cause});
}

/// Login succeeded for an unverified account; the API sent a new confirmation code.
final class VerificationRequiredFailure extends AppFailure {
  const VerificationRequiredFailure(
    this.email, [
    super.message =
        'Please confirm your email first. We sent a 6-digit code to your inbox.',
  ]);

  final String email;
}

enum PlaybackFailureKind {
  missingEnclosure,
  unsupportedFormat,
  networkStream,
  backendUnavailable,
  systemControlsUnsupported,
  unknown,
}

final class PlaybackFailure extends AppFailure {
  const PlaybackFailure(this.kind, super.message, {super.cause});

  final PlaybackFailureKind kind;
}
