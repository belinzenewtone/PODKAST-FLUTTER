/// Formatting helpers for durations, dates, and byte sizes.
library;

String formatDuration(Duration? duration) {
  if (duration == null) return '--:--';
  final totalSec = duration.inSeconds.clamp(0, 359999);
  final h = totalSec ~/ 3600;
  final m = (totalSec % 3600) ~/ 60;
  final s = totalSec % 60;
  if (h > 0) {
    return '$h:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }
  return '$m:${s.toString().padLeft(2, '0')}';
}

String formatHumanLength(Duration? duration) {
  if (duration == null) return '';
  final mins = (duration.inSeconds / 60).round().clamp(1, 9999);
  if (mins >= 60) {
    final h = mins ~/ 60;
    final rem = mins % 60;
    return rem > 0 ? '$h hr $rem min' : '$h hr';
  }
  return '$mins min';
}

String formatTimeLeft(Duration? total, int positionMs) {
  if (total == null) return '';
  final remMs = (total.inMilliseconds - positionMs).clamp(
    0,
    total.inMilliseconds,
  );
  return '${formatHumanLength(Duration(milliseconds: remMs))} left';
}

/// Compact duration for tight phone rows: `1h 32m`, `22m`.
String formatCompactLength(Duration? duration) {
  if (duration == null) return '';
  final mins = (duration.inSeconds / 60).round().clamp(1, 9999);
  if (mins >= 60) {
    final h = mins ~/ 60;
    final rem = mins % 60;
    return rem > 0 ? '${h}h ${rem}m' : '${h}h';
  }
  return '${mins}m';
}

String formatCompactTimeLeft(Duration? total, int positionMs) {
  if (total == null) return '';
  final remMs = (total.inMilliseconds - positionMs).clamp(
    0,
    total.inMilliseconds,
  );
  return '${formatCompactLength(Duration(milliseconds: remMs))} left';
}

String formatShortDate(DateTime? date) {
  if (date == null) return '';
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  final local = date.toLocal();
  return '${months[local.month - 1]} ${local.day}';
}

String formatBytes(int bytes) {
  if (bytes <= 0) return '0 MB';
  final mb = bytes / (1024 * 1024);
  if (mb >= 1000) return '${(mb / 1024).toStringAsFixed(1)} GB';
  return '${mb.toStringAsFixed(mb < 10 ? 1 : 0)} MB';
}

/// Formats playback speed cleanly (`1.0`, `1.5`, `1.25`).
String formatSpeed(double speed) {
  final rounded = (speed * 100).round() / 100.0;
  if (rounded == rounded.roundToDouble()) return rounded.toStringAsFixed(1);
  if ((rounded * 10).roundToDouble() == rounded * 10) {
    return rounded.toStringAsFixed(1);
  }
  return rounded.toStringAsFixed(2);
}
