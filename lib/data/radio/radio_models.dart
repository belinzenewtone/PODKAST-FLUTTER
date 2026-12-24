final class RadioStation {
  const RadioStation({
    required this.stationUuid,
    required this.name,
    required this.streamUrl,
    required this.countryCode,
    required this.countryName,
    this.faviconUrl,
    this.city = '',
    this.codec = '',
    this.bitrate = 0,
  });

  final String stationUuid;
  final String name;
  final String streamUrl;
  final String? faviconUrl;
  final String countryCode;
  final String countryName;
  final String city;
  final String codec;
  final int bitrate;

  String get locationLine {
    final parts = [
      city.trim(),
      countryName.trim(),
    ].where((s) => s.isNotEmpty).toSet().toList();
    if (parts.isEmpty) {
      return countryCode.isEmpty ? 'Live Radio' : countryCode;
    }
    return parts.join(', ');
  }

  String get techLine {
    return [
      if (bitrate > 0) '$bitrate kbps',
      if (codec.trim().isNotEmpty) codec.trim().toUpperCase(),
    ].join(' ');
  }

  String get subtitle =>
      [locationLine, techLine].where((s) => s.isNotEmpty).join(' · ');

  Map<String, dynamic> toJson() => {
    'stationUuid': stationUuid,
    'name': name,
    'streamUrl': streamUrl,
    'faviconUrl': faviconUrl,
    'countryCode': countryCode,
    'countryName': countryName,
    'city': city,
    'codec': codec,
    'bitrate': bitrate,
  };

  factory RadioStation.fromJson(Map<String, dynamic> json) => RadioStation(
    stationUuid: json['stationUuid'] as String? ?? '',
    name: json['name'] as String? ?? '',
    streamUrl: json['streamUrl'] as String? ?? '',
    faviconUrl: json['faviconUrl'] as String?,
    countryCode: json['countryCode'] as String? ?? '',
    countryName: json['countryName'] as String? ?? '',
    city: json['city'] as String? ?? '',
    codec: json['codec'] as String? ?? '',
    bitrate: (json['bitrate'] as num?)?.toInt() ?? 0,
  );
}

final class RadioCountry {
  const RadioCountry({
    required this.code,
    required this.name,
    required this.stationCount,
  });

  final String code;
  final String name;
  final int stationCount;
}
