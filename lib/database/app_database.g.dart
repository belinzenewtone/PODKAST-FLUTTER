// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PodcastsTableTable extends PodcastsTable
    with TableInfo<$PodcastsTableTable, PodcastsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PodcastsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _feedUrlMeta = const VerificationMeta(
    'feedUrl',
  );
  @override
  late final GeneratedColumn<String> feedUrl = GeneratedColumn<String>(
    'feed_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorMeta = const VerificationMeta('author');
  @override
  late final GeneratedColumn<String> author = GeneratedColumn<String>(
    'author',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _artworkUrlMeta = const VerificationMeta(
    'artworkUrl',
  );
  @override
  late final GeneratedColumn<String> artworkUrl = GeneratedColumn<String>(
    'artwork_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _websiteUrlMeta = const VerificationMeta(
    'websiteUrl',
  );
  @override
  late final GeneratedColumn<String> websiteUrl = GeneratedColumn<String>(
    'website_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _etagMeta = const VerificationMeta('etag');
  @override
  late final GeneratedColumn<String> etag = GeneratedColumn<String>(
    'etag',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastModifiedMeta = const VerificationMeta(
    'lastModified',
  );
  @override
  late final GeneratedColumn<String> lastModified = GeneratedColumn<String>(
    'last_modified',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastFetchedAtMeta = const VerificationMeta(
    'lastFetchedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastFetchedAt =
      GeneratedColumn<DateTime>(
        'last_fetched_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _customSpeedMeta = const VerificationMeta(
    'customSpeed',
  );
  @override
  late final GeneratedColumn<double> customSpeed = GeneratedColumn<double>(
    'custom_speed',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _skipIntroSecondsMeta = const VerificationMeta(
    'skipIntroSeconds',
  );
  @override
  late final GeneratedColumn<int> skipIntroSeconds = GeneratedColumn<int>(
    'skip_intro_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _skipOutroSecondsMeta = const VerificationMeta(
    'skipOutroSeconds',
  );
  @override
  late final GeneratedColumn<int> skipOutroSeconds = GeneratedColumn<int>(
    'skip_outro_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    feedUrl,
    title,
    description,
    author,
    artworkUrl,
    websiteUrl,
    language,
    category,
    etag,
    lastModified,
    lastFetchedAt,
    customSpeed,
    skipIntroSeconds,
    skipOutroSeconds,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'podcasts';
  @override
  VerificationContext validateIntegrity(
    Insertable<PodcastsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('feed_url')) {
      context.handle(
        _feedUrlMeta,
        feedUrl.isAcceptableOrUnknown(data['feed_url']!, _feedUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_feedUrlMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('author')) {
      context.handle(
        _authorMeta,
        author.isAcceptableOrUnknown(data['author']!, _authorMeta),
      );
    } else if (isInserting) {
      context.missing(_authorMeta);
    }
    if (data.containsKey('artwork_url')) {
      context.handle(
        _artworkUrlMeta,
        artworkUrl.isAcceptableOrUnknown(data['artwork_url']!, _artworkUrlMeta),
      );
    }
    if (data.containsKey('website_url')) {
      context.handle(
        _websiteUrlMeta,
        websiteUrl.isAcceptableOrUnknown(data['website_url']!, _websiteUrlMeta),
      );
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('etag')) {
      context.handle(
        _etagMeta,
        etag.isAcceptableOrUnknown(data['etag']!, _etagMeta),
      );
    }
    if (data.containsKey('last_modified')) {
      context.handle(
        _lastModifiedMeta,
        lastModified.isAcceptableOrUnknown(
          data['last_modified']!,
          _lastModifiedMeta,
        ),
      );
    }
    if (data.containsKey('last_fetched_at')) {
      context.handle(
        _lastFetchedAtMeta,
        lastFetchedAt.isAcceptableOrUnknown(
          data['last_fetched_at']!,
          _lastFetchedAtMeta,
        ),
      );
    }
    if (data.containsKey('custom_speed')) {
      context.handle(
        _customSpeedMeta,
        customSpeed.isAcceptableOrUnknown(
          data['custom_speed']!,
          _customSpeedMeta,
        ),
      );
    }
    if (data.containsKey('skip_intro_seconds')) {
      context.handle(
        _skipIntroSecondsMeta,
        skipIntroSeconds.isAcceptableOrUnknown(
          data['skip_intro_seconds']!,
          _skipIntroSecondsMeta,
        ),
      );
    }
    if (data.containsKey('skip_outro_seconds')) {
      context.handle(
        _skipOutroSecondsMeta,
        skipOutroSeconds.isAcceptableOrUnknown(
          data['skip_outro_seconds']!,
          _skipOutroSecondsMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PodcastsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PodcastsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      feedUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feed_url'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      author: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author'],
      )!,
      artworkUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}artwork_url'],
      ),
      websiteUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}website_url'],
      ),
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      ),
      etag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}etag'],
      ),
      lastModified: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_modified'],
      ),
      lastFetchedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_fetched_at'],
      ),
      customSpeed: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}custom_speed'],
      ),
      skipIntroSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}skip_intro_seconds'],
      )!,
      skipOutroSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}skip_outro_seconds'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PodcastsTableTable createAlias(String alias) {
    return $PodcastsTableTable(attachedDatabase, alias);
  }
}

class PodcastsTableData extends DataClass
    implements Insertable<PodcastsTableData> {
  final String id;
  final String feedUrl;
  final String title;
  final String description;
  final String author;
  final String? artworkUrl;
  final String? websiteUrl;
  final String? language;
  final String? category;
  final String? etag;
  final String? lastModified;
  final DateTime? lastFetchedAt;
  final double? customSpeed;
  final int skipIntroSeconds;
  final int skipOutroSeconds;
  final DateTime createdAt;
  final DateTime updatedAt;
  const PodcastsTableData({
    required this.id,
    required this.feedUrl,
    required this.title,
    required this.description,
    required this.author,
    this.artworkUrl,
    this.websiteUrl,
    this.language,
    this.category,
    this.etag,
    this.lastModified,
    this.lastFetchedAt,
    this.customSpeed,
    required this.skipIntroSeconds,
    required this.skipOutroSeconds,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['feed_url'] = Variable<String>(feedUrl);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['author'] = Variable<String>(author);
    if (!nullToAbsent || artworkUrl != null) {
      map['artwork_url'] = Variable<String>(artworkUrl);
    }
    if (!nullToAbsent || websiteUrl != null) {
      map['website_url'] = Variable<String>(websiteUrl);
    }
    if (!nullToAbsent || language != null) {
      map['language'] = Variable<String>(language);
    }
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    if (!nullToAbsent || etag != null) {
      map['etag'] = Variable<String>(etag);
    }
    if (!nullToAbsent || lastModified != null) {
      map['last_modified'] = Variable<String>(lastModified);
    }
    if (!nullToAbsent || lastFetchedAt != null) {
      map['last_fetched_at'] = Variable<DateTime>(lastFetchedAt);
    }
    if (!nullToAbsent || customSpeed != null) {
      map['custom_speed'] = Variable<double>(customSpeed);
    }
    map['skip_intro_seconds'] = Variable<int>(skipIntroSeconds);
    map['skip_outro_seconds'] = Variable<int>(skipOutroSeconds);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PodcastsTableCompanion toCompanion(bool nullToAbsent) {
    return PodcastsTableCompanion(
      id: Value(id),
      feedUrl: Value(feedUrl),
      title: Value(title),
      description: Value(description),
      author: Value(author),
      artworkUrl: artworkUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(artworkUrl),
      websiteUrl: websiteUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(websiteUrl),
      language: language == null && nullToAbsent
          ? const Value.absent()
          : Value(language),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      etag: etag == null && nullToAbsent ? const Value.absent() : Value(etag),
      lastModified: lastModified == null && nullToAbsent
          ? const Value.absent()
          : Value(lastModified),
      lastFetchedAt: lastFetchedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastFetchedAt),
      customSpeed: customSpeed == null && nullToAbsent
          ? const Value.absent()
          : Value(customSpeed),
      skipIntroSeconds: Value(skipIntroSeconds),
      skipOutroSeconds: Value(skipOutroSeconds),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PodcastsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PodcastsTableData(
      id: serializer.fromJson<String>(json['id']),
      feedUrl: serializer.fromJson<String>(json['feedUrl']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      author: serializer.fromJson<String>(json['author']),
      artworkUrl: serializer.fromJson<String?>(json['artworkUrl']),
      websiteUrl: serializer.fromJson<String?>(json['websiteUrl']),
      language: serializer.fromJson<String?>(json['language']),
      category: serializer.fromJson<String?>(json['category']),
      etag: serializer.fromJson<String?>(json['etag']),
      lastModified: serializer.fromJson<String?>(json['lastModified']),
      lastFetchedAt: serializer.fromJson<DateTime?>(json['lastFetchedAt']),
      customSpeed: serializer.fromJson<double?>(json['customSpeed']),
      skipIntroSeconds: serializer.fromJson<int>(json['skipIntroSeconds']),
      skipOutroSeconds: serializer.fromJson<int>(json['skipOutroSeconds']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'feedUrl': serializer.toJson<String>(feedUrl),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'author': serializer.toJson<String>(author),
      'artworkUrl': serializer.toJson<String?>(artworkUrl),
      'websiteUrl': serializer.toJson<String?>(websiteUrl),
      'language': serializer.toJson<String?>(language),
      'category': serializer.toJson<String?>(category),
      'etag': serializer.toJson<String?>(etag),
      'lastModified': serializer.toJson<String?>(lastModified),
      'lastFetchedAt': serializer.toJson<DateTime?>(lastFetchedAt),
      'customSpeed': serializer.toJson<double?>(customSpeed),
      'skipIntroSeconds': serializer.toJson<int>(skipIntroSeconds),
      'skipOutroSeconds': serializer.toJson<int>(skipOutroSeconds),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PodcastsTableData copyWith({
    String? id,
    String? feedUrl,
    String? title,
    String? description,
    String? author,
    Value<String?> artworkUrl = const Value.absent(),
    Value<String?> websiteUrl = const Value.absent(),
    Value<String?> language = const Value.absent(),
    Value<String?> category = const Value.absent(),
    Value<String?> etag = const Value.absent(),
    Value<String?> lastModified = const Value.absent(),
    Value<DateTime?> lastFetchedAt = const Value.absent(),
    Value<double?> customSpeed = const Value.absent(),
    int? skipIntroSeconds,
    int? skipOutroSeconds,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => PodcastsTableData(
    id: id ?? this.id,
    feedUrl: feedUrl ?? this.feedUrl,
    title: title ?? this.title,
    description: description ?? this.description,
    author: author ?? this.author,
    artworkUrl: artworkUrl.present ? artworkUrl.value : this.artworkUrl,
    websiteUrl: websiteUrl.present ? websiteUrl.value : this.websiteUrl,
    language: language.present ? language.value : this.language,
    category: category.present ? category.value : this.category,
    etag: etag.present ? etag.value : this.etag,
    lastModified: lastModified.present ? lastModified.value : this.lastModified,
    lastFetchedAt: lastFetchedAt.present
        ? lastFetchedAt.value
        : this.lastFetchedAt,
    customSpeed: customSpeed.present ? customSpeed.value : this.customSpeed,
    skipIntroSeconds: skipIntroSeconds ?? this.skipIntroSeconds,
    skipOutroSeconds: skipOutroSeconds ?? this.skipOutroSeconds,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PodcastsTableData copyWithCompanion(PodcastsTableCompanion data) {
    return PodcastsTableData(
      id: data.id.present ? data.id.value : this.id,
      feedUrl: data.feedUrl.present ? data.feedUrl.value : this.feedUrl,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      author: data.author.present ? data.author.value : this.author,
      artworkUrl: data.artworkUrl.present
          ? data.artworkUrl.value
          : this.artworkUrl,
      websiteUrl: data.websiteUrl.present
          ? data.websiteUrl.value
          : this.websiteUrl,
      language: data.language.present ? data.language.value : this.language,
      category: data.category.present ? data.category.value : this.category,
      etag: data.etag.present ? data.etag.value : this.etag,
      lastModified: data.lastModified.present
          ? data.lastModified.value
          : this.lastModified,
      lastFetchedAt: data.lastFetchedAt.present
          ? data.lastFetchedAt.value
          : this.lastFetchedAt,
      customSpeed: data.customSpeed.present
          ? data.customSpeed.value
          : this.customSpeed,
      skipIntroSeconds: data.skipIntroSeconds.present
          ? data.skipIntroSeconds.value
          : this.skipIntroSeconds,
      skipOutroSeconds: data.skipOutroSeconds.present
          ? data.skipOutroSeconds.value
          : this.skipOutroSeconds,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PodcastsTableData(')
          ..write('id: $id, ')
          ..write('feedUrl: $feedUrl, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('author: $author, ')
          ..write('artworkUrl: $artworkUrl, ')
          ..write('websiteUrl: $websiteUrl, ')
          ..write('language: $language, ')
          ..write('category: $category, ')
          ..write('etag: $etag, ')
          ..write('lastModified: $lastModified, ')
          ..write('lastFetchedAt: $lastFetchedAt, ')
          ..write('customSpeed: $customSpeed, ')
          ..write('skipIntroSeconds: $skipIntroSeconds, ')
          ..write('skipOutroSeconds: $skipOutroSeconds, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    feedUrl,
    title,
    description,
    author,
    artworkUrl,
    websiteUrl,
    language,
    category,
    etag,
    lastModified,
    lastFetchedAt,
    customSpeed,
    skipIntroSeconds,
    skipOutroSeconds,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PodcastsTableData &&
          other.id == this.id &&
          other.feedUrl == this.feedUrl &&
          other.title == this.title &&
          other.description == this.description &&
          other.author == this.author &&
          other.artworkUrl == this.artworkUrl &&
          other.websiteUrl == this.websiteUrl &&
          other.language == this.language &&
          other.category == this.category &&
          other.etag == this.etag &&
          other.lastModified == this.lastModified &&
          other.lastFetchedAt == this.lastFetchedAt &&
          other.customSpeed == this.customSpeed &&
          other.skipIntroSeconds == this.skipIntroSeconds &&
          other.skipOutroSeconds == this.skipOutroSeconds &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PodcastsTableCompanion extends UpdateCompanion<PodcastsTableData> {
  final Value<String> id;
  final Value<String> feedUrl;
  final Value<String> title;
  final Value<String> description;
  final Value<String> author;
  final Value<String?> artworkUrl;
  final Value<String?> websiteUrl;
  final Value<String?> language;
  final Value<String?> category;
  final Value<String?> etag;
  final Value<String?> lastModified;
  final Value<DateTime?> lastFetchedAt;
  final Value<double?> customSpeed;
  final Value<int> skipIntroSeconds;
  final Value<int> skipOutroSeconds;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PodcastsTableCompanion({
    this.id = const Value.absent(),
    this.feedUrl = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.author = const Value.absent(),
    this.artworkUrl = const Value.absent(),
    this.websiteUrl = const Value.absent(),
    this.language = const Value.absent(),
    this.category = const Value.absent(),
    this.etag = const Value.absent(),
    this.lastModified = const Value.absent(),
    this.lastFetchedAt = const Value.absent(),
    this.customSpeed = const Value.absent(),
    this.skipIntroSeconds = const Value.absent(),
    this.skipOutroSeconds = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PodcastsTableCompanion.insert({
    required String id,
    required String feedUrl,
    required String title,
    required String description,
    required String author,
    this.artworkUrl = const Value.absent(),
    this.websiteUrl = const Value.absent(),
    this.language = const Value.absent(),
    this.category = const Value.absent(),
    this.etag = const Value.absent(),
    this.lastModified = const Value.absent(),
    this.lastFetchedAt = const Value.absent(),
    this.customSpeed = const Value.absent(),
    this.skipIntroSeconds = const Value.absent(),
    this.skipOutroSeconds = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       feedUrl = Value(feedUrl),
       title = Value(title),
       description = Value(description),
       author = Value(author),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PodcastsTableData> custom({
    Expression<String>? id,
    Expression<String>? feedUrl,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? author,
    Expression<String>? artworkUrl,
    Expression<String>? websiteUrl,
    Expression<String>? language,
    Expression<String>? category,
    Expression<String>? etag,
    Expression<String>? lastModified,
    Expression<DateTime>? lastFetchedAt,
    Expression<double>? customSpeed,
    Expression<int>? skipIntroSeconds,
    Expression<int>? skipOutroSeconds,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (feedUrl != null) 'feed_url': feedUrl,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (author != null) 'author': author,
      if (artworkUrl != null) 'artwork_url': artworkUrl,
      if (websiteUrl != null) 'website_url': websiteUrl,
      if (language != null) 'language': language,
      if (category != null) 'category': category,
      if (etag != null) 'etag': etag,
      if (lastModified != null) 'last_modified': lastModified,
      if (lastFetchedAt != null) 'last_fetched_at': lastFetchedAt,
      if (customSpeed != null) 'custom_speed': customSpeed,
      if (skipIntroSeconds != null) 'skip_intro_seconds': skipIntroSeconds,
      if (skipOutroSeconds != null) 'skip_outro_seconds': skipOutroSeconds,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PodcastsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? feedUrl,
    Value<String>? title,
    Value<String>? description,
    Value<String>? author,
    Value<String?>? artworkUrl,
    Value<String?>? websiteUrl,
    Value<String?>? language,
    Value<String?>? category,
    Value<String?>? etag,
    Value<String?>? lastModified,
    Value<DateTime?>? lastFetchedAt,
    Value<double?>? customSpeed,
    Value<int>? skipIntroSeconds,
    Value<int>? skipOutroSeconds,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return PodcastsTableCompanion(
      id: id ?? this.id,
      feedUrl: feedUrl ?? this.feedUrl,
      title: title ?? this.title,
      description: description ?? this.description,
      author: author ?? this.author,
      artworkUrl: artworkUrl ?? this.artworkUrl,
      websiteUrl: websiteUrl ?? this.websiteUrl,
      language: language ?? this.language,
      category: category ?? this.category,
      etag: etag ?? this.etag,
      lastModified: lastModified ?? this.lastModified,
      lastFetchedAt: lastFetchedAt ?? this.lastFetchedAt,
      customSpeed: customSpeed ?? this.customSpeed,
      skipIntroSeconds: skipIntroSeconds ?? this.skipIntroSeconds,
      skipOutroSeconds: skipOutroSeconds ?? this.skipOutroSeconds,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (feedUrl.present) {
      map['feed_url'] = Variable<String>(feedUrl.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (author.present) {
      map['author'] = Variable<String>(author.value);
    }
    if (artworkUrl.present) {
      map['artwork_url'] = Variable<String>(artworkUrl.value);
    }
    if (websiteUrl.present) {
      map['website_url'] = Variable<String>(websiteUrl.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (etag.present) {
      map['etag'] = Variable<String>(etag.value);
    }
    if (lastModified.present) {
      map['last_modified'] = Variable<String>(lastModified.value);
    }
    if (lastFetchedAt.present) {
      map['last_fetched_at'] = Variable<DateTime>(lastFetchedAt.value);
    }
    if (customSpeed.present) {
      map['custom_speed'] = Variable<double>(customSpeed.value);
    }
    if (skipIntroSeconds.present) {
      map['skip_intro_seconds'] = Variable<int>(skipIntroSeconds.value);
    }
    if (skipOutroSeconds.present) {
      map['skip_outro_seconds'] = Variable<int>(skipOutroSeconds.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PodcastsTableCompanion(')
          ..write('id: $id, ')
          ..write('feedUrl: $feedUrl, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('author: $author, ')
          ..write('artworkUrl: $artworkUrl, ')
          ..write('websiteUrl: $websiteUrl, ')
          ..write('language: $language, ')
          ..write('category: $category, ')
          ..write('etag: $etag, ')
          ..write('lastModified: $lastModified, ')
          ..write('lastFetchedAt: $lastFetchedAt, ')
          ..write('customSpeed: $customSpeed, ')
          ..write('skipIntroSeconds: $skipIntroSeconds, ')
          ..write('skipOutroSeconds: $skipOutroSeconds, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SubscriptionsTableTable extends SubscriptionsTable
    with TableInfo<$SubscriptionsTableTable, SubscriptionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubscriptionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _podcastIdMeta = const VerificationMeta(
    'podcastId',
  );
  @override
  late final GeneratedColumn<String> podcastId = GeneratedColumn<String>(
    'podcast_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES podcasts (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _subscribedAtMeta = const VerificationMeta(
    'subscribedAt',
  );
  @override
  late final GeneratedColumn<DateTime> subscribedAt = GeneratedColumn<DateTime>(
    'subscribed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notificationsEnabledMeta =
      const VerificationMeta('notificationsEnabled');
  @override
  late final GeneratedColumn<bool> notificationsEnabled = GeneratedColumn<bool>(
    'notifications_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifications_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    podcastId,
    subscribedAt,
    notificationsEnabled,
    isArchived,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subscriptions';
  @override
  VerificationContext validateIntegrity(
    Insertable<SubscriptionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('podcast_id')) {
      context.handle(
        _podcastIdMeta,
        podcastId.isAcceptableOrUnknown(data['podcast_id']!, _podcastIdMeta),
      );
    } else if (isInserting) {
      context.missing(_podcastIdMeta);
    }
    if (data.containsKey('subscribed_at')) {
      context.handle(
        _subscribedAtMeta,
        subscribedAt.isAcceptableOrUnknown(
          data['subscribed_at']!,
          _subscribedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_subscribedAtMeta);
    }
    if (data.containsKey('notifications_enabled')) {
      context.handle(
        _notificationsEnabledMeta,
        notificationsEnabled.isAcceptableOrUnknown(
          data['notifications_enabled']!,
          _notificationsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {podcastId};
  @override
  SubscriptionsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubscriptionsTableData(
      podcastId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}podcast_id'],
      )!,
      subscribedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}subscribed_at'],
      )!,
      notificationsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifications_enabled'],
      )!,
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
    );
  }

  @override
  $SubscriptionsTableTable createAlias(String alias) {
    return $SubscriptionsTableTable(attachedDatabase, alias);
  }
}

class SubscriptionsTableData extends DataClass
    implements Insertable<SubscriptionsTableData> {
  final String podcastId;
  final DateTime subscribedAt;
  final bool notificationsEnabled;
  final bool isArchived;
  const SubscriptionsTableData({
    required this.podcastId,
    required this.subscribedAt,
    required this.notificationsEnabled,
    required this.isArchived,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['podcast_id'] = Variable<String>(podcastId);
    map['subscribed_at'] = Variable<DateTime>(subscribedAt);
    map['notifications_enabled'] = Variable<bool>(notificationsEnabled);
    map['is_archived'] = Variable<bool>(isArchived);
    return map;
  }

  SubscriptionsTableCompanion toCompanion(bool nullToAbsent) {
    return SubscriptionsTableCompanion(
      podcastId: Value(podcastId),
      subscribedAt: Value(subscribedAt),
      notificationsEnabled: Value(notificationsEnabled),
      isArchived: Value(isArchived),
    );
  }

  factory SubscriptionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubscriptionsTableData(
      podcastId: serializer.fromJson<String>(json['podcastId']),
      subscribedAt: serializer.fromJson<DateTime>(json['subscribedAt']),
      notificationsEnabled: serializer.fromJson<bool>(
        json['notificationsEnabled'],
      ),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'podcastId': serializer.toJson<String>(podcastId),
      'subscribedAt': serializer.toJson<DateTime>(subscribedAt),
      'notificationsEnabled': serializer.toJson<bool>(notificationsEnabled),
      'isArchived': serializer.toJson<bool>(isArchived),
    };
  }

  SubscriptionsTableData copyWith({
    String? podcastId,
    DateTime? subscribedAt,
    bool? notificationsEnabled,
    bool? isArchived,
  }) => SubscriptionsTableData(
    podcastId: podcastId ?? this.podcastId,
    subscribedAt: subscribedAt ?? this.subscribedAt,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    isArchived: isArchived ?? this.isArchived,
  );
  SubscriptionsTableData copyWithCompanion(SubscriptionsTableCompanion data) {
    return SubscriptionsTableData(
      podcastId: data.podcastId.present ? data.podcastId.value : this.podcastId,
      subscribedAt: data.subscribedAt.present
          ? data.subscribedAt.value
          : this.subscribedAt,
      notificationsEnabled: data.notificationsEnabled.present
          ? data.notificationsEnabled.value
          : this.notificationsEnabled,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionsTableData(')
          ..write('podcastId: $podcastId, ')
          ..write('subscribedAt: $subscribedAt, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('isArchived: $isArchived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(podcastId, subscribedAt, notificationsEnabled, isArchived);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubscriptionsTableData &&
          other.podcastId == this.podcastId &&
          other.subscribedAt == this.subscribedAt &&
          other.notificationsEnabled == this.notificationsEnabled &&
          other.isArchived == this.isArchived);
}

class SubscriptionsTableCompanion
    extends UpdateCompanion<SubscriptionsTableData> {
  final Value<String> podcastId;
  final Value<DateTime> subscribedAt;
  final Value<bool> notificationsEnabled;
  final Value<bool> isArchived;
  final Value<int> rowid;
  const SubscriptionsTableCompanion({
    this.podcastId = const Value.absent(),
    this.subscribedAt = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SubscriptionsTableCompanion.insert({
    required String podcastId,
    required DateTime subscribedAt,
    this.notificationsEnabled = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : podcastId = Value(podcastId),
       subscribedAt = Value(subscribedAt);
  static Insertable<SubscriptionsTableData> custom({
    Expression<String>? podcastId,
    Expression<DateTime>? subscribedAt,
    Expression<bool>? notificationsEnabled,
    Expression<bool>? isArchived,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (podcastId != null) 'podcast_id': podcastId,
      if (subscribedAt != null) 'subscribed_at': subscribedAt,
      if (notificationsEnabled != null)
        'notifications_enabled': notificationsEnabled,
      if (isArchived != null) 'is_archived': isArchived,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SubscriptionsTableCompanion copyWith({
    Value<String>? podcastId,
    Value<DateTime>? subscribedAt,
    Value<bool>? notificationsEnabled,
    Value<bool>? isArchived,
    Value<int>? rowid,
  }) {
    return SubscriptionsTableCompanion(
      podcastId: podcastId ?? this.podcastId,
      subscribedAt: subscribedAt ?? this.subscribedAt,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      isArchived: isArchived ?? this.isArchived,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (podcastId.present) {
      map['podcast_id'] = Variable<String>(podcastId.value);
    }
    if (subscribedAt.present) {
      map['subscribed_at'] = Variable<DateTime>(subscribedAt.value);
    }
    if (notificationsEnabled.present) {
      map['notifications_enabled'] = Variable<bool>(notificationsEnabled.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionsTableCompanion(')
          ..write('podcastId: $podcastId, ')
          ..write('subscribedAt: $subscribedAt, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('isArchived: $isArchived, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EpisodesTableTable extends EpisodesTable
    with TableInfo<$EpisodesTableTable, EpisodesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EpisodesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _podcastIdMeta = const VerificationMeta(
    'podcastId',
  );
  @override
  late final GeneratedColumn<String> podcastId = GeneratedColumn<String>(
    'podcast_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES podcasts (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _guidMeta = const VerificationMeta('guid');
  @override
  late final GeneratedColumn<String> guid = GeneratedColumn<String>(
    'guid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stableIdentityMeta = const VerificationMeta(
    'stableIdentity',
  );
  @override
  late final GeneratedColumn<String> stableIdentity = GeneratedColumn<String>(
    'stable_identity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _htmlDescriptionMeta = const VerificationMeta(
    'htmlDescription',
  );
  @override
  late final GeneratedColumn<String> htmlDescription = GeneratedColumn<String>(
    'html_description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _enclosureUrlMeta = const VerificationMeta(
    'enclosureUrl',
  );
  @override
  late final GeneratedColumn<String> enclosureUrl = GeneratedColumn<String>(
    'enclosure_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enclosureMimeTypeMeta = const VerificationMeta(
    'enclosureMimeType',
  );
  @override
  late final GeneratedColumn<String> enclosureMimeType =
      GeneratedColumn<String>(
        'enclosure_mime_type',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _enclosureLengthBytesMeta =
      const VerificationMeta('enclosureLengthBytes');
  @override
  late final GeneratedColumn<int> enclosureLengthBytes = GeneratedColumn<int>(
    'enclosure_length_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _publishedAtMeta = const VerificationMeta(
    'publishedAt',
  );
  @override
  late final GeneratedColumn<DateTime> publishedAt = GeneratedColumn<DateTime>(
    'published_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _artworkUrlMeta = const VerificationMeta(
    'artworkUrl',
  );
  @override
  late final GeneratedColumn<String> artworkUrl = GeneratedColumn<String>(
    'artwork_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _authorMeta = const VerificationMeta('author');
  @override
  late final GeneratedColumn<String> author = GeneratedColumn<String>(
    'author',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _episodeNumberMeta = const VerificationMeta(
    'episodeNumber',
  );
  @override
  late final GeneratedColumn<int> episodeNumber = GeneratedColumn<int>(
    'episode_number',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seasonNumberMeta = const VerificationMeta(
    'seasonNumber',
  );
  @override
  late final GeneratedColumn<int> seasonNumber = GeneratedColumn<int>(
    'season_number',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isExplicitMeta = const VerificationMeta(
    'isExplicit',
  );
  @override
  late final GeneratedColumn<bool> isExplicit = GeneratedColumn<bool>(
    'is_explicit',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_explicit" IN (0, 1))',
    ),
  );
  static const VerificationMeta _chaptersUrlMeta = const VerificationMeta(
    'chaptersUrl',
  );
  @override
  late final GeneratedColumn<String> chaptersUrl = GeneratedColumn<String>(
    'chapters_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transcriptUrlMeta = const VerificationMeta(
    'transcriptUrl',
  );
  @override
  late final GeneratedColumn<String> transcriptUrl = GeneratedColumn<String>(
    'transcript_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transcriptMimeTypeMeta =
      const VerificationMeta('transcriptMimeType');
  @override
  late final GeneratedColumn<String> transcriptMimeType =
      GeneratedColumn<String>(
        'transcript_mime_type',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _videoUrlMeta = const VerificationMeta(
    'videoUrl',
  );
  @override
  late final GeneratedColumn<String> videoUrl = GeneratedColumn<String>(
    'video_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isStarredMeta = const VerificationMeta(
    'isStarred',
  );
  @override
  late final GeneratedColumn<bool> isStarred = GeneratedColumn<bool>(
    'is_starred',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_starred" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _firstSeenAtMeta = const VerificationMeta(
    'firstSeenAt',
  );
  @override
  late final GeneratedColumn<DateTime> firstSeenAt = GeneratedColumn<DateTime>(
    'first_seen_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    podcastId,
    guid,
    stableIdentity,
    title,
    description,
    htmlDescription,
    enclosureUrl,
    enclosureMimeType,
    enclosureLengthBytes,
    publishedAt,
    durationMs,
    artworkUrl,
    author,
    episodeNumber,
    seasonNumber,
    isExplicit,
    chaptersUrl,
    transcriptUrl,
    transcriptMimeType,
    videoUrl,
    isStarred,
    firstSeenAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'episodes';
  @override
  VerificationContext validateIntegrity(
    Insertable<EpisodesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('podcast_id')) {
      context.handle(
        _podcastIdMeta,
        podcastId.isAcceptableOrUnknown(data['podcast_id']!, _podcastIdMeta),
      );
    } else if (isInserting) {
      context.missing(_podcastIdMeta);
    }
    if (data.containsKey('guid')) {
      context.handle(
        _guidMeta,
        guid.isAcceptableOrUnknown(data['guid']!, _guidMeta),
      );
    }
    if (data.containsKey('stable_identity')) {
      context.handle(
        _stableIdentityMeta,
        stableIdentity.isAcceptableOrUnknown(
          data['stable_identity']!,
          _stableIdentityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stableIdentityMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('html_description')) {
      context.handle(
        _htmlDescriptionMeta,
        htmlDescription.isAcceptableOrUnknown(
          data['html_description']!,
          _htmlDescriptionMeta,
        ),
      );
    }
    if (data.containsKey('enclosure_url')) {
      context.handle(
        _enclosureUrlMeta,
        enclosureUrl.isAcceptableOrUnknown(
          data['enclosure_url']!,
          _enclosureUrlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_enclosureUrlMeta);
    }
    if (data.containsKey('enclosure_mime_type')) {
      context.handle(
        _enclosureMimeTypeMeta,
        enclosureMimeType.isAcceptableOrUnknown(
          data['enclosure_mime_type']!,
          _enclosureMimeTypeMeta,
        ),
      );
    }
    if (data.containsKey('enclosure_length_bytes')) {
      context.handle(
        _enclosureLengthBytesMeta,
        enclosureLengthBytes.isAcceptableOrUnknown(
          data['enclosure_length_bytes']!,
          _enclosureLengthBytesMeta,
        ),
      );
    }
    if (data.containsKey('published_at')) {
      context.handle(
        _publishedAtMeta,
        publishedAt.isAcceptableOrUnknown(
          data['published_at']!,
          _publishedAtMeta,
        ),
      );
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('artwork_url')) {
      context.handle(
        _artworkUrlMeta,
        artworkUrl.isAcceptableOrUnknown(data['artwork_url']!, _artworkUrlMeta),
      );
    }
    if (data.containsKey('author')) {
      context.handle(
        _authorMeta,
        author.isAcceptableOrUnknown(data['author']!, _authorMeta),
      );
    }
    if (data.containsKey('episode_number')) {
      context.handle(
        _episodeNumberMeta,
        episodeNumber.isAcceptableOrUnknown(
          data['episode_number']!,
          _episodeNumberMeta,
        ),
      );
    }
    if (data.containsKey('season_number')) {
      context.handle(
        _seasonNumberMeta,
        seasonNumber.isAcceptableOrUnknown(
          data['season_number']!,
          _seasonNumberMeta,
        ),
      );
    }
    if (data.containsKey('is_explicit')) {
      context.handle(
        _isExplicitMeta,
        isExplicit.isAcceptableOrUnknown(data['is_explicit']!, _isExplicitMeta),
      );
    }
    if (data.containsKey('chapters_url')) {
      context.handle(
        _chaptersUrlMeta,
        chaptersUrl.isAcceptableOrUnknown(
          data['chapters_url']!,
          _chaptersUrlMeta,
        ),
      );
    }
    if (data.containsKey('transcript_url')) {
      context.handle(
        _transcriptUrlMeta,
        transcriptUrl.isAcceptableOrUnknown(
          data['transcript_url']!,
          _transcriptUrlMeta,
        ),
      );
    }
    if (data.containsKey('transcript_mime_type')) {
      context.handle(
        _transcriptMimeTypeMeta,
        transcriptMimeType.isAcceptableOrUnknown(
          data['transcript_mime_type']!,
          _transcriptMimeTypeMeta,
        ),
      );
    }
    if (data.containsKey('video_url')) {
      context.handle(
        _videoUrlMeta,
        videoUrl.isAcceptableOrUnknown(data['video_url']!, _videoUrlMeta),
      );
    }
    if (data.containsKey('is_starred')) {
      context.handle(
        _isStarredMeta,
        isStarred.isAcceptableOrUnknown(data['is_starred']!, _isStarredMeta),
      );
    }
    if (data.containsKey('first_seen_at')) {
      context.handle(
        _firstSeenAtMeta,
        firstSeenAt.isAcceptableOrUnknown(
          data['first_seen_at']!,
          _firstSeenAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_firstSeenAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {podcastId, stableIdentity},
  ];
  @override
  EpisodesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EpisodesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      podcastId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}podcast_id'],
      )!,
      guid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}guid'],
      ),
      stableIdentity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stable_identity'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      htmlDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}html_description'],
      ),
      enclosureUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}enclosure_url'],
      )!,
      enclosureMimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}enclosure_mime_type'],
      ),
      enclosureLengthBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}enclosure_length_bytes'],
      ),
      publishedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}published_at'],
      ),
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      ),
      artworkUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}artwork_url'],
      ),
      author: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author'],
      ),
      episodeNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}episode_number'],
      ),
      seasonNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}season_number'],
      ),
      isExplicit: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_explicit'],
      ),
      chaptersUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chapters_url'],
      ),
      transcriptUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transcript_url'],
      ),
      transcriptMimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transcript_mime_type'],
      ),
      videoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}video_url'],
      ),
      isStarred: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_starred'],
      )!,
      firstSeenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}first_seen_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $EpisodesTableTable createAlias(String alias) {
    return $EpisodesTableTable(attachedDatabase, alias);
  }
}

class EpisodesTableData extends DataClass
    implements Insertable<EpisodesTableData> {
  final String id;
  final String podcastId;
  final String? guid;
  final String stableIdentity;
  final String title;
  final String? description;
  final String? htmlDescription;
  final String enclosureUrl;
  final String? enclosureMimeType;
  final int? enclosureLengthBytes;
  final DateTime? publishedAt;
  final int? durationMs;
  final String? artworkUrl;
  final String? author;
  final int? episodeNumber;
  final int? seasonNumber;
  final bool? isExplicit;
  final String? chaptersUrl;
  final String? transcriptUrl;
  final String? transcriptMimeType;
  final String? videoUrl;
  final bool isStarred;
  final DateTime firstSeenAt;
  final DateTime updatedAt;
  const EpisodesTableData({
    required this.id,
    required this.podcastId,
    this.guid,
    required this.stableIdentity,
    required this.title,
    this.description,
    this.htmlDescription,
    required this.enclosureUrl,
    this.enclosureMimeType,
    this.enclosureLengthBytes,
    this.publishedAt,
    this.durationMs,
    this.artworkUrl,
    this.author,
    this.episodeNumber,
    this.seasonNumber,
    this.isExplicit,
    this.chaptersUrl,
    this.transcriptUrl,
    this.transcriptMimeType,
    this.videoUrl,
    required this.isStarred,
    required this.firstSeenAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['podcast_id'] = Variable<String>(podcastId);
    if (!nullToAbsent || guid != null) {
      map['guid'] = Variable<String>(guid);
    }
    map['stable_identity'] = Variable<String>(stableIdentity);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || htmlDescription != null) {
      map['html_description'] = Variable<String>(htmlDescription);
    }
    map['enclosure_url'] = Variable<String>(enclosureUrl);
    if (!nullToAbsent || enclosureMimeType != null) {
      map['enclosure_mime_type'] = Variable<String>(enclosureMimeType);
    }
    if (!nullToAbsent || enclosureLengthBytes != null) {
      map['enclosure_length_bytes'] = Variable<int>(enclosureLengthBytes);
    }
    if (!nullToAbsent || publishedAt != null) {
      map['published_at'] = Variable<DateTime>(publishedAt);
    }
    if (!nullToAbsent || durationMs != null) {
      map['duration_ms'] = Variable<int>(durationMs);
    }
    if (!nullToAbsent || artworkUrl != null) {
      map['artwork_url'] = Variable<String>(artworkUrl);
    }
    if (!nullToAbsent || author != null) {
      map['author'] = Variable<String>(author);
    }
    if (!nullToAbsent || episodeNumber != null) {
      map['episode_number'] = Variable<int>(episodeNumber);
    }
    if (!nullToAbsent || seasonNumber != null) {
      map['season_number'] = Variable<int>(seasonNumber);
    }
    if (!nullToAbsent || isExplicit != null) {
      map['is_explicit'] = Variable<bool>(isExplicit);
    }
    if (!nullToAbsent || chaptersUrl != null) {
      map['chapters_url'] = Variable<String>(chaptersUrl);
    }
    if (!nullToAbsent || transcriptUrl != null) {
      map['transcript_url'] = Variable<String>(transcriptUrl);
    }
    if (!nullToAbsent || transcriptMimeType != null) {
      map['transcript_mime_type'] = Variable<String>(transcriptMimeType);
    }
    if (!nullToAbsent || videoUrl != null) {
      map['video_url'] = Variable<String>(videoUrl);
    }
    map['is_starred'] = Variable<bool>(isStarred);
    map['first_seen_at'] = Variable<DateTime>(firstSeenAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  EpisodesTableCompanion toCompanion(bool nullToAbsent) {
    return EpisodesTableCompanion(
      id: Value(id),
      podcastId: Value(podcastId),
      guid: guid == null && nullToAbsent ? const Value.absent() : Value(guid),
      stableIdentity: Value(stableIdentity),
      title: Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      htmlDescription: htmlDescription == null && nullToAbsent
          ? const Value.absent()
          : Value(htmlDescription),
      enclosureUrl: Value(enclosureUrl),
      enclosureMimeType: enclosureMimeType == null && nullToAbsent
          ? const Value.absent()
          : Value(enclosureMimeType),
      enclosureLengthBytes: enclosureLengthBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(enclosureLengthBytes),
      publishedAt: publishedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(publishedAt),
      durationMs: durationMs == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMs),
      artworkUrl: artworkUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(artworkUrl),
      author: author == null && nullToAbsent
          ? const Value.absent()
          : Value(author),
      episodeNumber: episodeNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(episodeNumber),
      seasonNumber: seasonNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(seasonNumber),
      isExplicit: isExplicit == null && nullToAbsent
          ? const Value.absent()
          : Value(isExplicit),
      chaptersUrl: chaptersUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(chaptersUrl),
      transcriptUrl: transcriptUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(transcriptUrl),
      transcriptMimeType: transcriptMimeType == null && nullToAbsent
          ? const Value.absent()
          : Value(transcriptMimeType),
      videoUrl: videoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(videoUrl),
      isStarred: Value(isStarred),
      firstSeenAt: Value(firstSeenAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory EpisodesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EpisodesTableData(
      id: serializer.fromJson<String>(json['id']),
      podcastId: serializer.fromJson<String>(json['podcastId']),
      guid: serializer.fromJson<String?>(json['guid']),
      stableIdentity: serializer.fromJson<String>(json['stableIdentity']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
      htmlDescription: serializer.fromJson<String?>(json['htmlDescription']),
      enclosureUrl: serializer.fromJson<String>(json['enclosureUrl']),
      enclosureMimeType: serializer.fromJson<String?>(
        json['enclosureMimeType'],
      ),
      enclosureLengthBytes: serializer.fromJson<int?>(
        json['enclosureLengthBytes'],
      ),
      publishedAt: serializer.fromJson<DateTime?>(json['publishedAt']),
      durationMs: serializer.fromJson<int?>(json['durationMs']),
      artworkUrl: serializer.fromJson<String?>(json['artworkUrl']),
      author: serializer.fromJson<String?>(json['author']),
      episodeNumber: serializer.fromJson<int?>(json['episodeNumber']),
      seasonNumber: serializer.fromJson<int?>(json['seasonNumber']),
      isExplicit: serializer.fromJson<bool?>(json['isExplicit']),
      chaptersUrl: serializer.fromJson<String?>(json['chaptersUrl']),
      transcriptUrl: serializer.fromJson<String?>(json['transcriptUrl']),
      transcriptMimeType: serializer.fromJson<String?>(
        json['transcriptMimeType'],
      ),
      videoUrl: serializer.fromJson<String?>(json['videoUrl']),
      isStarred: serializer.fromJson<bool>(json['isStarred']),
      firstSeenAt: serializer.fromJson<DateTime>(json['firstSeenAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'podcastId': serializer.toJson<String>(podcastId),
      'guid': serializer.toJson<String?>(guid),
      'stableIdentity': serializer.toJson<String>(stableIdentity),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String?>(description),
      'htmlDescription': serializer.toJson<String?>(htmlDescription),
      'enclosureUrl': serializer.toJson<String>(enclosureUrl),
      'enclosureMimeType': serializer.toJson<String?>(enclosureMimeType),
      'enclosureLengthBytes': serializer.toJson<int?>(enclosureLengthBytes),
      'publishedAt': serializer.toJson<DateTime?>(publishedAt),
      'durationMs': serializer.toJson<int?>(durationMs),
      'artworkUrl': serializer.toJson<String?>(artworkUrl),
      'author': serializer.toJson<String?>(author),
      'episodeNumber': serializer.toJson<int?>(episodeNumber),
      'seasonNumber': serializer.toJson<int?>(seasonNumber),
      'isExplicit': serializer.toJson<bool?>(isExplicit),
      'chaptersUrl': serializer.toJson<String?>(chaptersUrl),
      'transcriptUrl': serializer.toJson<String?>(transcriptUrl),
      'transcriptMimeType': serializer.toJson<String?>(transcriptMimeType),
      'videoUrl': serializer.toJson<String?>(videoUrl),
      'isStarred': serializer.toJson<bool>(isStarred),
      'firstSeenAt': serializer.toJson<DateTime>(firstSeenAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  EpisodesTableData copyWith({
    String? id,
    String? podcastId,
    Value<String?> guid = const Value.absent(),
    String? stableIdentity,
    String? title,
    Value<String?> description = const Value.absent(),
    Value<String?> htmlDescription = const Value.absent(),
    String? enclosureUrl,
    Value<String?> enclosureMimeType = const Value.absent(),
    Value<int?> enclosureLengthBytes = const Value.absent(),
    Value<DateTime?> publishedAt = const Value.absent(),
    Value<int?> durationMs = const Value.absent(),
    Value<String?> artworkUrl = const Value.absent(),
    Value<String?> author = const Value.absent(),
    Value<int?> episodeNumber = const Value.absent(),
    Value<int?> seasonNumber = const Value.absent(),
    Value<bool?> isExplicit = const Value.absent(),
    Value<String?> chaptersUrl = const Value.absent(),
    Value<String?> transcriptUrl = const Value.absent(),
    Value<String?> transcriptMimeType = const Value.absent(),
    Value<String?> videoUrl = const Value.absent(),
    bool? isStarred,
    DateTime? firstSeenAt,
    DateTime? updatedAt,
  }) => EpisodesTableData(
    id: id ?? this.id,
    podcastId: podcastId ?? this.podcastId,
    guid: guid.present ? guid.value : this.guid,
    stableIdentity: stableIdentity ?? this.stableIdentity,
    title: title ?? this.title,
    description: description.present ? description.value : this.description,
    htmlDescription: htmlDescription.present
        ? htmlDescription.value
        : this.htmlDescription,
    enclosureUrl: enclosureUrl ?? this.enclosureUrl,
    enclosureMimeType: enclosureMimeType.present
        ? enclosureMimeType.value
        : this.enclosureMimeType,
    enclosureLengthBytes: enclosureLengthBytes.present
        ? enclosureLengthBytes.value
        : this.enclosureLengthBytes,
    publishedAt: publishedAt.present ? publishedAt.value : this.publishedAt,
    durationMs: durationMs.present ? durationMs.value : this.durationMs,
    artworkUrl: artworkUrl.present ? artworkUrl.value : this.artworkUrl,
    author: author.present ? author.value : this.author,
    episodeNumber: episodeNumber.present
        ? episodeNumber.value
        : this.episodeNumber,
    seasonNumber: seasonNumber.present ? seasonNumber.value : this.seasonNumber,
    isExplicit: isExplicit.present ? isExplicit.value : this.isExplicit,
    chaptersUrl: chaptersUrl.present ? chaptersUrl.value : this.chaptersUrl,
    transcriptUrl: transcriptUrl.present
        ? transcriptUrl.value
        : this.transcriptUrl,
    transcriptMimeType: transcriptMimeType.present
        ? transcriptMimeType.value
        : this.transcriptMimeType,
    videoUrl: videoUrl.present ? videoUrl.value : this.videoUrl,
    isStarred: isStarred ?? this.isStarred,
    firstSeenAt: firstSeenAt ?? this.firstSeenAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  EpisodesTableData copyWithCompanion(EpisodesTableCompanion data) {
    return EpisodesTableData(
      id: data.id.present ? data.id.value : this.id,
      podcastId: data.podcastId.present ? data.podcastId.value : this.podcastId,
      guid: data.guid.present ? data.guid.value : this.guid,
      stableIdentity: data.stableIdentity.present
          ? data.stableIdentity.value
          : this.stableIdentity,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      htmlDescription: data.htmlDescription.present
          ? data.htmlDescription.value
          : this.htmlDescription,
      enclosureUrl: data.enclosureUrl.present
          ? data.enclosureUrl.value
          : this.enclosureUrl,
      enclosureMimeType: data.enclosureMimeType.present
          ? data.enclosureMimeType.value
          : this.enclosureMimeType,
      enclosureLengthBytes: data.enclosureLengthBytes.present
          ? data.enclosureLengthBytes.value
          : this.enclosureLengthBytes,
      publishedAt: data.publishedAt.present
          ? data.publishedAt.value
          : this.publishedAt,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      artworkUrl: data.artworkUrl.present
          ? data.artworkUrl.value
          : this.artworkUrl,
      author: data.author.present ? data.author.value : this.author,
      episodeNumber: data.episodeNumber.present
          ? data.episodeNumber.value
          : this.episodeNumber,
      seasonNumber: data.seasonNumber.present
          ? data.seasonNumber.value
          : this.seasonNumber,
      isExplicit: data.isExplicit.present
          ? data.isExplicit.value
          : this.isExplicit,
      chaptersUrl: data.chaptersUrl.present
          ? data.chaptersUrl.value
          : this.chaptersUrl,
      transcriptUrl: data.transcriptUrl.present
          ? data.transcriptUrl.value
          : this.transcriptUrl,
      transcriptMimeType: data.transcriptMimeType.present
          ? data.transcriptMimeType.value
          : this.transcriptMimeType,
      videoUrl: data.videoUrl.present ? data.videoUrl.value : this.videoUrl,
      isStarred: data.isStarred.present ? data.isStarred.value : this.isStarred,
      firstSeenAt: data.firstSeenAt.present
          ? data.firstSeenAt.value
          : this.firstSeenAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EpisodesTableData(')
          ..write('id: $id, ')
          ..write('podcastId: $podcastId, ')
          ..write('guid: $guid, ')
          ..write('stableIdentity: $stableIdentity, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('htmlDescription: $htmlDescription, ')
          ..write('enclosureUrl: $enclosureUrl, ')
          ..write('enclosureMimeType: $enclosureMimeType, ')
          ..write('enclosureLengthBytes: $enclosureLengthBytes, ')
          ..write('publishedAt: $publishedAt, ')
          ..write('durationMs: $durationMs, ')
          ..write('artworkUrl: $artworkUrl, ')
          ..write('author: $author, ')
          ..write('episodeNumber: $episodeNumber, ')
          ..write('seasonNumber: $seasonNumber, ')
          ..write('isExplicit: $isExplicit, ')
          ..write('chaptersUrl: $chaptersUrl, ')
          ..write('transcriptUrl: $transcriptUrl, ')
          ..write('transcriptMimeType: $transcriptMimeType, ')
          ..write('videoUrl: $videoUrl, ')
          ..write('isStarred: $isStarred, ')
          ..write('firstSeenAt: $firstSeenAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    podcastId,
    guid,
    stableIdentity,
    title,
    description,
    htmlDescription,
    enclosureUrl,
    enclosureMimeType,
    enclosureLengthBytes,
    publishedAt,
    durationMs,
    artworkUrl,
    author,
    episodeNumber,
    seasonNumber,
    isExplicit,
    chaptersUrl,
    transcriptUrl,
    transcriptMimeType,
    videoUrl,
    isStarred,
    firstSeenAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EpisodesTableData &&
          other.id == this.id &&
          other.podcastId == this.podcastId &&
          other.guid == this.guid &&
          other.stableIdentity == this.stableIdentity &&
          other.title == this.title &&
          other.description == this.description &&
          other.htmlDescription == this.htmlDescription &&
          other.enclosureUrl == this.enclosureUrl &&
          other.enclosureMimeType == this.enclosureMimeType &&
          other.enclosureLengthBytes == this.enclosureLengthBytes &&
          other.publishedAt == this.publishedAt &&
          other.durationMs == this.durationMs &&
          other.artworkUrl == this.artworkUrl &&
          other.author == this.author &&
          other.episodeNumber == this.episodeNumber &&
          other.seasonNumber == this.seasonNumber &&
          other.isExplicit == this.isExplicit &&
          other.chaptersUrl == this.chaptersUrl &&
          other.transcriptUrl == this.transcriptUrl &&
          other.transcriptMimeType == this.transcriptMimeType &&
          other.videoUrl == this.videoUrl &&
          other.isStarred == this.isStarred &&
          other.firstSeenAt == this.firstSeenAt &&
          other.updatedAt == this.updatedAt);
}

class EpisodesTableCompanion extends UpdateCompanion<EpisodesTableData> {
  final Value<String> id;
  final Value<String> podcastId;
  final Value<String?> guid;
  final Value<String> stableIdentity;
  final Value<String> title;
  final Value<String?> description;
  final Value<String?> htmlDescription;
  final Value<String> enclosureUrl;
  final Value<String?> enclosureMimeType;
  final Value<int?> enclosureLengthBytes;
  final Value<DateTime?> publishedAt;
  final Value<int?> durationMs;
  final Value<String?> artworkUrl;
  final Value<String?> author;
  final Value<int?> episodeNumber;
  final Value<int?> seasonNumber;
  final Value<bool?> isExplicit;
  final Value<String?> chaptersUrl;
  final Value<String?> transcriptUrl;
  final Value<String?> transcriptMimeType;
  final Value<String?> videoUrl;
  final Value<bool> isStarred;
  final Value<DateTime> firstSeenAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const EpisodesTableCompanion({
    this.id = const Value.absent(),
    this.podcastId = const Value.absent(),
    this.guid = const Value.absent(),
    this.stableIdentity = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.htmlDescription = const Value.absent(),
    this.enclosureUrl = const Value.absent(),
    this.enclosureMimeType = const Value.absent(),
    this.enclosureLengthBytes = const Value.absent(),
    this.publishedAt = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.artworkUrl = const Value.absent(),
    this.author = const Value.absent(),
    this.episodeNumber = const Value.absent(),
    this.seasonNumber = const Value.absent(),
    this.isExplicit = const Value.absent(),
    this.chaptersUrl = const Value.absent(),
    this.transcriptUrl = const Value.absent(),
    this.transcriptMimeType = const Value.absent(),
    this.videoUrl = const Value.absent(),
    this.isStarred = const Value.absent(),
    this.firstSeenAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EpisodesTableCompanion.insert({
    required String id,
    required String podcastId,
    this.guid = const Value.absent(),
    required String stableIdentity,
    required String title,
    this.description = const Value.absent(),
    this.htmlDescription = const Value.absent(),
    required String enclosureUrl,
    this.enclosureMimeType = const Value.absent(),
    this.enclosureLengthBytes = const Value.absent(),
    this.publishedAt = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.artworkUrl = const Value.absent(),
    this.author = const Value.absent(),
    this.episodeNumber = const Value.absent(),
    this.seasonNumber = const Value.absent(),
    this.isExplicit = const Value.absent(),
    this.chaptersUrl = const Value.absent(),
    this.transcriptUrl = const Value.absent(),
    this.transcriptMimeType = const Value.absent(),
    this.videoUrl = const Value.absent(),
    this.isStarred = const Value.absent(),
    required DateTime firstSeenAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       podcastId = Value(podcastId),
       stableIdentity = Value(stableIdentity),
       title = Value(title),
       enclosureUrl = Value(enclosureUrl),
       firstSeenAt = Value(firstSeenAt),
       updatedAt = Value(updatedAt);
  static Insertable<EpisodesTableData> custom({
    Expression<String>? id,
    Expression<String>? podcastId,
    Expression<String>? guid,
    Expression<String>? stableIdentity,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? htmlDescription,
    Expression<String>? enclosureUrl,
    Expression<String>? enclosureMimeType,
    Expression<int>? enclosureLengthBytes,
    Expression<DateTime>? publishedAt,
    Expression<int>? durationMs,
    Expression<String>? artworkUrl,
    Expression<String>? author,
    Expression<int>? episodeNumber,
    Expression<int>? seasonNumber,
    Expression<bool>? isExplicit,
    Expression<String>? chaptersUrl,
    Expression<String>? transcriptUrl,
    Expression<String>? transcriptMimeType,
    Expression<String>? videoUrl,
    Expression<bool>? isStarred,
    Expression<DateTime>? firstSeenAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (podcastId != null) 'podcast_id': podcastId,
      if (guid != null) 'guid': guid,
      if (stableIdentity != null) 'stable_identity': stableIdentity,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (htmlDescription != null) 'html_description': htmlDescription,
      if (enclosureUrl != null) 'enclosure_url': enclosureUrl,
      if (enclosureMimeType != null) 'enclosure_mime_type': enclosureMimeType,
      if (enclosureLengthBytes != null)
        'enclosure_length_bytes': enclosureLengthBytes,
      if (publishedAt != null) 'published_at': publishedAt,
      if (durationMs != null) 'duration_ms': durationMs,
      if (artworkUrl != null) 'artwork_url': artworkUrl,
      if (author != null) 'author': author,
      if (episodeNumber != null) 'episode_number': episodeNumber,
      if (seasonNumber != null) 'season_number': seasonNumber,
      if (isExplicit != null) 'is_explicit': isExplicit,
      if (chaptersUrl != null) 'chapters_url': chaptersUrl,
      if (transcriptUrl != null) 'transcript_url': transcriptUrl,
      if (transcriptMimeType != null)
        'transcript_mime_type': transcriptMimeType,
      if (videoUrl != null) 'video_url': videoUrl,
      if (isStarred != null) 'is_starred': isStarred,
      if (firstSeenAt != null) 'first_seen_at': firstSeenAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EpisodesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? podcastId,
    Value<String?>? guid,
    Value<String>? stableIdentity,
    Value<String>? title,
    Value<String?>? description,
    Value<String?>? htmlDescription,
    Value<String>? enclosureUrl,
    Value<String?>? enclosureMimeType,
    Value<int?>? enclosureLengthBytes,
    Value<DateTime?>? publishedAt,
    Value<int?>? durationMs,
    Value<String?>? artworkUrl,
    Value<String?>? author,
    Value<int?>? episodeNumber,
    Value<int?>? seasonNumber,
    Value<bool?>? isExplicit,
    Value<String?>? chaptersUrl,
    Value<String?>? transcriptUrl,
    Value<String?>? transcriptMimeType,
    Value<String?>? videoUrl,
    Value<bool>? isStarred,
    Value<DateTime>? firstSeenAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return EpisodesTableCompanion(
      id: id ?? this.id,
      podcastId: podcastId ?? this.podcastId,
      guid: guid ?? this.guid,
      stableIdentity: stableIdentity ?? this.stableIdentity,
      title: title ?? this.title,
      description: description ?? this.description,
      htmlDescription: htmlDescription ?? this.htmlDescription,
      enclosureUrl: enclosureUrl ?? this.enclosureUrl,
      enclosureMimeType: enclosureMimeType ?? this.enclosureMimeType,
      enclosureLengthBytes: enclosureLengthBytes ?? this.enclosureLengthBytes,
      publishedAt: publishedAt ?? this.publishedAt,
      durationMs: durationMs ?? this.durationMs,
      artworkUrl: artworkUrl ?? this.artworkUrl,
      author: author ?? this.author,
      episodeNumber: episodeNumber ?? this.episodeNumber,
      seasonNumber: seasonNumber ?? this.seasonNumber,
      isExplicit: isExplicit ?? this.isExplicit,
      chaptersUrl: chaptersUrl ?? this.chaptersUrl,
      transcriptUrl: transcriptUrl ?? this.transcriptUrl,
      transcriptMimeType: transcriptMimeType ?? this.transcriptMimeType,
      videoUrl: videoUrl ?? this.videoUrl,
      isStarred: isStarred ?? this.isStarred,
      firstSeenAt: firstSeenAt ?? this.firstSeenAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (podcastId.present) {
      map['podcast_id'] = Variable<String>(podcastId.value);
    }
    if (guid.present) {
      map['guid'] = Variable<String>(guid.value);
    }
    if (stableIdentity.present) {
      map['stable_identity'] = Variable<String>(stableIdentity.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (htmlDescription.present) {
      map['html_description'] = Variable<String>(htmlDescription.value);
    }
    if (enclosureUrl.present) {
      map['enclosure_url'] = Variable<String>(enclosureUrl.value);
    }
    if (enclosureMimeType.present) {
      map['enclosure_mime_type'] = Variable<String>(enclosureMimeType.value);
    }
    if (enclosureLengthBytes.present) {
      map['enclosure_length_bytes'] = Variable<int>(enclosureLengthBytes.value);
    }
    if (publishedAt.present) {
      map['published_at'] = Variable<DateTime>(publishedAt.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (artworkUrl.present) {
      map['artwork_url'] = Variable<String>(artworkUrl.value);
    }
    if (author.present) {
      map['author'] = Variable<String>(author.value);
    }
    if (episodeNumber.present) {
      map['episode_number'] = Variable<int>(episodeNumber.value);
    }
    if (seasonNumber.present) {
      map['season_number'] = Variable<int>(seasonNumber.value);
    }
    if (isExplicit.present) {
      map['is_explicit'] = Variable<bool>(isExplicit.value);
    }
    if (chaptersUrl.present) {
      map['chapters_url'] = Variable<String>(chaptersUrl.value);
    }
    if (transcriptUrl.present) {
      map['transcript_url'] = Variable<String>(transcriptUrl.value);
    }
    if (transcriptMimeType.present) {
      map['transcript_mime_type'] = Variable<String>(transcriptMimeType.value);
    }
    if (videoUrl.present) {
      map['video_url'] = Variable<String>(videoUrl.value);
    }
    if (isStarred.present) {
      map['is_starred'] = Variable<bool>(isStarred.value);
    }
    if (firstSeenAt.present) {
      map['first_seen_at'] = Variable<DateTime>(firstSeenAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EpisodesTableCompanion(')
          ..write('id: $id, ')
          ..write('podcastId: $podcastId, ')
          ..write('guid: $guid, ')
          ..write('stableIdentity: $stableIdentity, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('htmlDescription: $htmlDescription, ')
          ..write('enclosureUrl: $enclosureUrl, ')
          ..write('enclosureMimeType: $enclosureMimeType, ')
          ..write('enclosureLengthBytes: $enclosureLengthBytes, ')
          ..write('publishedAt: $publishedAt, ')
          ..write('durationMs: $durationMs, ')
          ..write('artworkUrl: $artworkUrl, ')
          ..write('author: $author, ')
          ..write('episodeNumber: $episodeNumber, ')
          ..write('seasonNumber: $seasonNumber, ')
          ..write('isExplicit: $isExplicit, ')
          ..write('chaptersUrl: $chaptersUrl, ')
          ..write('transcriptUrl: $transcriptUrl, ')
          ..write('transcriptMimeType: $transcriptMimeType, ')
          ..write('videoUrl: $videoUrl, ')
          ..write('isStarred: $isStarred, ')
          ..write('firstSeenAt: $firstSeenAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EpisodeChaptersTableTable extends EpisodeChaptersTable
    with TableInfo<$EpisodeChaptersTableTable, EpisodeChaptersTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EpisodeChaptersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _episodeIdMeta = const VerificationMeta(
    'episodeId',
  );
  @override
  late final GeneratedColumn<String> episodeId = GeneratedColumn<String>(
    'episode_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES episodes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionIndexMeta = const VerificationMeta(
    'positionIndex',
  );
  @override
  late final GeneratedColumn<int> positionIndex = GeneratedColumn<int>(
    'position_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startMsMeta = const VerificationMeta(
    'startMs',
  );
  @override
  late final GeneratedColumn<int> startMs = GeneratedColumn<int>(
    'start_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isSkippedMeta = const VerificationMeta(
    'isSkipped',
  );
  @override
  late final GeneratedColumn<bool> isSkipped = GeneratedColumn<bool>(
    'is_skipped',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_skipped" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    episodeId,
    positionIndex,
    startMs,
    title,
    url,
    imageUrl,
    isSkipped,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'episode_chapters';
  @override
  VerificationContext validateIntegrity(
    Insertable<EpisodeChaptersTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('episode_id')) {
      context.handle(
        _episodeIdMeta,
        episodeId.isAcceptableOrUnknown(data['episode_id']!, _episodeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_episodeIdMeta);
    }
    if (data.containsKey('position_index')) {
      context.handle(
        _positionIndexMeta,
        positionIndex.isAcceptableOrUnknown(
          data['position_index']!,
          _positionIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_positionIndexMeta);
    }
    if (data.containsKey('start_ms')) {
      context.handle(
        _startMsMeta,
        startMs.isAcceptableOrUnknown(data['start_ms']!, _startMsMeta),
      );
    } else if (isInserting) {
      context.missing(_startMsMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('is_skipped')) {
      context.handle(
        _isSkippedMeta,
        isSkipped.isAcceptableOrUnknown(data['is_skipped']!, _isSkippedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EpisodeChaptersTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EpisodeChaptersTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      episodeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}episode_id'],
      )!,
      positionIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position_index'],
      )!,
      startMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_ms'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      ),
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      isSkipped: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_skipped'],
      )!,
    );
  }

  @override
  $EpisodeChaptersTableTable createAlias(String alias) {
    return $EpisodeChaptersTableTable(attachedDatabase, alias);
  }
}

class EpisodeChaptersTableData extends DataClass
    implements Insertable<EpisodeChaptersTableData> {
  final int id;
  final String episodeId;
  final int positionIndex;
  final int startMs;
  final String title;
  final String? url;
  final String? imageUrl;
  final bool isSkipped;
  const EpisodeChaptersTableData({
    required this.id,
    required this.episodeId,
    required this.positionIndex,
    required this.startMs,
    required this.title,
    this.url,
    this.imageUrl,
    required this.isSkipped,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['episode_id'] = Variable<String>(episodeId);
    map['position_index'] = Variable<int>(positionIndex);
    map['start_ms'] = Variable<int>(startMs);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || url != null) {
      map['url'] = Variable<String>(url);
    }
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    map['is_skipped'] = Variable<bool>(isSkipped);
    return map;
  }

  EpisodeChaptersTableCompanion toCompanion(bool nullToAbsent) {
    return EpisodeChaptersTableCompanion(
      id: Value(id),
      episodeId: Value(episodeId),
      positionIndex: Value(positionIndex),
      startMs: Value(startMs),
      title: Value(title),
      url: url == null && nullToAbsent ? const Value.absent() : Value(url),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      isSkipped: Value(isSkipped),
    );
  }

  factory EpisodeChaptersTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EpisodeChaptersTableData(
      id: serializer.fromJson<int>(json['id']),
      episodeId: serializer.fromJson<String>(json['episodeId']),
      positionIndex: serializer.fromJson<int>(json['positionIndex']),
      startMs: serializer.fromJson<int>(json['startMs']),
      title: serializer.fromJson<String>(json['title']),
      url: serializer.fromJson<String?>(json['url']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      isSkipped: serializer.fromJson<bool>(json['isSkipped']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'episodeId': serializer.toJson<String>(episodeId),
      'positionIndex': serializer.toJson<int>(positionIndex),
      'startMs': serializer.toJson<int>(startMs),
      'title': serializer.toJson<String>(title),
      'url': serializer.toJson<String?>(url),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'isSkipped': serializer.toJson<bool>(isSkipped),
    };
  }

  EpisodeChaptersTableData copyWith({
    int? id,
    String? episodeId,
    int? positionIndex,
    int? startMs,
    String? title,
    Value<String?> url = const Value.absent(),
    Value<String?> imageUrl = const Value.absent(),
    bool? isSkipped,
  }) => EpisodeChaptersTableData(
    id: id ?? this.id,
    episodeId: episodeId ?? this.episodeId,
    positionIndex: positionIndex ?? this.positionIndex,
    startMs: startMs ?? this.startMs,
    title: title ?? this.title,
    url: url.present ? url.value : this.url,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    isSkipped: isSkipped ?? this.isSkipped,
  );
  EpisodeChaptersTableData copyWithCompanion(
    EpisodeChaptersTableCompanion data,
  ) {
    return EpisodeChaptersTableData(
      id: data.id.present ? data.id.value : this.id,
      episodeId: data.episodeId.present ? data.episodeId.value : this.episodeId,
      positionIndex: data.positionIndex.present
          ? data.positionIndex.value
          : this.positionIndex,
      startMs: data.startMs.present ? data.startMs.value : this.startMs,
      title: data.title.present ? data.title.value : this.title,
      url: data.url.present ? data.url.value : this.url,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      isSkipped: data.isSkipped.present ? data.isSkipped.value : this.isSkipped,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EpisodeChaptersTableData(')
          ..write('id: $id, ')
          ..write('episodeId: $episodeId, ')
          ..write('positionIndex: $positionIndex, ')
          ..write('startMs: $startMs, ')
          ..write('title: $title, ')
          ..write('url: $url, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('isSkipped: $isSkipped')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    episodeId,
    positionIndex,
    startMs,
    title,
    url,
    imageUrl,
    isSkipped,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EpisodeChaptersTableData &&
          other.id == this.id &&
          other.episodeId == this.episodeId &&
          other.positionIndex == this.positionIndex &&
          other.startMs == this.startMs &&
          other.title == this.title &&
          other.url == this.url &&
          other.imageUrl == this.imageUrl &&
          other.isSkipped == this.isSkipped);
}

class EpisodeChaptersTableCompanion
    extends UpdateCompanion<EpisodeChaptersTableData> {
  final Value<int> id;
  final Value<String> episodeId;
  final Value<int> positionIndex;
  final Value<int> startMs;
  final Value<String> title;
  final Value<String?> url;
  final Value<String?> imageUrl;
  final Value<bool> isSkipped;
  const EpisodeChaptersTableCompanion({
    this.id = const Value.absent(),
    this.episodeId = const Value.absent(),
    this.positionIndex = const Value.absent(),
    this.startMs = const Value.absent(),
    this.title = const Value.absent(),
    this.url = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.isSkipped = const Value.absent(),
  });
  EpisodeChaptersTableCompanion.insert({
    this.id = const Value.absent(),
    required String episodeId,
    required int positionIndex,
    required int startMs,
    required String title,
    this.url = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.isSkipped = const Value.absent(),
  }) : episodeId = Value(episodeId),
       positionIndex = Value(positionIndex),
       startMs = Value(startMs),
       title = Value(title);
  static Insertable<EpisodeChaptersTableData> custom({
    Expression<int>? id,
    Expression<String>? episodeId,
    Expression<int>? positionIndex,
    Expression<int>? startMs,
    Expression<String>? title,
    Expression<String>? url,
    Expression<String>? imageUrl,
    Expression<bool>? isSkipped,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (episodeId != null) 'episode_id': episodeId,
      if (positionIndex != null) 'position_index': positionIndex,
      if (startMs != null) 'start_ms': startMs,
      if (title != null) 'title': title,
      if (url != null) 'url': url,
      if (imageUrl != null) 'image_url': imageUrl,
      if (isSkipped != null) 'is_skipped': isSkipped,
    });
  }

  EpisodeChaptersTableCompanion copyWith({
    Value<int>? id,
    Value<String>? episodeId,
    Value<int>? positionIndex,
    Value<int>? startMs,
    Value<String>? title,
    Value<String?>? url,
    Value<String?>? imageUrl,
    Value<bool>? isSkipped,
  }) {
    return EpisodeChaptersTableCompanion(
      id: id ?? this.id,
      episodeId: episodeId ?? this.episodeId,
      positionIndex: positionIndex ?? this.positionIndex,
      startMs: startMs ?? this.startMs,
      title: title ?? this.title,
      url: url ?? this.url,
      imageUrl: imageUrl ?? this.imageUrl,
      isSkipped: isSkipped ?? this.isSkipped,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (episodeId.present) {
      map['episode_id'] = Variable<String>(episodeId.value);
    }
    if (positionIndex.present) {
      map['position_index'] = Variable<int>(positionIndex.value);
    }
    if (startMs.present) {
      map['start_ms'] = Variable<int>(startMs.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (isSkipped.present) {
      map['is_skipped'] = Variable<bool>(isSkipped.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EpisodeChaptersTableCompanion(')
          ..write('id: $id, ')
          ..write('episodeId: $episodeId, ')
          ..write('positionIndex: $positionIndex, ')
          ..write('startMs: $startMs, ')
          ..write('title: $title, ')
          ..write('url: $url, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('isSkipped: $isSkipped')
          ..write(')'))
        .toString();
  }
}

class $EpisodeBookmarksTableTable extends EpisodeBookmarksTable
    with TableInfo<$EpisodeBookmarksTableTable, EpisodeBookmarksTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EpisodeBookmarksTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _episodeIdMeta = const VerificationMeta(
    'episodeId',
  );
  @override
  late final GeneratedColumn<String> episodeId = GeneratedColumn<String>(
    'episode_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES episodes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMsMeta = const VerificationMeta(
    'positionMs',
  );
  @override
  late final GeneratedColumn<int> positionMs = GeneratedColumn<int>(
    'position_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    episodeId,
    positionMs,
    note,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'episode_bookmarks';
  @override
  VerificationContext validateIntegrity(
    Insertable<EpisodeBookmarksTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('episode_id')) {
      context.handle(
        _episodeIdMeta,
        episodeId.isAcceptableOrUnknown(data['episode_id']!, _episodeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_episodeIdMeta);
    }
    if (data.containsKey('position_ms')) {
      context.handle(
        _positionMsMeta,
        positionMs.isAcceptableOrUnknown(data['position_ms']!, _positionMsMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMsMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EpisodeBookmarksTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EpisodeBookmarksTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      episodeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}episode_id'],
      )!,
      positionMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position_ms'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $EpisodeBookmarksTableTable createAlias(String alias) {
    return $EpisodeBookmarksTableTable(attachedDatabase, alias);
  }
}

class EpisodeBookmarksTableData extends DataClass
    implements Insertable<EpisodeBookmarksTableData> {
  final int id;
  final String episodeId;
  final int positionMs;
  final String? note;
  final DateTime createdAt;
  const EpisodeBookmarksTableData({
    required this.id,
    required this.episodeId,
    required this.positionMs,
    this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['episode_id'] = Variable<String>(episodeId);
    map['position_ms'] = Variable<int>(positionMs);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  EpisodeBookmarksTableCompanion toCompanion(bool nullToAbsent) {
    return EpisodeBookmarksTableCompanion(
      id: Value(id),
      episodeId: Value(episodeId),
      positionMs: Value(positionMs),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory EpisodeBookmarksTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EpisodeBookmarksTableData(
      id: serializer.fromJson<int>(json['id']),
      episodeId: serializer.fromJson<String>(json['episodeId']),
      positionMs: serializer.fromJson<int>(json['positionMs']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'episodeId': serializer.toJson<String>(episodeId),
      'positionMs': serializer.toJson<int>(positionMs),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  EpisodeBookmarksTableData copyWith({
    int? id,
    String? episodeId,
    int? positionMs,
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
  }) => EpisodeBookmarksTableData(
    id: id ?? this.id,
    episodeId: episodeId ?? this.episodeId,
    positionMs: positionMs ?? this.positionMs,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  EpisodeBookmarksTableData copyWithCompanion(
    EpisodeBookmarksTableCompanion data,
  ) {
    return EpisodeBookmarksTableData(
      id: data.id.present ? data.id.value : this.id,
      episodeId: data.episodeId.present ? data.episodeId.value : this.episodeId,
      positionMs: data.positionMs.present
          ? data.positionMs.value
          : this.positionMs,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EpisodeBookmarksTableData(')
          ..write('id: $id, ')
          ..write('episodeId: $episodeId, ')
          ..write('positionMs: $positionMs, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, episodeId, positionMs, note, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EpisodeBookmarksTableData &&
          other.id == this.id &&
          other.episodeId == this.episodeId &&
          other.positionMs == this.positionMs &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class EpisodeBookmarksTableCompanion
    extends UpdateCompanion<EpisodeBookmarksTableData> {
  final Value<int> id;
  final Value<String> episodeId;
  final Value<int> positionMs;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  const EpisodeBookmarksTableCompanion({
    this.id = const Value.absent(),
    this.episodeId = const Value.absent(),
    this.positionMs = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  EpisodeBookmarksTableCompanion.insert({
    this.id = const Value.absent(),
    required String episodeId,
    required int positionMs,
    this.note = const Value.absent(),
    required DateTime createdAt,
  }) : episodeId = Value(episodeId),
       positionMs = Value(positionMs),
       createdAt = Value(createdAt);
  static Insertable<EpisodeBookmarksTableData> custom({
    Expression<int>? id,
    Expression<String>? episodeId,
    Expression<int>? positionMs,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (episodeId != null) 'episode_id': episodeId,
      if (positionMs != null) 'position_ms': positionMs,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  EpisodeBookmarksTableCompanion copyWith({
    Value<int>? id,
    Value<String>? episodeId,
    Value<int>? positionMs,
    Value<String?>? note,
    Value<DateTime>? createdAt,
  }) {
    return EpisodeBookmarksTableCompanion(
      id: id ?? this.id,
      episodeId: episodeId ?? this.episodeId,
      positionMs: positionMs ?? this.positionMs,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (episodeId.present) {
      map['episode_id'] = Variable<String>(episodeId.value);
    }
    if (positionMs.present) {
      map['position_ms'] = Variable<int>(positionMs.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EpisodeBookmarksTableCompanion(')
          ..write('id: $id, ')
          ..write('episodeId: $episodeId, ')
          ..write('positionMs: $positionMs, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $PlaybackProgressTableTable extends PlaybackProgressTable
    with TableInfo<$PlaybackProgressTableTable, PlaybackProgressTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlaybackProgressTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _episodeIdMeta = const VerificationMeta(
    'episodeId',
  );
  @override
  late final GeneratedColumn<String> episodeId = GeneratedColumn<String>(
    'episode_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES episodes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMsMeta = const VerificationMeta(
    'positionMs',
  );
  @override
  late final GeneratedColumn<int> positionMs = GeneratedColumn<int>(
    'position_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastPlayedAtMeta = const VerificationMeta(
    'lastPlayedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastPlayedAt = GeneratedColumn<DateTime>(
    'last_played_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    episodeId,
    positionMs,
    durationMs,
    isCompleted,
    lastPlayedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'playback_progress';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlaybackProgressTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('episode_id')) {
      context.handle(
        _episodeIdMeta,
        episodeId.isAcceptableOrUnknown(data['episode_id']!, _episodeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_episodeIdMeta);
    }
    if (data.containsKey('position_ms')) {
      context.handle(
        _positionMsMeta,
        positionMs.isAcceptableOrUnknown(data['position_ms']!, _positionMsMeta),
      );
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    if (data.containsKey('last_played_at')) {
      context.handle(
        _lastPlayedAtMeta,
        lastPlayedAt.isAcceptableOrUnknown(
          data['last_played_at']!,
          _lastPlayedAtMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {episodeId};
  @override
  PlaybackProgressTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlaybackProgressTableData(
      episodeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}episode_id'],
      )!,
      positionMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position_ms'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      ),
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      lastPlayedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_played_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PlaybackProgressTableTable createAlias(String alias) {
    return $PlaybackProgressTableTable(attachedDatabase, alias);
  }
}

class PlaybackProgressTableData extends DataClass
    implements Insertable<PlaybackProgressTableData> {
  final String episodeId;
  final int positionMs;
  final int? durationMs;
  final bool isCompleted;
  final DateTime? lastPlayedAt;
  final DateTime updatedAt;
  const PlaybackProgressTableData({
    required this.episodeId,
    required this.positionMs,
    this.durationMs,
    required this.isCompleted,
    this.lastPlayedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['episode_id'] = Variable<String>(episodeId);
    map['position_ms'] = Variable<int>(positionMs);
    if (!nullToAbsent || durationMs != null) {
      map['duration_ms'] = Variable<int>(durationMs);
    }
    map['is_completed'] = Variable<bool>(isCompleted);
    if (!nullToAbsent || lastPlayedAt != null) {
      map['last_played_at'] = Variable<DateTime>(lastPlayedAt);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PlaybackProgressTableCompanion toCompanion(bool nullToAbsent) {
    return PlaybackProgressTableCompanion(
      episodeId: Value(episodeId),
      positionMs: Value(positionMs),
      durationMs: durationMs == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMs),
      isCompleted: Value(isCompleted),
      lastPlayedAt: lastPlayedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPlayedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PlaybackProgressTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlaybackProgressTableData(
      episodeId: serializer.fromJson<String>(json['episodeId']),
      positionMs: serializer.fromJson<int>(json['positionMs']),
      durationMs: serializer.fromJson<int?>(json['durationMs']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      lastPlayedAt: serializer.fromJson<DateTime?>(json['lastPlayedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'episodeId': serializer.toJson<String>(episodeId),
      'positionMs': serializer.toJson<int>(positionMs),
      'durationMs': serializer.toJson<int?>(durationMs),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'lastPlayedAt': serializer.toJson<DateTime?>(lastPlayedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PlaybackProgressTableData copyWith({
    String? episodeId,
    int? positionMs,
    Value<int?> durationMs = const Value.absent(),
    bool? isCompleted,
    Value<DateTime?> lastPlayedAt = const Value.absent(),
    DateTime? updatedAt,
  }) => PlaybackProgressTableData(
    episodeId: episodeId ?? this.episodeId,
    positionMs: positionMs ?? this.positionMs,
    durationMs: durationMs.present ? durationMs.value : this.durationMs,
    isCompleted: isCompleted ?? this.isCompleted,
    lastPlayedAt: lastPlayedAt.present ? lastPlayedAt.value : this.lastPlayedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PlaybackProgressTableData copyWithCompanion(
    PlaybackProgressTableCompanion data,
  ) {
    return PlaybackProgressTableData(
      episodeId: data.episodeId.present ? data.episodeId.value : this.episodeId,
      positionMs: data.positionMs.present
          ? data.positionMs.value
          : this.positionMs,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      lastPlayedAt: data.lastPlayedAt.present
          ? data.lastPlayedAt.value
          : this.lastPlayedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlaybackProgressTableData(')
          ..write('episodeId: $episodeId, ')
          ..write('positionMs: $positionMs, ')
          ..write('durationMs: $durationMs, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('lastPlayedAt: $lastPlayedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    episodeId,
    positionMs,
    durationMs,
    isCompleted,
    lastPlayedAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlaybackProgressTableData &&
          other.episodeId == this.episodeId &&
          other.positionMs == this.positionMs &&
          other.durationMs == this.durationMs &&
          other.isCompleted == this.isCompleted &&
          other.lastPlayedAt == this.lastPlayedAt &&
          other.updatedAt == this.updatedAt);
}

class PlaybackProgressTableCompanion
    extends UpdateCompanion<PlaybackProgressTableData> {
  final Value<String> episodeId;
  final Value<int> positionMs;
  final Value<int?> durationMs;
  final Value<bool> isCompleted;
  final Value<DateTime?> lastPlayedAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PlaybackProgressTableCompanion({
    this.episodeId = const Value.absent(),
    this.positionMs = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.lastPlayedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlaybackProgressTableCompanion.insert({
    required String episodeId,
    this.positionMs = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.lastPlayedAt = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : episodeId = Value(episodeId),
       updatedAt = Value(updatedAt);
  static Insertable<PlaybackProgressTableData> custom({
    Expression<String>? episodeId,
    Expression<int>? positionMs,
    Expression<int>? durationMs,
    Expression<bool>? isCompleted,
    Expression<DateTime>? lastPlayedAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (episodeId != null) 'episode_id': episodeId,
      if (positionMs != null) 'position_ms': positionMs,
      if (durationMs != null) 'duration_ms': durationMs,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (lastPlayedAt != null) 'last_played_at': lastPlayedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlaybackProgressTableCompanion copyWith({
    Value<String>? episodeId,
    Value<int>? positionMs,
    Value<int?>? durationMs,
    Value<bool>? isCompleted,
    Value<DateTime?>? lastPlayedAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return PlaybackProgressTableCompanion(
      episodeId: episodeId ?? this.episodeId,
      positionMs: positionMs ?? this.positionMs,
      durationMs: durationMs ?? this.durationMs,
      isCompleted: isCompleted ?? this.isCompleted,
      lastPlayedAt: lastPlayedAt ?? this.lastPlayedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (episodeId.present) {
      map['episode_id'] = Variable<String>(episodeId.value);
    }
    if (positionMs.present) {
      map['position_ms'] = Variable<int>(positionMs.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (lastPlayedAt.present) {
      map['last_played_at'] = Variable<DateTime>(lastPlayedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlaybackProgressTableCompanion(')
          ..write('episodeId: $episodeId, ')
          ..write('positionMs: $positionMs, ')
          ..write('durationMs: $durationMs, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('lastPlayedAt: $lastPlayedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlaybackQueueTableTable extends PlaybackQueueTable
    with TableInfo<$PlaybackQueueTableTable, PlaybackQueueTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlaybackQueueTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _episodeIdMeta = const VerificationMeta(
    'episodeId',
  );
  @override
  late final GeneratedColumn<String> episodeId = GeneratedColumn<String>(
    'episode_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES episodes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _queuePositionMeta = const VerificationMeta(
    'queuePosition',
  );
  @override
  late final GeneratedColumn<int> queuePosition = GeneratedColumn<int>(
    'queue_position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, episodeId, queuePosition, addedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'playback_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlaybackQueueTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('episode_id')) {
      context.handle(
        _episodeIdMeta,
        episodeId.isAcceptableOrUnknown(data['episode_id']!, _episodeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_episodeIdMeta);
    }
    if (data.containsKey('queue_position')) {
      context.handle(
        _queuePositionMeta,
        queuePosition.isAcceptableOrUnknown(
          data['queue_position']!,
          _queuePositionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_queuePositionMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlaybackQueueTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlaybackQueueTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      episodeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}episode_id'],
      )!,
      queuePosition: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}queue_position'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
    );
  }

  @override
  $PlaybackQueueTableTable createAlias(String alias) {
    return $PlaybackQueueTableTable(attachedDatabase, alias);
  }
}

class PlaybackQueueTableData extends DataClass
    implements Insertable<PlaybackQueueTableData> {
  final int id;
  final String episodeId;
  final int queuePosition;
  final DateTime addedAt;
  const PlaybackQueueTableData({
    required this.id,
    required this.episodeId,
    required this.queuePosition,
    required this.addedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['episode_id'] = Variable<String>(episodeId);
    map['queue_position'] = Variable<int>(queuePosition);
    map['added_at'] = Variable<DateTime>(addedAt);
    return map;
  }

  PlaybackQueueTableCompanion toCompanion(bool nullToAbsent) {
    return PlaybackQueueTableCompanion(
      id: Value(id),
      episodeId: Value(episodeId),
      queuePosition: Value(queuePosition),
      addedAt: Value(addedAt),
    );
  }

  factory PlaybackQueueTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlaybackQueueTableData(
      id: serializer.fromJson<int>(json['id']),
      episodeId: serializer.fromJson<String>(json['episodeId']),
      queuePosition: serializer.fromJson<int>(json['queuePosition']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'episodeId': serializer.toJson<String>(episodeId),
      'queuePosition': serializer.toJson<int>(queuePosition),
      'addedAt': serializer.toJson<DateTime>(addedAt),
    };
  }

  PlaybackQueueTableData copyWith({
    int? id,
    String? episodeId,
    int? queuePosition,
    DateTime? addedAt,
  }) => PlaybackQueueTableData(
    id: id ?? this.id,
    episodeId: episodeId ?? this.episodeId,
    queuePosition: queuePosition ?? this.queuePosition,
    addedAt: addedAt ?? this.addedAt,
  );
  PlaybackQueueTableData copyWithCompanion(PlaybackQueueTableCompanion data) {
    return PlaybackQueueTableData(
      id: data.id.present ? data.id.value : this.id,
      episodeId: data.episodeId.present ? data.episodeId.value : this.episodeId,
      queuePosition: data.queuePosition.present
          ? data.queuePosition.value
          : this.queuePosition,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlaybackQueueTableData(')
          ..write('id: $id, ')
          ..write('episodeId: $episodeId, ')
          ..write('queuePosition: $queuePosition, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, episodeId, queuePosition, addedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlaybackQueueTableData &&
          other.id == this.id &&
          other.episodeId == this.episodeId &&
          other.queuePosition == this.queuePosition &&
          other.addedAt == this.addedAt);
}

class PlaybackQueueTableCompanion
    extends UpdateCompanion<PlaybackQueueTableData> {
  final Value<int> id;
  final Value<String> episodeId;
  final Value<int> queuePosition;
  final Value<DateTime> addedAt;
  const PlaybackQueueTableCompanion({
    this.id = const Value.absent(),
    this.episodeId = const Value.absent(),
    this.queuePosition = const Value.absent(),
    this.addedAt = const Value.absent(),
  });
  PlaybackQueueTableCompanion.insert({
    this.id = const Value.absent(),
    required String episodeId,
    required int queuePosition,
    required DateTime addedAt,
  }) : episodeId = Value(episodeId),
       queuePosition = Value(queuePosition),
       addedAt = Value(addedAt);
  static Insertable<PlaybackQueueTableData> custom({
    Expression<int>? id,
    Expression<String>? episodeId,
    Expression<int>? queuePosition,
    Expression<DateTime>? addedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (episodeId != null) 'episode_id': episodeId,
      if (queuePosition != null) 'queue_position': queuePosition,
      if (addedAt != null) 'added_at': addedAt,
    });
  }

  PlaybackQueueTableCompanion copyWith({
    Value<int>? id,
    Value<String>? episodeId,
    Value<int>? queuePosition,
    Value<DateTime>? addedAt,
  }) {
    return PlaybackQueueTableCompanion(
      id: id ?? this.id,
      episodeId: episodeId ?? this.episodeId,
      queuePosition: queuePosition ?? this.queuePosition,
      addedAt: addedAt ?? this.addedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (episodeId.present) {
      map['episode_id'] = Variable<String>(episodeId.value);
    }
    if (queuePosition.present) {
      map['queue_position'] = Variable<int>(queuePosition.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlaybackQueueTableCompanion(')
          ..write('id: $id, ')
          ..write('episodeId: $episodeId, ')
          ..write('queuePosition: $queuePosition, ')
          ..write('addedAt: $addedAt')
          ..write(')'))
        .toString();
  }
}

class $DownloadsTableTable extends DownloadsTable
    with TableInfo<$DownloadsTableTable, DownloadsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DownloadsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _episodeIdMeta = const VerificationMeta(
    'episodeId',
  );
  @override
  late final GeneratedColumn<String> episodeId = GeneratedColumn<String>(
    'episode_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES episodes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localPathMeta = const VerificationMeta(
    'localPath',
  );
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
    'local_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bytesDownloadedMeta = const VerificationMeta(
    'bytesDownloaded',
  );
  @override
  late final GeneratedColumn<int> bytesDownloaded = GeneratedColumn<int>(
    'bytes_downloaded',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalBytesMeta = const VerificationMeta(
    'totalBytes',
  );
  @override
  late final GeneratedColumn<int> totalBytes = GeneratedColumn<int>(
    'total_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _errorMessageMeta = const VerificationMeta(
    'errorMessage',
  );
  @override
  late final GeneratedColumn<String> errorMessage = GeneratedColumn<String>(
    'error_message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    episodeId,
    status,
    localPath,
    bytesDownloaded,
    totalBytes,
    errorMessage,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'downloads';
  @override
  VerificationContext validateIntegrity(
    Insertable<DownloadsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('episode_id')) {
      context.handle(
        _episodeIdMeta,
        episodeId.isAcceptableOrUnknown(data['episode_id']!, _episodeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_episodeIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('local_path')) {
      context.handle(
        _localPathMeta,
        localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta),
      );
    }
    if (data.containsKey('bytes_downloaded')) {
      context.handle(
        _bytesDownloadedMeta,
        bytesDownloaded.isAcceptableOrUnknown(
          data['bytes_downloaded']!,
          _bytesDownloadedMeta,
        ),
      );
    }
    if (data.containsKey('total_bytes')) {
      context.handle(
        _totalBytesMeta,
        totalBytes.isAcceptableOrUnknown(data['total_bytes']!, _totalBytesMeta),
      );
    }
    if (data.containsKey('error_message')) {
      context.handle(
        _errorMessageMeta,
        errorMessage.isAcceptableOrUnknown(
          data['error_message']!,
          _errorMessageMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {episodeId};
  @override
  DownloadsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DownloadsTableData(
      episodeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}episode_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      localPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_path'],
      ),
      bytesDownloaded: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bytes_downloaded'],
      )!,
      totalBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_bytes'],
      ),
      errorMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_message'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DownloadsTableTable createAlias(String alias) {
    return $DownloadsTableTable(attachedDatabase, alias);
  }
}

class DownloadsTableData extends DataClass
    implements Insertable<DownloadsTableData> {
  final String episodeId;
  final String status;
  final String? localPath;
  final int bytesDownloaded;
  final int? totalBytes;
  final String? errorMessage;
  final DateTime updatedAt;
  const DownloadsTableData({
    required this.episodeId,
    required this.status,
    this.localPath,
    required this.bytesDownloaded,
    this.totalBytes,
    this.errorMessage,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['episode_id'] = Variable<String>(episodeId);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || localPath != null) {
      map['local_path'] = Variable<String>(localPath);
    }
    map['bytes_downloaded'] = Variable<int>(bytesDownloaded);
    if (!nullToAbsent || totalBytes != null) {
      map['total_bytes'] = Variable<int>(totalBytes);
    }
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DownloadsTableCompanion toCompanion(bool nullToAbsent) {
    return DownloadsTableCompanion(
      episodeId: Value(episodeId),
      status: Value(status),
      localPath: localPath == null && nullToAbsent
          ? const Value.absent()
          : Value(localPath),
      bytesDownloaded: Value(bytesDownloaded),
      totalBytes: totalBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(totalBytes),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
      updatedAt: Value(updatedAt),
    );
  }

  factory DownloadsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DownloadsTableData(
      episodeId: serializer.fromJson<String>(json['episodeId']),
      status: serializer.fromJson<String>(json['status']),
      localPath: serializer.fromJson<String?>(json['localPath']),
      bytesDownloaded: serializer.fromJson<int>(json['bytesDownloaded']),
      totalBytes: serializer.fromJson<int?>(json['totalBytes']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'episodeId': serializer.toJson<String>(episodeId),
      'status': serializer.toJson<String>(status),
      'localPath': serializer.toJson<String?>(localPath),
      'bytesDownloaded': serializer.toJson<int>(bytesDownloaded),
      'totalBytes': serializer.toJson<int?>(totalBytes),
      'errorMessage': serializer.toJson<String?>(errorMessage),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DownloadsTableData copyWith({
    String? episodeId,
    String? status,
    Value<String?> localPath = const Value.absent(),
    int? bytesDownloaded,
    Value<int?> totalBytes = const Value.absent(),
    Value<String?> errorMessage = const Value.absent(),
    DateTime? updatedAt,
  }) => DownloadsTableData(
    episodeId: episodeId ?? this.episodeId,
    status: status ?? this.status,
    localPath: localPath.present ? localPath.value : this.localPath,
    bytesDownloaded: bytesDownloaded ?? this.bytesDownloaded,
    totalBytes: totalBytes.present ? totalBytes.value : this.totalBytes,
    errorMessage: errorMessage.present ? errorMessage.value : this.errorMessage,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DownloadsTableData copyWithCompanion(DownloadsTableCompanion data) {
    return DownloadsTableData(
      episodeId: data.episodeId.present ? data.episodeId.value : this.episodeId,
      status: data.status.present ? data.status.value : this.status,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      bytesDownloaded: data.bytesDownloaded.present
          ? data.bytesDownloaded.value
          : this.bytesDownloaded,
      totalBytes: data.totalBytes.present
          ? data.totalBytes.value
          : this.totalBytes,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DownloadsTableData(')
          ..write('episodeId: $episodeId, ')
          ..write('status: $status, ')
          ..write('localPath: $localPath, ')
          ..write('bytesDownloaded: $bytesDownloaded, ')
          ..write('totalBytes: $totalBytes, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    episodeId,
    status,
    localPath,
    bytesDownloaded,
    totalBytes,
    errorMessage,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DownloadsTableData &&
          other.episodeId == this.episodeId &&
          other.status == this.status &&
          other.localPath == this.localPath &&
          other.bytesDownloaded == this.bytesDownloaded &&
          other.totalBytes == this.totalBytes &&
          other.errorMessage == this.errorMessage &&
          other.updatedAt == this.updatedAt);
}

class DownloadsTableCompanion extends UpdateCompanion<DownloadsTableData> {
  final Value<String> episodeId;
  final Value<String> status;
  final Value<String?> localPath;
  final Value<int> bytesDownloaded;
  final Value<int?> totalBytes;
  final Value<String?> errorMessage;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const DownloadsTableCompanion({
    this.episodeId = const Value.absent(),
    this.status = const Value.absent(),
    this.localPath = const Value.absent(),
    this.bytesDownloaded = const Value.absent(),
    this.totalBytes = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DownloadsTableCompanion.insert({
    required String episodeId,
    required String status,
    this.localPath = const Value.absent(),
    this.bytesDownloaded = const Value.absent(),
    this.totalBytes = const Value.absent(),
    this.errorMessage = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : episodeId = Value(episodeId),
       status = Value(status),
       updatedAt = Value(updatedAt);
  static Insertable<DownloadsTableData> custom({
    Expression<String>? episodeId,
    Expression<String>? status,
    Expression<String>? localPath,
    Expression<int>? bytesDownloaded,
    Expression<int>? totalBytes,
    Expression<String>? errorMessage,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (episodeId != null) 'episode_id': episodeId,
      if (status != null) 'status': status,
      if (localPath != null) 'local_path': localPath,
      if (bytesDownloaded != null) 'bytes_downloaded': bytesDownloaded,
      if (totalBytes != null) 'total_bytes': totalBytes,
      if (errorMessage != null) 'error_message': errorMessage,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DownloadsTableCompanion copyWith({
    Value<String>? episodeId,
    Value<String>? status,
    Value<String?>? localPath,
    Value<int>? bytesDownloaded,
    Value<int?>? totalBytes,
    Value<String?>? errorMessage,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return DownloadsTableCompanion(
      episodeId: episodeId ?? this.episodeId,
      status: status ?? this.status,
      localPath: localPath ?? this.localPath,
      bytesDownloaded: bytesDownloaded ?? this.bytesDownloaded,
      totalBytes: totalBytes ?? this.totalBytes,
      errorMessage: errorMessage ?? this.errorMessage,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (episodeId.present) {
      map['episode_id'] = Variable<String>(episodeId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (bytesDownloaded.present) {
      map['bytes_downloaded'] = Variable<int>(bytesDownloaded.value);
    }
    if (totalBytes.present) {
      map['total_bytes'] = Variable<int>(totalBytes.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DownloadsTableCompanion(')
          ..write('episodeId: $episodeId, ')
          ..write('status: $status, ')
          ..write('localPath: $localPath, ')
          ..write('bytesDownloaded: $bytesDownloaded, ')
          ..write('totalBytes: $totalBytes, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppPreferencesTableTable extends AppPreferencesTable
    with TableInfo<$AppPreferencesTableTable, AppPreferencesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppPreferencesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _playbackSpeedMeta = const VerificationMeta(
    'playbackSpeed',
  );
  @override
  late final GeneratedColumn<double> playbackSpeed = GeneratedColumn<double>(
    'playback_speed',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  static const VerificationMeta _skipBackwardSecMeta = const VerificationMeta(
    'skipBackwardSec',
  );
  @override
  late final GeneratedColumn<int> skipBackwardSec = GeneratedColumn<int>(
    'skip_backward_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(15),
  );
  static const VerificationMeta _skipForwardSecMeta = const VerificationMeta(
    'skipForwardSec',
  );
  @override
  late final GeneratedColumn<int> skipForwardSec = GeneratedColumn<int>(
    'skip_forward_sec',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
  static const VerificationMeta _rewindOnResumeMeta = const VerificationMeta(
    'rewindOnResume',
  );
  @override
  late final GeneratedColumn<bool> rewindOnResume = GeneratedColumn<bool>(
    'rewind_on_resume',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("rewind_on_resume" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _hidePlayedMeta = const VerificationMeta(
    'hidePlayed',
  );
  @override
  late final GeneratedColumn<bool> hidePlayed = GeneratedColumn<bool>(
    'hide_played',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hide_played" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _wifiOnlyDownloadsMeta = const VerificationMeta(
    'wifiOnlyDownloads',
  );
  @override
  late final GeneratedColumn<bool> wifiOnlyDownloads = GeneratedColumn<bool>(
    'wifi_only_downloads',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("wifi_only_downloads" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _autoDownloadMeta = const VerificationMeta(
    'autoDownload',
  );
  @override
  late final GeneratedColumn<bool> autoDownload = GeneratedColumn<bool>(
    'auto_download',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_download" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _deleteAfterPlayedMeta = const VerificationMeta(
    'deleteAfterPlayed',
  );
  @override
  late final GeneratedColumn<bool> deleteAfterPlayed = GeneratedColumn<bool>(
    'delete_after_played',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("delete_after_played" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _notificationsEnabledMeta =
      const VerificationMeta('notificationsEnabled');
  @override
  late final GeneratedColumn<bool> notificationsEnabled = GeneratedColumn<bool>(
    'notifications_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifications_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _themePreferenceMeta = const VerificationMeta(
    'themePreference',
  );
  @override
  late final GeneratedColumn<String> themePreference = GeneratedColumn<String>(
    'theme_preference',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _textScaleMeta = const VerificationMeta(
    'textScale',
  );
  @override
  late final GeneratedColumn<double> textScale = GeneratedColumn<double>(
    'text_scale',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  static const VerificationMeta _reduceMotionMeta = const VerificationMeta(
    'reduceMotion',
  );
  @override
  late final GeneratedColumn<bool> reduceMotion = GeneratedColumn<bool>(
    'reduce_motion',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reduce_motion" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _librarySortMeta = const VerificationMeta(
    'librarySort',
  );
  @override
  late final GeneratedColumn<String> librarySort = GeneratedColumn<String>(
    'library_sort',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('recentlyUpdated'),
  );
  static const VerificationMeta _libraryViewModeMeta = const VerificationMeta(
    'libraryViewMode',
  );
  @override
  late final GeneratedColumn<String> libraryViewMode = GeneratedColumn<String>(
    'library_view_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('grid'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    playbackSpeed,
    skipBackwardSec,
    skipForwardSec,
    rewindOnResume,
    hidePlayed,
    wifiOnlyDownloads,
    autoDownload,
    deleteAfterPlayed,
    notificationsEnabled,
    themePreference,
    textScale,
    reduceMotion,
    librarySort,
    libraryViewMode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_preferences';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppPreferencesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('playback_speed')) {
      context.handle(
        _playbackSpeedMeta,
        playbackSpeed.isAcceptableOrUnknown(
          data['playback_speed']!,
          _playbackSpeedMeta,
        ),
      );
    }
    if (data.containsKey('skip_backward_sec')) {
      context.handle(
        _skipBackwardSecMeta,
        skipBackwardSec.isAcceptableOrUnknown(
          data['skip_backward_sec']!,
          _skipBackwardSecMeta,
        ),
      );
    }
    if (data.containsKey('skip_forward_sec')) {
      context.handle(
        _skipForwardSecMeta,
        skipForwardSec.isAcceptableOrUnknown(
          data['skip_forward_sec']!,
          _skipForwardSecMeta,
        ),
      );
    }
    if (data.containsKey('rewind_on_resume')) {
      context.handle(
        _rewindOnResumeMeta,
        rewindOnResume.isAcceptableOrUnknown(
          data['rewind_on_resume']!,
          _rewindOnResumeMeta,
        ),
      );
    }
    if (data.containsKey('hide_played')) {
      context.handle(
        _hidePlayedMeta,
        hidePlayed.isAcceptableOrUnknown(data['hide_played']!, _hidePlayedMeta),
      );
    }
    if (data.containsKey('wifi_only_downloads')) {
      context.handle(
        _wifiOnlyDownloadsMeta,
        wifiOnlyDownloads.isAcceptableOrUnknown(
          data['wifi_only_downloads']!,
          _wifiOnlyDownloadsMeta,
        ),
      );
    }
    if (data.containsKey('auto_download')) {
      context.handle(
        _autoDownloadMeta,
        autoDownload.isAcceptableOrUnknown(
          data['auto_download']!,
          _autoDownloadMeta,
        ),
      );
    }
    if (data.containsKey('delete_after_played')) {
      context.handle(
        _deleteAfterPlayedMeta,
        deleteAfterPlayed.isAcceptableOrUnknown(
          data['delete_after_played']!,
          _deleteAfterPlayedMeta,
        ),
      );
    }
    if (data.containsKey('notifications_enabled')) {
      context.handle(
        _notificationsEnabledMeta,
        notificationsEnabled.isAcceptableOrUnknown(
          data['notifications_enabled']!,
          _notificationsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('theme_preference')) {
      context.handle(
        _themePreferenceMeta,
        themePreference.isAcceptableOrUnknown(
          data['theme_preference']!,
          _themePreferenceMeta,
        ),
      );
    }
    if (data.containsKey('text_scale')) {
      context.handle(
        _textScaleMeta,
        textScale.isAcceptableOrUnknown(data['text_scale']!, _textScaleMeta),
      );
    }
    if (data.containsKey('reduce_motion')) {
      context.handle(
        _reduceMotionMeta,
        reduceMotion.isAcceptableOrUnknown(
          data['reduce_motion']!,
          _reduceMotionMeta,
        ),
      );
    }
    if (data.containsKey('library_sort')) {
      context.handle(
        _librarySortMeta,
        librarySort.isAcceptableOrUnknown(
          data['library_sort']!,
          _librarySortMeta,
        ),
      );
    }
    if (data.containsKey('library_view_mode')) {
      context.handle(
        _libraryViewModeMeta,
        libraryViewMode.isAcceptableOrUnknown(
          data['library_view_mode']!,
          _libraryViewModeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppPreferencesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppPreferencesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      playbackSpeed: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}playback_speed'],
      )!,
      skipBackwardSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}skip_backward_sec'],
      )!,
      skipForwardSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}skip_forward_sec'],
      )!,
      rewindOnResume: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}rewind_on_resume'],
      )!,
      hidePlayed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hide_played'],
      )!,
      wifiOnlyDownloads: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}wifi_only_downloads'],
      )!,
      autoDownload: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_download'],
      )!,
      deleteAfterPlayed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}delete_after_played'],
      )!,
      notificationsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifications_enabled'],
      )!,
      themePreference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_preference'],
      )!,
      textScale: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}text_scale'],
      )!,
      reduceMotion: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reduce_motion'],
      )!,
      librarySort: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}library_sort'],
      )!,
      libraryViewMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}library_view_mode'],
      )!,
    );
  }

  @override
  $AppPreferencesTableTable createAlias(String alias) {
    return $AppPreferencesTableTable(attachedDatabase, alias);
  }
}

class AppPreferencesTableData extends DataClass
    implements Insertable<AppPreferencesTableData> {
  final int id;
  final double playbackSpeed;
  final int skipBackwardSec;
  final int skipForwardSec;
  final bool rewindOnResume;
  final bool hidePlayed;
  final bool wifiOnlyDownloads;
  final bool autoDownload;
  final bool deleteAfterPlayed;
  final bool notificationsEnabled;
  final String themePreference;
  final double textScale;
  final bool reduceMotion;
  final String librarySort;
  final String libraryViewMode;
  const AppPreferencesTableData({
    required this.id,
    required this.playbackSpeed,
    required this.skipBackwardSec,
    required this.skipForwardSec,
    required this.rewindOnResume,
    required this.hidePlayed,
    required this.wifiOnlyDownloads,
    required this.autoDownload,
    required this.deleteAfterPlayed,
    required this.notificationsEnabled,
    required this.themePreference,
    required this.textScale,
    required this.reduceMotion,
    required this.librarySort,
    required this.libraryViewMode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['playback_speed'] = Variable<double>(playbackSpeed);
    map['skip_backward_sec'] = Variable<int>(skipBackwardSec);
    map['skip_forward_sec'] = Variable<int>(skipForwardSec);
    map['rewind_on_resume'] = Variable<bool>(rewindOnResume);
    map['hide_played'] = Variable<bool>(hidePlayed);
    map['wifi_only_downloads'] = Variable<bool>(wifiOnlyDownloads);
    map['auto_download'] = Variable<bool>(autoDownload);
    map['delete_after_played'] = Variable<bool>(deleteAfterPlayed);
    map['notifications_enabled'] = Variable<bool>(notificationsEnabled);
    map['theme_preference'] = Variable<String>(themePreference);
    map['text_scale'] = Variable<double>(textScale);
    map['reduce_motion'] = Variable<bool>(reduceMotion);
    map['library_sort'] = Variable<String>(librarySort);
    map['library_view_mode'] = Variable<String>(libraryViewMode);
    return map;
  }

  AppPreferencesTableCompanion toCompanion(bool nullToAbsent) {
    return AppPreferencesTableCompanion(
      id: Value(id),
      playbackSpeed: Value(playbackSpeed),
      skipBackwardSec: Value(skipBackwardSec),
      skipForwardSec: Value(skipForwardSec),
      rewindOnResume: Value(rewindOnResume),
      hidePlayed: Value(hidePlayed),
      wifiOnlyDownloads: Value(wifiOnlyDownloads),
      autoDownload: Value(autoDownload),
      deleteAfterPlayed: Value(deleteAfterPlayed),
      notificationsEnabled: Value(notificationsEnabled),
      themePreference: Value(themePreference),
      textScale: Value(textScale),
      reduceMotion: Value(reduceMotion),
      librarySort: Value(librarySort),
      libraryViewMode: Value(libraryViewMode),
    );
  }

  factory AppPreferencesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppPreferencesTableData(
      id: serializer.fromJson<int>(json['id']),
      playbackSpeed: serializer.fromJson<double>(json['playbackSpeed']),
      skipBackwardSec: serializer.fromJson<int>(json['skipBackwardSec']),
      skipForwardSec: serializer.fromJson<int>(json['skipForwardSec']),
      rewindOnResume: serializer.fromJson<bool>(json['rewindOnResume']),
      hidePlayed: serializer.fromJson<bool>(json['hidePlayed']),
      wifiOnlyDownloads: serializer.fromJson<bool>(json['wifiOnlyDownloads']),
      autoDownload: serializer.fromJson<bool>(json['autoDownload']),
      deleteAfterPlayed: serializer.fromJson<bool>(json['deleteAfterPlayed']),
      notificationsEnabled: serializer.fromJson<bool>(
        json['notificationsEnabled'],
      ),
      themePreference: serializer.fromJson<String>(json['themePreference']),
      textScale: serializer.fromJson<double>(json['textScale']),
      reduceMotion: serializer.fromJson<bool>(json['reduceMotion']),
      librarySort: serializer.fromJson<String>(json['librarySort']),
      libraryViewMode: serializer.fromJson<String>(json['libraryViewMode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'playbackSpeed': serializer.toJson<double>(playbackSpeed),
      'skipBackwardSec': serializer.toJson<int>(skipBackwardSec),
      'skipForwardSec': serializer.toJson<int>(skipForwardSec),
      'rewindOnResume': serializer.toJson<bool>(rewindOnResume),
      'hidePlayed': serializer.toJson<bool>(hidePlayed),
      'wifiOnlyDownloads': serializer.toJson<bool>(wifiOnlyDownloads),
      'autoDownload': serializer.toJson<bool>(autoDownload),
      'deleteAfterPlayed': serializer.toJson<bool>(deleteAfterPlayed),
      'notificationsEnabled': serializer.toJson<bool>(notificationsEnabled),
      'themePreference': serializer.toJson<String>(themePreference),
      'textScale': serializer.toJson<double>(textScale),
      'reduceMotion': serializer.toJson<bool>(reduceMotion),
      'librarySort': serializer.toJson<String>(librarySort),
      'libraryViewMode': serializer.toJson<String>(libraryViewMode),
    };
  }

  AppPreferencesTableData copyWith({
    int? id,
    double? playbackSpeed,
    int? skipBackwardSec,
    int? skipForwardSec,
    bool? rewindOnResume,
    bool? hidePlayed,
    bool? wifiOnlyDownloads,
    bool? autoDownload,
    bool? deleteAfterPlayed,
    bool? notificationsEnabled,
    String? themePreference,
    double? textScale,
    bool? reduceMotion,
    String? librarySort,
    String? libraryViewMode,
  }) => AppPreferencesTableData(
    id: id ?? this.id,
    playbackSpeed: playbackSpeed ?? this.playbackSpeed,
    skipBackwardSec: skipBackwardSec ?? this.skipBackwardSec,
    skipForwardSec: skipForwardSec ?? this.skipForwardSec,
    rewindOnResume: rewindOnResume ?? this.rewindOnResume,
    hidePlayed: hidePlayed ?? this.hidePlayed,
    wifiOnlyDownloads: wifiOnlyDownloads ?? this.wifiOnlyDownloads,
    autoDownload: autoDownload ?? this.autoDownload,
    deleteAfterPlayed: deleteAfterPlayed ?? this.deleteAfterPlayed,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    themePreference: themePreference ?? this.themePreference,
    textScale: textScale ?? this.textScale,
    reduceMotion: reduceMotion ?? this.reduceMotion,
    librarySort: librarySort ?? this.librarySort,
    libraryViewMode: libraryViewMode ?? this.libraryViewMode,
  );
  AppPreferencesTableData copyWithCompanion(AppPreferencesTableCompanion data) {
    return AppPreferencesTableData(
      id: data.id.present ? data.id.value : this.id,
      playbackSpeed: data.playbackSpeed.present
          ? data.playbackSpeed.value
          : this.playbackSpeed,
      skipBackwardSec: data.skipBackwardSec.present
          ? data.skipBackwardSec.value
          : this.skipBackwardSec,
      skipForwardSec: data.skipForwardSec.present
          ? data.skipForwardSec.value
          : this.skipForwardSec,
      rewindOnResume: data.rewindOnResume.present
          ? data.rewindOnResume.value
          : this.rewindOnResume,
      hidePlayed: data.hidePlayed.present
          ? data.hidePlayed.value
          : this.hidePlayed,
      wifiOnlyDownloads: data.wifiOnlyDownloads.present
          ? data.wifiOnlyDownloads.value
          : this.wifiOnlyDownloads,
      autoDownload: data.autoDownload.present
          ? data.autoDownload.value
          : this.autoDownload,
      deleteAfterPlayed: data.deleteAfterPlayed.present
          ? data.deleteAfterPlayed.value
          : this.deleteAfterPlayed,
      notificationsEnabled: data.notificationsEnabled.present
          ? data.notificationsEnabled.value
          : this.notificationsEnabled,
      themePreference: data.themePreference.present
          ? data.themePreference.value
          : this.themePreference,
      textScale: data.textScale.present ? data.textScale.value : this.textScale,
      reduceMotion: data.reduceMotion.present
          ? data.reduceMotion.value
          : this.reduceMotion,
      librarySort: data.librarySort.present
          ? data.librarySort.value
          : this.librarySort,
      libraryViewMode: data.libraryViewMode.present
          ? data.libraryViewMode.value
          : this.libraryViewMode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppPreferencesTableData(')
          ..write('id: $id, ')
          ..write('playbackSpeed: $playbackSpeed, ')
          ..write('skipBackwardSec: $skipBackwardSec, ')
          ..write('skipForwardSec: $skipForwardSec, ')
          ..write('rewindOnResume: $rewindOnResume, ')
          ..write('hidePlayed: $hidePlayed, ')
          ..write('wifiOnlyDownloads: $wifiOnlyDownloads, ')
          ..write('autoDownload: $autoDownload, ')
          ..write('deleteAfterPlayed: $deleteAfterPlayed, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('themePreference: $themePreference, ')
          ..write('textScale: $textScale, ')
          ..write('reduceMotion: $reduceMotion, ')
          ..write('librarySort: $librarySort, ')
          ..write('libraryViewMode: $libraryViewMode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    playbackSpeed,
    skipBackwardSec,
    skipForwardSec,
    rewindOnResume,
    hidePlayed,
    wifiOnlyDownloads,
    autoDownload,
    deleteAfterPlayed,
    notificationsEnabled,
    themePreference,
    textScale,
    reduceMotion,
    librarySort,
    libraryViewMode,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppPreferencesTableData &&
          other.id == this.id &&
          other.playbackSpeed == this.playbackSpeed &&
          other.skipBackwardSec == this.skipBackwardSec &&
          other.skipForwardSec == this.skipForwardSec &&
          other.rewindOnResume == this.rewindOnResume &&
          other.hidePlayed == this.hidePlayed &&
          other.wifiOnlyDownloads == this.wifiOnlyDownloads &&
          other.autoDownload == this.autoDownload &&
          other.deleteAfterPlayed == this.deleteAfterPlayed &&
          other.notificationsEnabled == this.notificationsEnabled &&
          other.themePreference == this.themePreference &&
          other.textScale == this.textScale &&
          other.reduceMotion == this.reduceMotion &&
          other.librarySort == this.librarySort &&
          other.libraryViewMode == this.libraryViewMode);
}

class AppPreferencesTableCompanion
    extends UpdateCompanion<AppPreferencesTableData> {
  final Value<int> id;
  final Value<double> playbackSpeed;
  final Value<int> skipBackwardSec;
  final Value<int> skipForwardSec;
  final Value<bool> rewindOnResume;
  final Value<bool> hidePlayed;
  final Value<bool> wifiOnlyDownloads;
  final Value<bool> autoDownload;
  final Value<bool> deleteAfterPlayed;
  final Value<bool> notificationsEnabled;
  final Value<String> themePreference;
  final Value<double> textScale;
  final Value<bool> reduceMotion;
  final Value<String> librarySort;
  final Value<String> libraryViewMode;
  const AppPreferencesTableCompanion({
    this.id = const Value.absent(),
    this.playbackSpeed = const Value.absent(),
    this.skipBackwardSec = const Value.absent(),
    this.skipForwardSec = const Value.absent(),
    this.rewindOnResume = const Value.absent(),
    this.hidePlayed = const Value.absent(),
    this.wifiOnlyDownloads = const Value.absent(),
    this.autoDownload = const Value.absent(),
    this.deleteAfterPlayed = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.themePreference = const Value.absent(),
    this.textScale = const Value.absent(),
    this.reduceMotion = const Value.absent(),
    this.librarySort = const Value.absent(),
    this.libraryViewMode = const Value.absent(),
  });
  AppPreferencesTableCompanion.insert({
    this.id = const Value.absent(),
    this.playbackSpeed = const Value.absent(),
    this.skipBackwardSec = const Value.absent(),
    this.skipForwardSec = const Value.absent(),
    this.rewindOnResume = const Value.absent(),
    this.hidePlayed = const Value.absent(),
    this.wifiOnlyDownloads = const Value.absent(),
    this.autoDownload = const Value.absent(),
    this.deleteAfterPlayed = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.themePreference = const Value.absent(),
    this.textScale = const Value.absent(),
    this.reduceMotion = const Value.absent(),
    this.librarySort = const Value.absent(),
    this.libraryViewMode = const Value.absent(),
  });
  static Insertable<AppPreferencesTableData> custom({
    Expression<int>? id,
    Expression<double>? playbackSpeed,
    Expression<int>? skipBackwardSec,
    Expression<int>? skipForwardSec,
    Expression<bool>? rewindOnResume,
    Expression<bool>? hidePlayed,
    Expression<bool>? wifiOnlyDownloads,
    Expression<bool>? autoDownload,
    Expression<bool>? deleteAfterPlayed,
    Expression<bool>? notificationsEnabled,
    Expression<String>? themePreference,
    Expression<double>? textScale,
    Expression<bool>? reduceMotion,
    Expression<String>? librarySort,
    Expression<String>? libraryViewMode,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (playbackSpeed != null) 'playback_speed': playbackSpeed,
      if (skipBackwardSec != null) 'skip_backward_sec': skipBackwardSec,
      if (skipForwardSec != null) 'skip_forward_sec': skipForwardSec,
      if (rewindOnResume != null) 'rewind_on_resume': rewindOnResume,
      if (hidePlayed != null) 'hide_played': hidePlayed,
      if (wifiOnlyDownloads != null) 'wifi_only_downloads': wifiOnlyDownloads,
      if (autoDownload != null) 'auto_download': autoDownload,
      if (deleteAfterPlayed != null) 'delete_after_played': deleteAfterPlayed,
      if (notificationsEnabled != null)
        'notifications_enabled': notificationsEnabled,
      if (themePreference != null) 'theme_preference': themePreference,
      if (textScale != null) 'text_scale': textScale,
      if (reduceMotion != null) 'reduce_motion': reduceMotion,
      if (librarySort != null) 'library_sort': librarySort,
      if (libraryViewMode != null) 'library_view_mode': libraryViewMode,
    });
  }

  AppPreferencesTableCompanion copyWith({
    Value<int>? id,
    Value<double>? playbackSpeed,
    Value<int>? skipBackwardSec,
    Value<int>? skipForwardSec,
    Value<bool>? rewindOnResume,
    Value<bool>? hidePlayed,
    Value<bool>? wifiOnlyDownloads,
    Value<bool>? autoDownload,
    Value<bool>? deleteAfterPlayed,
    Value<bool>? notificationsEnabled,
    Value<String>? themePreference,
    Value<double>? textScale,
    Value<bool>? reduceMotion,
    Value<String>? librarySort,
    Value<String>? libraryViewMode,
  }) {
    return AppPreferencesTableCompanion(
      id: id ?? this.id,
      playbackSpeed: playbackSpeed ?? this.playbackSpeed,
      skipBackwardSec: skipBackwardSec ?? this.skipBackwardSec,
      skipForwardSec: skipForwardSec ?? this.skipForwardSec,
      rewindOnResume: rewindOnResume ?? this.rewindOnResume,
      hidePlayed: hidePlayed ?? this.hidePlayed,
      wifiOnlyDownloads: wifiOnlyDownloads ?? this.wifiOnlyDownloads,
      autoDownload: autoDownload ?? this.autoDownload,
      deleteAfterPlayed: deleteAfterPlayed ?? this.deleteAfterPlayed,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      themePreference: themePreference ?? this.themePreference,
      textScale: textScale ?? this.textScale,
      reduceMotion: reduceMotion ?? this.reduceMotion,
      librarySort: librarySort ?? this.librarySort,
      libraryViewMode: libraryViewMode ?? this.libraryViewMode,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (playbackSpeed.present) {
      map['playback_speed'] = Variable<double>(playbackSpeed.value);
    }
    if (skipBackwardSec.present) {
      map['skip_backward_sec'] = Variable<int>(skipBackwardSec.value);
    }
    if (skipForwardSec.present) {
      map['skip_forward_sec'] = Variable<int>(skipForwardSec.value);
    }
    if (rewindOnResume.present) {
      map['rewind_on_resume'] = Variable<bool>(rewindOnResume.value);
    }
    if (hidePlayed.present) {
      map['hide_played'] = Variable<bool>(hidePlayed.value);
    }
    if (wifiOnlyDownloads.present) {
      map['wifi_only_downloads'] = Variable<bool>(wifiOnlyDownloads.value);
    }
    if (autoDownload.present) {
      map['auto_download'] = Variable<bool>(autoDownload.value);
    }
    if (deleteAfterPlayed.present) {
      map['delete_after_played'] = Variable<bool>(deleteAfterPlayed.value);
    }
    if (notificationsEnabled.present) {
      map['notifications_enabled'] = Variable<bool>(notificationsEnabled.value);
    }
    if (themePreference.present) {
      map['theme_preference'] = Variable<String>(themePreference.value);
    }
    if (textScale.present) {
      map['text_scale'] = Variable<double>(textScale.value);
    }
    if (reduceMotion.present) {
      map['reduce_motion'] = Variable<bool>(reduceMotion.value);
    }
    if (librarySort.present) {
      map['library_sort'] = Variable<String>(librarySort.value);
    }
    if (libraryViewMode.present) {
      map['library_view_mode'] = Variable<String>(libraryViewMode.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppPreferencesTableCompanion(')
          ..write('id: $id, ')
          ..write('playbackSpeed: $playbackSpeed, ')
          ..write('skipBackwardSec: $skipBackwardSec, ')
          ..write('skipForwardSec: $skipForwardSec, ')
          ..write('rewindOnResume: $rewindOnResume, ')
          ..write('hidePlayed: $hidePlayed, ')
          ..write('wifiOnlyDownloads: $wifiOnlyDownloads, ')
          ..write('autoDownload: $autoDownload, ')
          ..write('deleteAfterPlayed: $deleteAfterPlayed, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('themePreference: $themePreference, ')
          ..write('textScale: $textScale, ')
          ..write('reduceMotion: $reduceMotion, ')
          ..write('librarySort: $librarySort, ')
          ..write('libraryViewMode: $libraryViewMode')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PodcastsTableTable podcastsTable = $PodcastsTableTable(this);
  late final $SubscriptionsTableTable subscriptionsTable =
      $SubscriptionsTableTable(this);
  late final $EpisodesTableTable episodesTable = $EpisodesTableTable(this);
  late final $EpisodeChaptersTableTable episodeChaptersTable =
      $EpisodeChaptersTableTable(this);
  late final $EpisodeBookmarksTableTable episodeBookmarksTable =
      $EpisodeBookmarksTableTable(this);
  late final $PlaybackProgressTableTable playbackProgressTable =
      $PlaybackProgressTableTable(this);
  late final $PlaybackQueueTableTable playbackQueueTable =
      $PlaybackQueueTableTable(this);
  late final $DownloadsTableTable downloadsTable = $DownloadsTableTable(this);
  late final $AppPreferencesTableTable appPreferencesTable =
      $AppPreferencesTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    podcastsTable,
    subscriptionsTable,
    episodesTable,
    episodeChaptersTable,
    episodeBookmarksTable,
    playbackProgressTable,
    playbackQueueTable,
    downloadsTable,
    appPreferencesTable,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'podcasts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('subscriptions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'podcasts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('episodes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'episodes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('episode_chapters', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'episodes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('episode_bookmarks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'episodes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('playback_progress', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'episodes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('playback_queue', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'episodes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('downloads', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$PodcastsTableTableCreateCompanionBuilder =
    PodcastsTableCompanion Function({
      required String id,
      required String feedUrl,
      required String title,
      required String description,
      required String author,
      Value<String?> artworkUrl,
      Value<String?> websiteUrl,
      Value<String?> language,
      Value<String?> category,
      Value<String?> etag,
      Value<String?> lastModified,
      Value<DateTime?> lastFetchedAt,
      Value<double?> customSpeed,
      Value<int> skipIntroSeconds,
      Value<int> skipOutroSeconds,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$PodcastsTableTableUpdateCompanionBuilder =
    PodcastsTableCompanion Function({
      Value<String> id,
      Value<String> feedUrl,
      Value<String> title,
      Value<String> description,
      Value<String> author,
      Value<String?> artworkUrl,
      Value<String?> websiteUrl,
      Value<String?> language,
      Value<String?> category,
      Value<String?> etag,
      Value<String?> lastModified,
      Value<DateTime?> lastFetchedAt,
      Value<double?> customSpeed,
      Value<int> skipIntroSeconds,
      Value<int> skipOutroSeconds,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$PodcastsTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $PodcastsTableTable, PodcastsTableData> {
  $$PodcastsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $SubscriptionsTableTable,
    List<SubscriptionsTableData>
  >
  _subscriptionsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.subscriptionsTable,
        aliasName: 'podcasts__id__subscriptions__podcast_id',
      );

  $$SubscriptionsTableTableProcessedTableManager get subscriptionsTableRefs {
    final manager = $$SubscriptionsTableTableTableManager(
      $_db,
      $_db.subscriptionsTable,
    ).filter((f) => f.podcastId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _subscriptionsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$EpisodesTableTable, List<EpisodesTableData>>
  _episodesTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.episodesTable,
    aliasName: 'podcasts__id__episodes__podcast_id',
  );

  $$EpisodesTableTableProcessedTableManager get episodesTableRefs {
    final manager = $$EpisodesTableTableTableManager(
      $_db,
      $_db.episodesTable,
    ).filter((f) => f.podcastId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_episodesTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PodcastsTableTableFilterComposer
    extends Composer<_$AppDatabase, $PodcastsTableTable> {
  $$PodcastsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get feedUrl => $composableBuilder(
    column: $table.feedUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get artworkUrl => $composableBuilder(
    column: $table.artworkUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get websiteUrl => $composableBuilder(
    column: $table.websiteUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get etag => $composableBuilder(
    column: $table.etag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastModified => $composableBuilder(
    column: $table.lastModified,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastFetchedAt => $composableBuilder(
    column: $table.lastFetchedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get customSpeed => $composableBuilder(
    column: $table.customSpeed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get skipIntroSeconds => $composableBuilder(
    column: $table.skipIntroSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get skipOutroSeconds => $composableBuilder(
    column: $table.skipOutroSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> subscriptionsTableRefs(
    Expression<bool> Function($$SubscriptionsTableTableFilterComposer f) f,
  ) {
    final $$SubscriptionsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.subscriptionsTable,
      getReferencedColumn: (t) => t.podcastId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableTableFilterComposer(
            $db: $db,
            $table: $db.subscriptionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> episodesTableRefs(
    Expression<bool> Function($$EpisodesTableTableFilterComposer f) f,
  ) {
    final $$EpisodesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.episodesTable,
      getReferencedColumn: (t) => t.podcastId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodesTableTableFilterComposer(
            $db: $db,
            $table: $db.episodesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PodcastsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PodcastsTableTable> {
  $$PodcastsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get feedUrl => $composableBuilder(
    column: $table.feedUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get artworkUrl => $composableBuilder(
    column: $table.artworkUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get websiteUrl => $composableBuilder(
    column: $table.websiteUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get etag => $composableBuilder(
    column: $table.etag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastModified => $composableBuilder(
    column: $table.lastModified,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastFetchedAt => $composableBuilder(
    column: $table.lastFetchedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get customSpeed => $composableBuilder(
    column: $table.customSpeed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get skipIntroSeconds => $composableBuilder(
    column: $table.skipIntroSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get skipOutroSeconds => $composableBuilder(
    column: $table.skipOutroSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PodcastsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PodcastsTableTable> {
  $$PodcastsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get feedUrl =>
      $composableBuilder(column: $table.feedUrl, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get author =>
      $composableBuilder(column: $table.author, builder: (column) => column);

  GeneratedColumn<String> get artworkUrl => $composableBuilder(
    column: $table.artworkUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get websiteUrl => $composableBuilder(
    column: $table.websiteUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get etag =>
      $composableBuilder(column: $table.etag, builder: (column) => column);

  GeneratedColumn<String> get lastModified => $composableBuilder(
    column: $table.lastModified,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastFetchedAt => $composableBuilder(
    column: $table.lastFetchedAt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get customSpeed => $composableBuilder(
    column: $table.customSpeed,
    builder: (column) => column,
  );

  GeneratedColumn<int> get skipIntroSeconds => $composableBuilder(
    column: $table.skipIntroSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get skipOutroSeconds => $composableBuilder(
    column: $table.skipOutroSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> subscriptionsTableRefs<T extends Object>(
    Expression<T> Function($$SubscriptionsTableTableAnnotationComposer a) f,
  ) {
    final $$SubscriptionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.subscriptionsTable,
          getReferencedColumn: (t) => t.podcastId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SubscriptionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.subscriptionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> episodesTableRefs<T extends Object>(
    Expression<T> Function($$EpisodesTableTableAnnotationComposer a) f,
  ) {
    final $$EpisodesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.episodesTable,
      getReferencedColumn: (t) => t.podcastId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.episodesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PodcastsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PodcastsTableTable,
          PodcastsTableData,
          $$PodcastsTableTableFilterComposer,
          $$PodcastsTableTableOrderingComposer,
          $$PodcastsTableTableAnnotationComposer,
          $$PodcastsTableTableCreateCompanionBuilder,
          $$PodcastsTableTableUpdateCompanionBuilder,
          (PodcastsTableData, $$PodcastsTableTableReferences),
          PodcastsTableData,
          PrefetchHooks Function({
            bool subscriptionsTableRefs,
            bool episodesTableRefs,
          })
        > {
  $$PodcastsTableTableTableManager(_$AppDatabase db, $PodcastsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PodcastsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PodcastsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PodcastsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> feedUrl = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> author = const Value.absent(),
                Value<String?> artworkUrl = const Value.absent(),
                Value<String?> websiteUrl = const Value.absent(),
                Value<String?> language = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> etag = const Value.absent(),
                Value<String?> lastModified = const Value.absent(),
                Value<DateTime?> lastFetchedAt = const Value.absent(),
                Value<double?> customSpeed = const Value.absent(),
                Value<int> skipIntroSeconds = const Value.absent(),
                Value<int> skipOutroSeconds = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PodcastsTableCompanion(
                id: id,
                feedUrl: feedUrl,
                title: title,
                description: description,
                author: author,
                artworkUrl: artworkUrl,
                websiteUrl: websiteUrl,
                language: language,
                category: category,
                etag: etag,
                lastModified: lastModified,
                lastFetchedAt: lastFetchedAt,
                customSpeed: customSpeed,
                skipIntroSeconds: skipIntroSeconds,
                skipOutroSeconds: skipOutroSeconds,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String feedUrl,
                required String title,
                required String description,
                required String author,
                Value<String?> artworkUrl = const Value.absent(),
                Value<String?> websiteUrl = const Value.absent(),
                Value<String?> language = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> etag = const Value.absent(),
                Value<String?> lastModified = const Value.absent(),
                Value<DateTime?> lastFetchedAt = const Value.absent(),
                Value<double?> customSpeed = const Value.absent(),
                Value<int> skipIntroSeconds = const Value.absent(),
                Value<int> skipOutroSeconds = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => PodcastsTableCompanion.insert(
                id: id,
                feedUrl: feedUrl,
                title: title,
                description: description,
                author: author,
                artworkUrl: artworkUrl,
                websiteUrl: websiteUrl,
                language: language,
                category: category,
                etag: etag,
                lastModified: lastModified,
                lastFetchedAt: lastFetchedAt,
                customSpeed: customSpeed,
                skipIntroSeconds: skipIntroSeconds,
                skipOutroSeconds: skipOutroSeconds,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PodcastsTableTable, PodcastsTableData>(table),
                  $$PodcastsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({subscriptionsTableRefs = false, episodesTableRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (subscriptionsTableRefs) db.subscriptionsTable,
                    if (episodesTableRefs) db.episodesTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (subscriptionsTableRefs)
                        await $_getPrefetchedDataByColumns<
                          PodcastsTableData,
                          $PodcastsTableTable,
                          SubscriptionsTableData,
                          $SubscriptionsTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$PodcastsTableTableReferences
                              ._subscriptionsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PodcastsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).subscriptionsTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'podcast_id',
                          typedResults: items,
                        ),
                      if (episodesTableRefs)
                        await $_getPrefetchedDataByColumns<
                          PodcastsTableData,
                          $PodcastsTableTable,
                          EpisodesTableData,
                          $EpisodesTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$PodcastsTableTableReferences
                              ._episodesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PodcastsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).episodesTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'podcast_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PodcastsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PodcastsTableTable,
      PodcastsTableData,
      $$PodcastsTableTableFilterComposer,
      $$PodcastsTableTableOrderingComposer,
      $$PodcastsTableTableAnnotationComposer,
      $$PodcastsTableTableCreateCompanionBuilder,
      $$PodcastsTableTableUpdateCompanionBuilder,
      (PodcastsTableData, $$PodcastsTableTableReferences),
      PodcastsTableData,
      PrefetchHooks Function({
        bool subscriptionsTableRefs,
        bool episodesTableRefs,
      })
    >;
typedef $$SubscriptionsTableTableCreateCompanionBuilder =
    SubscriptionsTableCompanion Function({
      required String podcastId,
      required DateTime subscribedAt,
      Value<bool> notificationsEnabled,
      Value<bool> isArchived,
      Value<int> rowid,
    });
typedef $$SubscriptionsTableTableUpdateCompanionBuilder =
    SubscriptionsTableCompanion Function({
      Value<String> podcastId,
      Value<DateTime> subscribedAt,
      Value<bool> notificationsEnabled,
      Value<bool> isArchived,
      Value<int> rowid,
    });

final class $$SubscriptionsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SubscriptionsTableTable,
          SubscriptionsTableData
        > {
  $$SubscriptionsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PodcastsTableTable _podcastIdTable(_$AppDatabase db) =>
      db.podcastsTable.createAlias('subscriptions__podcast_id__podcasts__id');

  $$PodcastsTableTableProcessedTableManager get podcastId {
    final $_column = $_itemColumn<String>('podcast_id')!;

    final manager = $$PodcastsTableTableTableManager(
      $_db,
      $_db.podcastsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_podcastIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SubscriptionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SubscriptionsTableTable> {
  $$SubscriptionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get subscribedAt => $composableBuilder(
    column: $table.subscribedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  $$PodcastsTableTableFilterComposer get podcastId {
    final $$PodcastsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.podcastId,
      referencedTable: $db.podcastsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PodcastsTableTableFilterComposer(
            $db: $db,
            $table: $db.podcastsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SubscriptionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SubscriptionsTableTable> {
  $$SubscriptionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get subscribedAt => $composableBuilder(
    column: $table.subscribedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );

  $$PodcastsTableTableOrderingComposer get podcastId {
    final $$PodcastsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.podcastId,
      referencedTable: $db.podcastsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PodcastsTableTableOrderingComposer(
            $db: $db,
            $table: $db.podcastsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SubscriptionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SubscriptionsTableTable> {
  $$SubscriptionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get subscribedAt => $composableBuilder(
    column: $table.subscribedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  $$PodcastsTableTableAnnotationComposer get podcastId {
    final $$PodcastsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.podcastId,
      referencedTable: $db.podcastsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PodcastsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.podcastsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SubscriptionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SubscriptionsTableTable,
          SubscriptionsTableData,
          $$SubscriptionsTableTableFilterComposer,
          $$SubscriptionsTableTableOrderingComposer,
          $$SubscriptionsTableTableAnnotationComposer,
          $$SubscriptionsTableTableCreateCompanionBuilder,
          $$SubscriptionsTableTableUpdateCompanionBuilder,
          (SubscriptionsTableData, $$SubscriptionsTableTableReferences),
          SubscriptionsTableData,
          PrefetchHooks Function({bool podcastId})
        > {
  $$SubscriptionsTableTableTableManager(
    _$AppDatabase db,
    $SubscriptionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubscriptionsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubscriptionsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubscriptionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> podcastId = const Value.absent(),
                Value<DateTime> subscribedAt = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SubscriptionsTableCompanion(
                podcastId: podcastId,
                subscribedAt: subscribedAt,
                notificationsEnabled: notificationsEnabled,
                isArchived: isArchived,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String podcastId,
                required DateTime subscribedAt,
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SubscriptionsTableCompanion.insert(
                podcastId: podcastId,
                subscribedAt: subscribedAt,
                notificationsEnabled: notificationsEnabled,
                isArchived: isArchived,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SubscriptionsTableTable, SubscriptionsTableData>(
                    table,
                  ),
                  $$SubscriptionsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({podcastId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (podcastId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.podcastId,
                        referencedTable: $$SubscriptionsTableTableReferences
                            ._podcastIdTable(db),
                        referencedColumn: $$SubscriptionsTableTableReferences
                            ._podcastIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SubscriptionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SubscriptionsTableTable,
      SubscriptionsTableData,
      $$SubscriptionsTableTableFilterComposer,
      $$SubscriptionsTableTableOrderingComposer,
      $$SubscriptionsTableTableAnnotationComposer,
      $$SubscriptionsTableTableCreateCompanionBuilder,
      $$SubscriptionsTableTableUpdateCompanionBuilder,
      (SubscriptionsTableData, $$SubscriptionsTableTableReferences),
      SubscriptionsTableData,
      PrefetchHooks Function({bool podcastId})
    >;
typedef $$EpisodesTableTableCreateCompanionBuilder =
    EpisodesTableCompanion Function({
      required String id,
      required String podcastId,
      Value<String?> guid,
      required String stableIdentity,
      required String title,
      Value<String?> description,
      Value<String?> htmlDescription,
      required String enclosureUrl,
      Value<String?> enclosureMimeType,
      Value<int?> enclosureLengthBytes,
      Value<DateTime?> publishedAt,
      Value<int?> durationMs,
      Value<String?> artworkUrl,
      Value<String?> author,
      Value<int?> episodeNumber,
      Value<int?> seasonNumber,
      Value<bool?> isExplicit,
      Value<String?> chaptersUrl,
      Value<String?> transcriptUrl,
      Value<String?> transcriptMimeType,
      Value<String?> videoUrl,
      Value<bool> isStarred,
      required DateTime firstSeenAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$EpisodesTableTableUpdateCompanionBuilder =
    EpisodesTableCompanion Function({
      Value<String> id,
      Value<String> podcastId,
      Value<String?> guid,
      Value<String> stableIdentity,
      Value<String> title,
      Value<String?> description,
      Value<String?> htmlDescription,
      Value<String> enclosureUrl,
      Value<String?> enclosureMimeType,
      Value<int?> enclosureLengthBytes,
      Value<DateTime?> publishedAt,
      Value<int?> durationMs,
      Value<String?> artworkUrl,
      Value<String?> author,
      Value<int?> episodeNumber,
      Value<int?> seasonNumber,
      Value<bool?> isExplicit,
      Value<String?> chaptersUrl,
      Value<String?> transcriptUrl,
      Value<String?> transcriptMimeType,
      Value<String?> videoUrl,
      Value<bool> isStarred,
      Value<DateTime> firstSeenAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$EpisodesTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $EpisodesTableTable, EpisodesTableData> {
  $$EpisodesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PodcastsTableTable _podcastIdTable(_$AppDatabase db) =>
      db.podcastsTable.createAlias('episodes__podcast_id__podcasts__id');

  $$PodcastsTableTableProcessedTableManager get podcastId {
    final $_column = $_itemColumn<String>('podcast_id')!;

    final manager = $$PodcastsTableTableTableManager(
      $_db,
      $_db.podcastsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_podcastIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $EpisodeChaptersTableTable,
    List<EpisodeChaptersTableData>
  >
  _episodeChaptersTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.episodeChaptersTable,
        aliasName: 'episodes__id__episode_chapters__episode_id',
      );

  $$EpisodeChaptersTableTableProcessedTableManager
  get episodeChaptersTableRefs {
    final manager = $$EpisodeChaptersTableTableTableManager(
      $_db,
      $_db.episodeChaptersTable,
    ).filter((f) => f.episodeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _episodeChaptersTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $EpisodeBookmarksTableTable,
    List<EpisodeBookmarksTableData>
  >
  _episodeBookmarksTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.episodeBookmarksTable,
        aliasName: 'episodes__id__episode_bookmarks__episode_id',
      );

  $$EpisodeBookmarksTableTableProcessedTableManager
  get episodeBookmarksTableRefs {
    final manager = $$EpisodeBookmarksTableTableTableManager(
      $_db,
      $_db.episodeBookmarksTable,
    ).filter((f) => f.episodeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _episodeBookmarksTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $PlaybackProgressTableTable,
    List<PlaybackProgressTableData>
  >
  _playbackProgressTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.playbackProgressTable,
        aliasName: 'episodes__id__playback_progress__episode_id',
      );

  $$PlaybackProgressTableTableProcessedTableManager
  get playbackProgressTableRefs {
    final manager = $$PlaybackProgressTableTableTableManager(
      $_db,
      $_db.playbackProgressTable,
    ).filter((f) => f.episodeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _playbackProgressTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $PlaybackQueueTableTable,
    List<PlaybackQueueTableData>
  >
  _playbackQueueTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.playbackQueueTable,
        aliasName: 'episodes__id__playback_queue__episode_id',
      );

  $$PlaybackQueueTableTableProcessedTableManager get playbackQueueTableRefs {
    final manager = $$PlaybackQueueTableTableTableManager(
      $_db,
      $_db.playbackQueueTable,
    ).filter((f) => f.episodeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _playbackQueueTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DownloadsTableTable, List<DownloadsTableData>>
  _downloadsTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.downloadsTable,
    aliasName: 'episodes__id__downloads__episode_id',
  );

  $$DownloadsTableTableProcessedTableManager get downloadsTableRefs {
    final manager = $$DownloadsTableTableTableManager(
      $_db,
      $_db.downloadsTable,
    ).filter((f) => f.episodeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_downloadsTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EpisodesTableTableFilterComposer
    extends Composer<_$AppDatabase, $EpisodesTableTable> {
  $$EpisodesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get guid => $composableBuilder(
    column: $table.guid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stableIdentity => $composableBuilder(
    column: $table.stableIdentity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get htmlDescription => $composableBuilder(
    column: $table.htmlDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get enclosureUrl => $composableBuilder(
    column: $table.enclosureUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get enclosureMimeType => $composableBuilder(
    column: $table.enclosureMimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get enclosureLengthBytes => $composableBuilder(
    column: $table.enclosureLengthBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get artworkUrl => $composableBuilder(
    column: $table.artworkUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get episodeNumber => $composableBuilder(
    column: $table.episodeNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seasonNumber => $composableBuilder(
    column: $table.seasonNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isExplicit => $composableBuilder(
    column: $table.isExplicit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chaptersUrl => $composableBuilder(
    column: $table.chaptersUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transcriptUrl => $composableBuilder(
    column: $table.transcriptUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transcriptMimeType => $composableBuilder(
    column: $table.transcriptMimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get videoUrl => $composableBuilder(
    column: $table.videoUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isStarred => $composableBuilder(
    column: $table.isStarred,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get firstSeenAt => $composableBuilder(
    column: $table.firstSeenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PodcastsTableTableFilterComposer get podcastId {
    final $$PodcastsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.podcastId,
      referencedTable: $db.podcastsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PodcastsTableTableFilterComposer(
            $db: $db,
            $table: $db.podcastsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> episodeChaptersTableRefs(
    Expression<bool> Function($$EpisodeChaptersTableTableFilterComposer f) f,
  ) {
    final $$EpisodeChaptersTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.episodeChaptersTable,
      getReferencedColumn: (t) => t.episodeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodeChaptersTableTableFilterComposer(
            $db: $db,
            $table: $db.episodeChaptersTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> episodeBookmarksTableRefs(
    Expression<bool> Function($$EpisodeBookmarksTableTableFilterComposer f) f,
  ) {
    final $$EpisodeBookmarksTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.episodeBookmarksTable,
          getReferencedColumn: (t) => t.episodeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EpisodeBookmarksTableTableFilterComposer(
                $db: $db,
                $table: $db.episodeBookmarksTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> playbackProgressTableRefs(
    Expression<bool> Function($$PlaybackProgressTableTableFilterComposer f) f,
  ) {
    final $$PlaybackProgressTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.playbackProgressTable,
          getReferencedColumn: (t) => t.episodeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PlaybackProgressTableTableFilterComposer(
                $db: $db,
                $table: $db.playbackProgressTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> playbackQueueTableRefs(
    Expression<bool> Function($$PlaybackQueueTableTableFilterComposer f) f,
  ) {
    final $$PlaybackQueueTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.playbackQueueTable,
      getReferencedColumn: (t) => t.episodeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaybackQueueTableTableFilterComposer(
            $db: $db,
            $table: $db.playbackQueueTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> downloadsTableRefs(
    Expression<bool> Function($$DownloadsTableTableFilterComposer f) f,
  ) {
    final $$DownloadsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.downloadsTable,
      getReferencedColumn: (t) => t.episodeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DownloadsTableTableFilterComposer(
            $db: $db,
            $table: $db.downloadsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EpisodesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $EpisodesTableTable> {
  $$EpisodesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get guid => $composableBuilder(
    column: $table.guid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stableIdentity => $composableBuilder(
    column: $table.stableIdentity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get htmlDescription => $composableBuilder(
    column: $table.htmlDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get enclosureUrl => $composableBuilder(
    column: $table.enclosureUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get enclosureMimeType => $composableBuilder(
    column: $table.enclosureMimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get enclosureLengthBytes => $composableBuilder(
    column: $table.enclosureLengthBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get artworkUrl => $composableBuilder(
    column: $table.artworkUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get episodeNumber => $composableBuilder(
    column: $table.episodeNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seasonNumber => $composableBuilder(
    column: $table.seasonNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isExplicit => $composableBuilder(
    column: $table.isExplicit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chaptersUrl => $composableBuilder(
    column: $table.chaptersUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transcriptUrl => $composableBuilder(
    column: $table.transcriptUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transcriptMimeType => $composableBuilder(
    column: $table.transcriptMimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get videoUrl => $composableBuilder(
    column: $table.videoUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isStarred => $composableBuilder(
    column: $table.isStarred,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get firstSeenAt => $composableBuilder(
    column: $table.firstSeenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PodcastsTableTableOrderingComposer get podcastId {
    final $$PodcastsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.podcastId,
      referencedTable: $db.podcastsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PodcastsTableTableOrderingComposer(
            $db: $db,
            $table: $db.podcastsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EpisodesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $EpisodesTableTable> {
  $$EpisodesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get guid =>
      $composableBuilder(column: $table.guid, builder: (column) => column);

  GeneratedColumn<String> get stableIdentity => $composableBuilder(
    column: $table.stableIdentity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get htmlDescription => $composableBuilder(
    column: $table.htmlDescription,
    builder: (column) => column,
  );

  GeneratedColumn<String> get enclosureUrl => $composableBuilder(
    column: $table.enclosureUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get enclosureMimeType => $composableBuilder(
    column: $table.enclosureMimeType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get enclosureLengthBytes => $composableBuilder(
    column: $table.enclosureLengthBytes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get artworkUrl => $composableBuilder(
    column: $table.artworkUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get author =>
      $composableBuilder(column: $table.author, builder: (column) => column);

  GeneratedColumn<int> get episodeNumber => $composableBuilder(
    column: $table.episodeNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seasonNumber => $composableBuilder(
    column: $table.seasonNumber,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isExplicit => $composableBuilder(
    column: $table.isExplicit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get chaptersUrl => $composableBuilder(
    column: $table.chaptersUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transcriptUrl => $composableBuilder(
    column: $table.transcriptUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transcriptMimeType => $composableBuilder(
    column: $table.transcriptMimeType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get videoUrl =>
      $composableBuilder(column: $table.videoUrl, builder: (column) => column);

  GeneratedColumn<bool> get isStarred =>
      $composableBuilder(column: $table.isStarred, builder: (column) => column);

  GeneratedColumn<DateTime> get firstSeenAt => $composableBuilder(
    column: $table.firstSeenAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$PodcastsTableTableAnnotationComposer get podcastId {
    final $$PodcastsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.podcastId,
      referencedTable: $db.podcastsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PodcastsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.podcastsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> episodeChaptersTableRefs<T extends Object>(
    Expression<T> Function($$EpisodeChaptersTableTableAnnotationComposer a) f,
  ) {
    final $$EpisodeChaptersTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.episodeChaptersTable,
          getReferencedColumn: (t) => t.episodeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EpisodeChaptersTableTableAnnotationComposer(
                $db: $db,
                $table: $db.episodeChaptersTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> episodeBookmarksTableRefs<T extends Object>(
    Expression<T> Function($$EpisodeBookmarksTableTableAnnotationComposer a) f,
  ) {
    final $$EpisodeBookmarksTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.episodeBookmarksTable,
          getReferencedColumn: (t) => t.episodeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EpisodeBookmarksTableTableAnnotationComposer(
                $db: $db,
                $table: $db.episodeBookmarksTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> playbackProgressTableRefs<T extends Object>(
    Expression<T> Function($$PlaybackProgressTableTableAnnotationComposer a) f,
  ) {
    final $$PlaybackProgressTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.playbackProgressTable,
          getReferencedColumn: (t) => t.episodeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PlaybackProgressTableTableAnnotationComposer(
                $db: $db,
                $table: $db.playbackProgressTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> playbackQueueTableRefs<T extends Object>(
    Expression<T> Function($$PlaybackQueueTableTableAnnotationComposer a) f,
  ) {
    final $$PlaybackQueueTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.playbackQueueTable,
          getReferencedColumn: (t) => t.episodeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PlaybackQueueTableTableAnnotationComposer(
                $db: $db,
                $table: $db.playbackQueueTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> downloadsTableRefs<T extends Object>(
    Expression<T> Function($$DownloadsTableTableAnnotationComposer a) f,
  ) {
    final $$DownloadsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.downloadsTable,
      getReferencedColumn: (t) => t.episodeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DownloadsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.downloadsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EpisodesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EpisodesTableTable,
          EpisodesTableData,
          $$EpisodesTableTableFilterComposer,
          $$EpisodesTableTableOrderingComposer,
          $$EpisodesTableTableAnnotationComposer,
          $$EpisodesTableTableCreateCompanionBuilder,
          $$EpisodesTableTableUpdateCompanionBuilder,
          (EpisodesTableData, $$EpisodesTableTableReferences),
          EpisodesTableData,
          PrefetchHooks Function({
            bool podcastId,
            bool episodeChaptersTableRefs,
            bool episodeBookmarksTableRefs,
            bool playbackProgressTableRefs,
            bool playbackQueueTableRefs,
            bool downloadsTableRefs,
          })
        > {
  $$EpisodesTableTableTableManager(_$AppDatabase db, $EpisodesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EpisodesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EpisodesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EpisodesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> podcastId = const Value.absent(),
                Value<String?> guid = const Value.absent(),
                Value<String> stableIdentity = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> htmlDescription = const Value.absent(),
                Value<String> enclosureUrl = const Value.absent(),
                Value<String?> enclosureMimeType = const Value.absent(),
                Value<int?> enclosureLengthBytes = const Value.absent(),
                Value<DateTime?> publishedAt = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<String?> artworkUrl = const Value.absent(),
                Value<String?> author = const Value.absent(),
                Value<int?> episodeNumber = const Value.absent(),
                Value<int?> seasonNumber = const Value.absent(),
                Value<bool?> isExplicit = const Value.absent(),
                Value<String?> chaptersUrl = const Value.absent(),
                Value<String?> transcriptUrl = const Value.absent(),
                Value<String?> transcriptMimeType = const Value.absent(),
                Value<String?> videoUrl = const Value.absent(),
                Value<bool> isStarred = const Value.absent(),
                Value<DateTime> firstSeenAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EpisodesTableCompanion(
                id: id,
                podcastId: podcastId,
                guid: guid,
                stableIdentity: stableIdentity,
                title: title,
                description: description,
                htmlDescription: htmlDescription,
                enclosureUrl: enclosureUrl,
                enclosureMimeType: enclosureMimeType,
                enclosureLengthBytes: enclosureLengthBytes,
                publishedAt: publishedAt,
                durationMs: durationMs,
                artworkUrl: artworkUrl,
                author: author,
                episodeNumber: episodeNumber,
                seasonNumber: seasonNumber,
                isExplicit: isExplicit,
                chaptersUrl: chaptersUrl,
                transcriptUrl: transcriptUrl,
                transcriptMimeType: transcriptMimeType,
                videoUrl: videoUrl,
                isStarred: isStarred,
                firstSeenAt: firstSeenAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String podcastId,
                Value<String?> guid = const Value.absent(),
                required String stableIdentity,
                required String title,
                Value<String?> description = const Value.absent(),
                Value<String?> htmlDescription = const Value.absent(),
                required String enclosureUrl,
                Value<String?> enclosureMimeType = const Value.absent(),
                Value<int?> enclosureLengthBytes = const Value.absent(),
                Value<DateTime?> publishedAt = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<String?> artworkUrl = const Value.absent(),
                Value<String?> author = const Value.absent(),
                Value<int?> episodeNumber = const Value.absent(),
                Value<int?> seasonNumber = const Value.absent(),
                Value<bool?> isExplicit = const Value.absent(),
                Value<String?> chaptersUrl = const Value.absent(),
                Value<String?> transcriptUrl = const Value.absent(),
                Value<String?> transcriptMimeType = const Value.absent(),
                Value<String?> videoUrl = const Value.absent(),
                Value<bool> isStarred = const Value.absent(),
                required DateTime firstSeenAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => EpisodesTableCompanion.insert(
                id: id,
                podcastId: podcastId,
                guid: guid,
                stableIdentity: stableIdentity,
                title: title,
                description: description,
                htmlDescription: htmlDescription,
                enclosureUrl: enclosureUrl,
                enclosureMimeType: enclosureMimeType,
                enclosureLengthBytes: enclosureLengthBytes,
                publishedAt: publishedAt,
                durationMs: durationMs,
                artworkUrl: artworkUrl,
                author: author,
                episodeNumber: episodeNumber,
                seasonNumber: seasonNumber,
                isExplicit: isExplicit,
                chaptersUrl: chaptersUrl,
                transcriptUrl: transcriptUrl,
                transcriptMimeType: transcriptMimeType,
                videoUrl: videoUrl,
                isStarred: isStarred,
                firstSeenAt: firstSeenAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EpisodesTableTable, EpisodesTableData>(table),
                  $$EpisodesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                podcastId = false,
                episodeChaptersTableRefs = false,
                episodeBookmarksTableRefs = false,
                playbackProgressTableRefs = false,
                playbackQueueTableRefs = false,
                downloadsTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (episodeChaptersTableRefs) db.episodeChaptersTable,
                    if (episodeBookmarksTableRefs) db.episodeBookmarksTable,
                    if (playbackProgressTableRefs) db.playbackProgressTable,
                    if (playbackQueueTableRefs) db.playbackQueueTable,
                    if (downloadsTableRefs) db.downloadsTable,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (podcastId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.podcastId,
                            referencedTable: $$EpisodesTableTableReferences
                                ._podcastIdTable(db),
                            referencedColumn: $$EpisodesTableTableReferences
                                ._podcastIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (episodeChaptersTableRefs)
                        await $_getPrefetchedDataByColumns<
                          EpisodesTableData,
                          $EpisodesTableTable,
                          EpisodeChaptersTableData,
                          $EpisodeChaptersTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$EpisodesTableTableReferences
                              ._episodeChaptersTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EpisodesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).episodeChaptersTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'episode_id',
                          typedResults: items,
                        ),
                      if (episodeBookmarksTableRefs)
                        await $_getPrefetchedDataByColumns<
                          EpisodesTableData,
                          $EpisodesTableTable,
                          EpisodeBookmarksTableData,
                          $EpisodeBookmarksTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$EpisodesTableTableReferences
                              ._episodeBookmarksTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EpisodesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).episodeBookmarksTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'episode_id',
                          typedResults: items,
                        ),
                      if (playbackProgressTableRefs)
                        await $_getPrefetchedDataByColumns<
                          EpisodesTableData,
                          $EpisodesTableTable,
                          PlaybackProgressTableData,
                          $PlaybackProgressTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$EpisodesTableTableReferences
                              ._playbackProgressTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EpisodesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).playbackProgressTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'episode_id',
                          typedResults: items,
                        ),
                      if (playbackQueueTableRefs)
                        await $_getPrefetchedDataByColumns<
                          EpisodesTableData,
                          $EpisodesTableTable,
                          PlaybackQueueTableData,
                          $PlaybackQueueTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$EpisodesTableTableReferences
                              ._playbackQueueTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EpisodesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).playbackQueueTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'episode_id',
                          typedResults: items,
                        ),
                      if (downloadsTableRefs)
                        await $_getPrefetchedDataByColumns<
                          EpisodesTableData,
                          $EpisodesTableTable,
                          DownloadsTableData,
                          $DownloadsTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$EpisodesTableTableReferences
                              ._downloadsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EpisodesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).downloadsTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'episode_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$EpisodesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EpisodesTableTable,
      EpisodesTableData,
      $$EpisodesTableTableFilterComposer,
      $$EpisodesTableTableOrderingComposer,
      $$EpisodesTableTableAnnotationComposer,
      $$EpisodesTableTableCreateCompanionBuilder,
      $$EpisodesTableTableUpdateCompanionBuilder,
      (EpisodesTableData, $$EpisodesTableTableReferences),
      EpisodesTableData,
      PrefetchHooks Function({
        bool podcastId,
        bool episodeChaptersTableRefs,
        bool episodeBookmarksTableRefs,
        bool playbackProgressTableRefs,
        bool playbackQueueTableRefs,
        bool downloadsTableRefs,
      })
    >;
typedef $$EpisodeChaptersTableTableCreateCompanionBuilder =
    EpisodeChaptersTableCompanion Function({
      Value<int> id,
      required String episodeId,
      required int positionIndex,
      required int startMs,
      required String title,
      Value<String?> url,
      Value<String?> imageUrl,
      Value<bool> isSkipped,
    });
typedef $$EpisodeChaptersTableTableUpdateCompanionBuilder =
    EpisodeChaptersTableCompanion Function({
      Value<int> id,
      Value<String> episodeId,
      Value<int> positionIndex,
      Value<int> startMs,
      Value<String> title,
      Value<String?> url,
      Value<String?> imageUrl,
      Value<bool> isSkipped,
    });

final class $$EpisodeChaptersTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $EpisodeChaptersTableTable,
          EpisodeChaptersTableData
        > {
  $$EpisodeChaptersTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EpisodesTableTable _episodeIdTable(_$AppDatabase db) => db
      .episodesTable
      .createAlias('episode_chapters__episode_id__episodes__id');

  $$EpisodesTableTableProcessedTableManager get episodeId {
    final $_column = $_itemColumn<String>('episode_id')!;

    final manager = $$EpisodesTableTableTableManager(
      $_db,
      $_db.episodesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_episodeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EpisodeChaptersTableTableFilterComposer
    extends Composer<_$AppDatabase, $EpisodeChaptersTableTable> {
  $$EpisodeChaptersTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get positionIndex => $composableBuilder(
    column: $table.positionIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startMs => $composableBuilder(
    column: $table.startMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSkipped => $composableBuilder(
    column: $table.isSkipped,
    builder: (column) => ColumnFilters(column),
  );

  $$EpisodesTableTableFilterComposer get episodeId {
    final $$EpisodesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.episodeId,
      referencedTable: $db.episodesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodesTableTableFilterComposer(
            $db: $db,
            $table: $db.episodesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EpisodeChaptersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $EpisodeChaptersTableTable> {
  $$EpisodeChaptersTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get positionIndex => $composableBuilder(
    column: $table.positionIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startMs => $composableBuilder(
    column: $table.startMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSkipped => $composableBuilder(
    column: $table.isSkipped,
    builder: (column) => ColumnOrderings(column),
  );

  $$EpisodesTableTableOrderingComposer get episodeId {
    final $$EpisodesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.episodeId,
      referencedTable: $db.episodesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodesTableTableOrderingComposer(
            $db: $db,
            $table: $db.episodesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EpisodeChaptersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $EpisodeChaptersTableTable> {
  $$EpisodeChaptersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get positionIndex => $composableBuilder(
    column: $table.positionIndex,
    builder: (column) => column,
  );

  GeneratedColumn<int> get startMs =>
      $composableBuilder(column: $table.startMs, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<bool> get isSkipped =>
      $composableBuilder(column: $table.isSkipped, builder: (column) => column);

  $$EpisodesTableTableAnnotationComposer get episodeId {
    final $$EpisodesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.episodeId,
      referencedTable: $db.episodesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.episodesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EpisodeChaptersTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EpisodeChaptersTableTable,
          EpisodeChaptersTableData,
          $$EpisodeChaptersTableTableFilterComposer,
          $$EpisodeChaptersTableTableOrderingComposer,
          $$EpisodeChaptersTableTableAnnotationComposer,
          $$EpisodeChaptersTableTableCreateCompanionBuilder,
          $$EpisodeChaptersTableTableUpdateCompanionBuilder,
          (EpisodeChaptersTableData, $$EpisodeChaptersTableTableReferences),
          EpisodeChaptersTableData,
          PrefetchHooks Function({bool episodeId})
        > {
  $$EpisodeChaptersTableTableTableManager(
    _$AppDatabase db,
    $EpisodeChaptersTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EpisodeChaptersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EpisodeChaptersTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$EpisodeChaptersTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> episodeId = const Value.absent(),
                Value<int> positionIndex = const Value.absent(),
                Value<int> startMs = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> url = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<bool> isSkipped = const Value.absent(),
              }) => EpisodeChaptersTableCompanion(
                id: id,
                episodeId: episodeId,
                positionIndex: positionIndex,
                startMs: startMs,
                title: title,
                url: url,
                imageUrl: imageUrl,
                isSkipped: isSkipped,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String episodeId,
                required int positionIndex,
                required int startMs,
                required String title,
                Value<String?> url = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<bool> isSkipped = const Value.absent(),
              }) => EpisodeChaptersTableCompanion.insert(
                id: id,
                episodeId: episodeId,
                positionIndex: positionIndex,
                startMs: startMs,
                title: title,
                url: url,
                imageUrl: imageUrl,
                isSkipped: isSkipped,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $EpisodeChaptersTableTable,
                    EpisodeChaptersTableData
                  >(table),
                  $$EpisodeChaptersTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({episodeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (episodeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.episodeId,
                        referencedTable: $$EpisodeChaptersTableTableReferences
                            ._episodeIdTable(db),
                        referencedColumn: $$EpisodeChaptersTableTableReferences
                            ._episodeIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$EpisodeChaptersTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EpisodeChaptersTableTable,
      EpisodeChaptersTableData,
      $$EpisodeChaptersTableTableFilterComposer,
      $$EpisodeChaptersTableTableOrderingComposer,
      $$EpisodeChaptersTableTableAnnotationComposer,
      $$EpisodeChaptersTableTableCreateCompanionBuilder,
      $$EpisodeChaptersTableTableUpdateCompanionBuilder,
      (EpisodeChaptersTableData, $$EpisodeChaptersTableTableReferences),
      EpisodeChaptersTableData,
      PrefetchHooks Function({bool episodeId})
    >;
typedef $$EpisodeBookmarksTableTableCreateCompanionBuilder =
    EpisodeBookmarksTableCompanion Function({
      Value<int> id,
      required String episodeId,
      required int positionMs,
      Value<String?> note,
      required DateTime createdAt,
    });
typedef $$EpisodeBookmarksTableTableUpdateCompanionBuilder =
    EpisodeBookmarksTableCompanion Function({
      Value<int> id,
      Value<String> episodeId,
      Value<int> positionMs,
      Value<String?> note,
      Value<DateTime> createdAt,
    });

final class $$EpisodeBookmarksTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $EpisodeBookmarksTableTable,
          EpisodeBookmarksTableData
        > {
  $$EpisodeBookmarksTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EpisodesTableTable _episodeIdTable(_$AppDatabase db) => db
      .episodesTable
      .createAlias('episode_bookmarks__episode_id__episodes__id');

  $$EpisodesTableTableProcessedTableManager get episodeId {
    final $_column = $_itemColumn<String>('episode_id')!;

    final manager = $$EpisodesTableTableTableManager(
      $_db,
      $_db.episodesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_episodeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EpisodeBookmarksTableTableFilterComposer
    extends Composer<_$AppDatabase, $EpisodeBookmarksTableTable> {
  $$EpisodeBookmarksTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get positionMs => $composableBuilder(
    column: $table.positionMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$EpisodesTableTableFilterComposer get episodeId {
    final $$EpisodesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.episodeId,
      referencedTable: $db.episodesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodesTableTableFilterComposer(
            $db: $db,
            $table: $db.episodesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EpisodeBookmarksTableTableOrderingComposer
    extends Composer<_$AppDatabase, $EpisodeBookmarksTableTable> {
  $$EpisodeBookmarksTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get positionMs => $composableBuilder(
    column: $table.positionMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$EpisodesTableTableOrderingComposer get episodeId {
    final $$EpisodesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.episodeId,
      referencedTable: $db.episodesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodesTableTableOrderingComposer(
            $db: $db,
            $table: $db.episodesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EpisodeBookmarksTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $EpisodeBookmarksTableTable> {
  $$EpisodeBookmarksTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get positionMs => $composableBuilder(
    column: $table.positionMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$EpisodesTableTableAnnotationComposer get episodeId {
    final $$EpisodesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.episodeId,
      referencedTable: $db.episodesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.episodesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EpisodeBookmarksTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EpisodeBookmarksTableTable,
          EpisodeBookmarksTableData,
          $$EpisodeBookmarksTableTableFilterComposer,
          $$EpisodeBookmarksTableTableOrderingComposer,
          $$EpisodeBookmarksTableTableAnnotationComposer,
          $$EpisodeBookmarksTableTableCreateCompanionBuilder,
          $$EpisodeBookmarksTableTableUpdateCompanionBuilder,
          (EpisodeBookmarksTableData, $$EpisodeBookmarksTableTableReferences),
          EpisodeBookmarksTableData,
          PrefetchHooks Function({bool episodeId})
        > {
  $$EpisodeBookmarksTableTableTableManager(
    _$AppDatabase db,
    $EpisodeBookmarksTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EpisodeBookmarksTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$EpisodeBookmarksTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$EpisodeBookmarksTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> episodeId = const Value.absent(),
                Value<int> positionMs = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => EpisodeBookmarksTableCompanion(
                id: id,
                episodeId: episodeId,
                positionMs: positionMs,
                note: note,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String episodeId,
                required int positionMs,
                Value<String?> note = const Value.absent(),
                required DateTime createdAt,
              }) => EpisodeBookmarksTableCompanion.insert(
                id: id,
                episodeId: episodeId,
                positionMs: positionMs,
                note: note,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $EpisodeBookmarksTableTable,
                    EpisodeBookmarksTableData
                  >(table),
                  $$EpisodeBookmarksTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({episodeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (episodeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.episodeId,
                        referencedTable: $$EpisodeBookmarksTableTableReferences
                            ._episodeIdTable(db),
                        referencedColumn: $$EpisodeBookmarksTableTableReferences
                            ._episodeIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$EpisodeBookmarksTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EpisodeBookmarksTableTable,
      EpisodeBookmarksTableData,
      $$EpisodeBookmarksTableTableFilterComposer,
      $$EpisodeBookmarksTableTableOrderingComposer,
      $$EpisodeBookmarksTableTableAnnotationComposer,
      $$EpisodeBookmarksTableTableCreateCompanionBuilder,
      $$EpisodeBookmarksTableTableUpdateCompanionBuilder,
      (EpisodeBookmarksTableData, $$EpisodeBookmarksTableTableReferences),
      EpisodeBookmarksTableData,
      PrefetchHooks Function({bool episodeId})
    >;
typedef $$PlaybackProgressTableTableCreateCompanionBuilder =
    PlaybackProgressTableCompanion Function({
      required String episodeId,
      Value<int> positionMs,
      Value<int?> durationMs,
      Value<bool> isCompleted,
      Value<DateTime?> lastPlayedAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$PlaybackProgressTableTableUpdateCompanionBuilder =
    PlaybackProgressTableCompanion Function({
      Value<String> episodeId,
      Value<int> positionMs,
      Value<int?> durationMs,
      Value<bool> isCompleted,
      Value<DateTime?> lastPlayedAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$PlaybackProgressTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PlaybackProgressTableTable,
          PlaybackProgressTableData
        > {
  $$PlaybackProgressTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EpisodesTableTable _episodeIdTable(_$AppDatabase db) => db
      .episodesTable
      .createAlias('playback_progress__episode_id__episodes__id');

  $$EpisodesTableTableProcessedTableManager get episodeId {
    final $_column = $_itemColumn<String>('episode_id')!;

    final manager = $$EpisodesTableTableTableManager(
      $_db,
      $_db.episodesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_episodeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PlaybackProgressTableTableFilterComposer
    extends Composer<_$AppDatabase, $PlaybackProgressTableTable> {
  $$PlaybackProgressTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get positionMs => $composableBuilder(
    column: $table.positionMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastPlayedAt => $composableBuilder(
    column: $table.lastPlayedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$EpisodesTableTableFilterComposer get episodeId {
    final $$EpisodesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.episodeId,
      referencedTable: $db.episodesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodesTableTableFilterComposer(
            $db: $db,
            $table: $db.episodesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaybackProgressTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PlaybackProgressTableTable> {
  $$PlaybackProgressTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get positionMs => $composableBuilder(
    column: $table.positionMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastPlayedAt => $composableBuilder(
    column: $table.lastPlayedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$EpisodesTableTableOrderingComposer get episodeId {
    final $$EpisodesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.episodeId,
      referencedTable: $db.episodesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodesTableTableOrderingComposer(
            $db: $db,
            $table: $db.episodesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaybackProgressTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlaybackProgressTableTable> {
  $$PlaybackProgressTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get positionMs => $composableBuilder(
    column: $table.positionMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastPlayedAt => $composableBuilder(
    column: $table.lastPlayedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$EpisodesTableTableAnnotationComposer get episodeId {
    final $$EpisodesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.episodeId,
      referencedTable: $db.episodesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.episodesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaybackProgressTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlaybackProgressTableTable,
          PlaybackProgressTableData,
          $$PlaybackProgressTableTableFilterComposer,
          $$PlaybackProgressTableTableOrderingComposer,
          $$PlaybackProgressTableTableAnnotationComposer,
          $$PlaybackProgressTableTableCreateCompanionBuilder,
          $$PlaybackProgressTableTableUpdateCompanionBuilder,
          (PlaybackProgressTableData, $$PlaybackProgressTableTableReferences),
          PlaybackProgressTableData,
          PrefetchHooks Function({bool episodeId})
        > {
  $$PlaybackProgressTableTableTableManager(
    _$AppDatabase db,
    $PlaybackProgressTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlaybackProgressTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PlaybackProgressTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PlaybackProgressTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> episodeId = const Value.absent(),
                Value<int> positionMs = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime?> lastPlayedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlaybackProgressTableCompanion(
                episodeId: episodeId,
                positionMs: positionMs,
                durationMs: durationMs,
                isCompleted: isCompleted,
                lastPlayedAt: lastPlayedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String episodeId,
                Value<int> positionMs = const Value.absent(),
                Value<int?> durationMs = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime?> lastPlayedAt = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => PlaybackProgressTableCompanion.insert(
                episodeId: episodeId,
                positionMs: positionMs,
                durationMs: durationMs,
                isCompleted: isCompleted,
                lastPlayedAt: lastPlayedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $PlaybackProgressTableTable,
                    PlaybackProgressTableData
                  >(table),
                  $$PlaybackProgressTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({episodeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (episodeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.episodeId,
                        referencedTable: $$PlaybackProgressTableTableReferences
                            ._episodeIdTable(db),
                        referencedColumn: $$PlaybackProgressTableTableReferences
                            ._episodeIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PlaybackProgressTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlaybackProgressTableTable,
      PlaybackProgressTableData,
      $$PlaybackProgressTableTableFilterComposer,
      $$PlaybackProgressTableTableOrderingComposer,
      $$PlaybackProgressTableTableAnnotationComposer,
      $$PlaybackProgressTableTableCreateCompanionBuilder,
      $$PlaybackProgressTableTableUpdateCompanionBuilder,
      (PlaybackProgressTableData, $$PlaybackProgressTableTableReferences),
      PlaybackProgressTableData,
      PrefetchHooks Function({bool episodeId})
    >;
typedef $$PlaybackQueueTableTableCreateCompanionBuilder =
    PlaybackQueueTableCompanion Function({
      Value<int> id,
      required String episodeId,
      required int queuePosition,
      required DateTime addedAt,
    });
typedef $$PlaybackQueueTableTableUpdateCompanionBuilder =
    PlaybackQueueTableCompanion Function({
      Value<int> id,
      Value<String> episodeId,
      Value<int> queuePosition,
      Value<DateTime> addedAt,
    });

final class $$PlaybackQueueTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PlaybackQueueTableTable,
          PlaybackQueueTableData
        > {
  $$PlaybackQueueTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EpisodesTableTable _episodeIdTable(_$AppDatabase db) =>
      db.episodesTable.createAlias('playback_queue__episode_id__episodes__id');

  $$EpisodesTableTableProcessedTableManager get episodeId {
    final $_column = $_itemColumn<String>('episode_id')!;

    final manager = $$EpisodesTableTableTableManager(
      $_db,
      $_db.episodesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_episodeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PlaybackQueueTableTableFilterComposer
    extends Composer<_$AppDatabase, $PlaybackQueueTableTable> {
  $$PlaybackQueueTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get queuePosition => $composableBuilder(
    column: $table.queuePosition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$EpisodesTableTableFilterComposer get episodeId {
    final $$EpisodesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.episodeId,
      referencedTable: $db.episodesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodesTableTableFilterComposer(
            $db: $db,
            $table: $db.episodesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaybackQueueTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PlaybackQueueTableTable> {
  $$PlaybackQueueTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get queuePosition => $composableBuilder(
    column: $table.queuePosition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$EpisodesTableTableOrderingComposer get episodeId {
    final $$EpisodesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.episodeId,
      referencedTable: $db.episodesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodesTableTableOrderingComposer(
            $db: $db,
            $table: $db.episodesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaybackQueueTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlaybackQueueTableTable> {
  $$PlaybackQueueTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get queuePosition => $composableBuilder(
    column: $table.queuePosition,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  $$EpisodesTableTableAnnotationComposer get episodeId {
    final $$EpisodesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.episodeId,
      referencedTable: $db.episodesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.episodesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaybackQueueTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlaybackQueueTableTable,
          PlaybackQueueTableData,
          $$PlaybackQueueTableTableFilterComposer,
          $$PlaybackQueueTableTableOrderingComposer,
          $$PlaybackQueueTableTableAnnotationComposer,
          $$PlaybackQueueTableTableCreateCompanionBuilder,
          $$PlaybackQueueTableTableUpdateCompanionBuilder,
          (PlaybackQueueTableData, $$PlaybackQueueTableTableReferences),
          PlaybackQueueTableData,
          PrefetchHooks Function({bool episodeId})
        > {
  $$PlaybackQueueTableTableTableManager(
    _$AppDatabase db,
    $PlaybackQueueTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlaybackQueueTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlaybackQueueTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlaybackQueueTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> episodeId = const Value.absent(),
                Value<int> queuePosition = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
              }) => PlaybackQueueTableCompanion(
                id: id,
                episodeId: episodeId,
                queuePosition: queuePosition,
                addedAt: addedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String episodeId,
                required int queuePosition,
                required DateTime addedAt,
              }) => PlaybackQueueTableCompanion.insert(
                id: id,
                episodeId: episodeId,
                queuePosition: queuePosition,
                addedAt: addedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlaybackQueueTableTable, PlaybackQueueTableData>(
                    table,
                  ),
                  $$PlaybackQueueTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({episodeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (episodeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.episodeId,
                        referencedTable: $$PlaybackQueueTableTableReferences
                            ._episodeIdTable(db),
                        referencedColumn: $$PlaybackQueueTableTableReferences
                            ._episodeIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PlaybackQueueTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlaybackQueueTableTable,
      PlaybackQueueTableData,
      $$PlaybackQueueTableTableFilterComposer,
      $$PlaybackQueueTableTableOrderingComposer,
      $$PlaybackQueueTableTableAnnotationComposer,
      $$PlaybackQueueTableTableCreateCompanionBuilder,
      $$PlaybackQueueTableTableUpdateCompanionBuilder,
      (PlaybackQueueTableData, $$PlaybackQueueTableTableReferences),
      PlaybackQueueTableData,
      PrefetchHooks Function({bool episodeId})
    >;
typedef $$DownloadsTableTableCreateCompanionBuilder =
    DownloadsTableCompanion Function({
      required String episodeId,
      required String status,
      Value<String?> localPath,
      Value<int> bytesDownloaded,
      Value<int?> totalBytes,
      Value<String?> errorMessage,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$DownloadsTableTableUpdateCompanionBuilder =
    DownloadsTableCompanion Function({
      Value<String> episodeId,
      Value<String> status,
      Value<String?> localPath,
      Value<int> bytesDownloaded,
      Value<int?> totalBytes,
      Value<String?> errorMessage,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$DownloadsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $DownloadsTableTable,
          DownloadsTableData
        > {
  $$DownloadsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EpisodesTableTable _episodeIdTable(_$AppDatabase db) =>
      db.episodesTable.createAlias('downloads__episode_id__episodes__id');

  $$EpisodesTableTableProcessedTableManager get episodeId {
    final $_column = $_itemColumn<String>('episode_id')!;

    final manager = $$EpisodesTableTableTableManager(
      $_db,
      $_db.episodesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_episodeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DownloadsTableTableFilterComposer
    extends Composer<_$AppDatabase, $DownloadsTableTable> {
  $$DownloadsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bytesDownloaded => $composableBuilder(
    column: $table.bytesDownloaded,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalBytes => $composableBuilder(
    column: $table.totalBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$EpisodesTableTableFilterComposer get episodeId {
    final $$EpisodesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.episodeId,
      referencedTable: $db.episodesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodesTableTableFilterComposer(
            $db: $db,
            $table: $db.episodesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DownloadsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DownloadsTableTable> {
  $$DownloadsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bytesDownloaded => $composableBuilder(
    column: $table.bytesDownloaded,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalBytes => $composableBuilder(
    column: $table.totalBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$EpisodesTableTableOrderingComposer get episodeId {
    final $$EpisodesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.episodeId,
      referencedTable: $db.episodesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodesTableTableOrderingComposer(
            $db: $db,
            $table: $db.episodesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DownloadsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DownloadsTableTable> {
  $$DownloadsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<int> get bytesDownloaded => $composableBuilder(
    column: $table.bytesDownloaded,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalBytes => $composableBuilder(
    column: $table.totalBytes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get errorMessage => $composableBuilder(
    column: $table.errorMessage,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$EpisodesTableTableAnnotationComposer get episodeId {
    final $$EpisodesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.episodeId,
      referencedTable: $db.episodesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EpisodesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.episodesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DownloadsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DownloadsTableTable,
          DownloadsTableData,
          $$DownloadsTableTableFilterComposer,
          $$DownloadsTableTableOrderingComposer,
          $$DownloadsTableTableAnnotationComposer,
          $$DownloadsTableTableCreateCompanionBuilder,
          $$DownloadsTableTableUpdateCompanionBuilder,
          (DownloadsTableData, $$DownloadsTableTableReferences),
          DownloadsTableData,
          PrefetchHooks Function({bool episodeId})
        > {
  $$DownloadsTableTableTableManager(
    _$AppDatabase db,
    $DownloadsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DownloadsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DownloadsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DownloadsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> episodeId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> localPath = const Value.absent(),
                Value<int> bytesDownloaded = const Value.absent(),
                Value<int?> totalBytes = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DownloadsTableCompanion(
                episodeId: episodeId,
                status: status,
                localPath: localPath,
                bytesDownloaded: bytesDownloaded,
                totalBytes: totalBytes,
                errorMessage: errorMessage,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String episodeId,
                required String status,
                Value<String?> localPath = const Value.absent(),
                Value<int> bytesDownloaded = const Value.absent(),
                Value<int?> totalBytes = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => DownloadsTableCompanion.insert(
                episodeId: episodeId,
                status: status,
                localPath: localPath,
                bytesDownloaded: bytesDownloaded,
                totalBytes: totalBytes,
                errorMessage: errorMessage,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DownloadsTableTable, DownloadsTableData>(table),
                  $$DownloadsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({episodeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (episodeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.episodeId,
                        referencedTable: $$DownloadsTableTableReferences
                            ._episodeIdTable(db),
                        referencedColumn: $$DownloadsTableTableReferences
                            ._episodeIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DownloadsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DownloadsTableTable,
      DownloadsTableData,
      $$DownloadsTableTableFilterComposer,
      $$DownloadsTableTableOrderingComposer,
      $$DownloadsTableTableAnnotationComposer,
      $$DownloadsTableTableCreateCompanionBuilder,
      $$DownloadsTableTableUpdateCompanionBuilder,
      (DownloadsTableData, $$DownloadsTableTableReferences),
      DownloadsTableData,
      PrefetchHooks Function({bool episodeId})
    >;
typedef $$AppPreferencesTableTableCreateCompanionBuilder =
    AppPreferencesTableCompanion Function({
      Value<int> id,
      Value<double> playbackSpeed,
      Value<int> skipBackwardSec,
      Value<int> skipForwardSec,
      Value<bool> rewindOnResume,
      Value<bool> hidePlayed,
      Value<bool> wifiOnlyDownloads,
      Value<bool> autoDownload,
      Value<bool> deleteAfterPlayed,
      Value<bool> notificationsEnabled,
      Value<String> themePreference,
      Value<double> textScale,
      Value<bool> reduceMotion,
      Value<String> librarySort,
      Value<String> libraryViewMode,
    });
typedef $$AppPreferencesTableTableUpdateCompanionBuilder =
    AppPreferencesTableCompanion Function({
      Value<int> id,
      Value<double> playbackSpeed,
      Value<int> skipBackwardSec,
      Value<int> skipForwardSec,
      Value<bool> rewindOnResume,
      Value<bool> hidePlayed,
      Value<bool> wifiOnlyDownloads,
      Value<bool> autoDownload,
      Value<bool> deleteAfterPlayed,
      Value<bool> notificationsEnabled,
      Value<String> themePreference,
      Value<double> textScale,
      Value<bool> reduceMotion,
      Value<String> librarySort,
      Value<String> libraryViewMode,
    });

class $$AppPreferencesTableTableFilterComposer
    extends Composer<_$AppDatabase, $AppPreferencesTableTable> {
  $$AppPreferencesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get playbackSpeed => $composableBuilder(
    column: $table.playbackSpeed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get skipBackwardSec => $composableBuilder(
    column: $table.skipBackwardSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get skipForwardSec => $composableBuilder(
    column: $table.skipForwardSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get rewindOnResume => $composableBuilder(
    column: $table.rewindOnResume,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hidePlayed => $composableBuilder(
    column: $table.hidePlayed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get wifiOnlyDownloads => $composableBuilder(
    column: $table.wifiOnlyDownloads,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autoDownload => $composableBuilder(
    column: $table.autoDownload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleteAfterPlayed => $composableBuilder(
    column: $table.deleteAfterPlayed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themePreference => $composableBuilder(
    column: $table.themePreference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get textScale => $composableBuilder(
    column: $table.textScale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reduceMotion => $composableBuilder(
    column: $table.reduceMotion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get librarySort => $composableBuilder(
    column: $table.librarySort,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get libraryViewMode => $composableBuilder(
    column: $table.libraryViewMode,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppPreferencesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AppPreferencesTableTable> {
  $$AppPreferencesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get playbackSpeed => $composableBuilder(
    column: $table.playbackSpeed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get skipBackwardSec => $composableBuilder(
    column: $table.skipBackwardSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get skipForwardSec => $composableBuilder(
    column: $table.skipForwardSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get rewindOnResume => $composableBuilder(
    column: $table.rewindOnResume,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hidePlayed => $composableBuilder(
    column: $table.hidePlayed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get wifiOnlyDownloads => $composableBuilder(
    column: $table.wifiOnlyDownloads,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoDownload => $composableBuilder(
    column: $table.autoDownload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleteAfterPlayed => $composableBuilder(
    column: $table.deleteAfterPlayed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themePreference => $composableBuilder(
    column: $table.themePreference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get textScale => $composableBuilder(
    column: $table.textScale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reduceMotion => $composableBuilder(
    column: $table.reduceMotion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get librarySort => $composableBuilder(
    column: $table.librarySort,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get libraryViewMode => $composableBuilder(
    column: $table.libraryViewMode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppPreferencesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppPreferencesTableTable> {
  $$AppPreferencesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get playbackSpeed => $composableBuilder(
    column: $table.playbackSpeed,
    builder: (column) => column,
  );

  GeneratedColumn<int> get skipBackwardSec => $composableBuilder(
    column: $table.skipBackwardSec,
    builder: (column) => column,
  );

  GeneratedColumn<int> get skipForwardSec => $composableBuilder(
    column: $table.skipForwardSec,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get rewindOnResume => $composableBuilder(
    column: $table.rewindOnResume,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hidePlayed => $composableBuilder(
    column: $table.hidePlayed,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get wifiOnlyDownloads => $composableBuilder(
    column: $table.wifiOnlyDownloads,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get autoDownload => $composableBuilder(
    column: $table.autoDownload,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleteAfterPlayed => $composableBuilder(
    column: $table.deleteAfterPlayed,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themePreference => $composableBuilder(
    column: $table.themePreference,
    builder: (column) => column,
  );

  GeneratedColumn<double> get textScale =>
      $composableBuilder(column: $table.textScale, builder: (column) => column);

  GeneratedColumn<bool> get reduceMotion => $composableBuilder(
    column: $table.reduceMotion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get librarySort => $composableBuilder(
    column: $table.librarySort,
    builder: (column) => column,
  );

  GeneratedColumn<String> get libraryViewMode => $composableBuilder(
    column: $table.libraryViewMode,
    builder: (column) => column,
  );
}

class $$AppPreferencesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppPreferencesTableTable,
          AppPreferencesTableData,
          $$AppPreferencesTableTableFilterComposer,
          $$AppPreferencesTableTableOrderingComposer,
          $$AppPreferencesTableTableAnnotationComposer,
          $$AppPreferencesTableTableCreateCompanionBuilder,
          $$AppPreferencesTableTableUpdateCompanionBuilder,
          (
            AppPreferencesTableData,
            BaseReferences<
              _$AppDatabase,
              $AppPreferencesTableTable,
              AppPreferencesTableData
            >,
          ),
          AppPreferencesTableData,
          PrefetchHooks Function()
        > {
  $$AppPreferencesTableTableTableManager(
    _$AppDatabase db,
    $AppPreferencesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppPreferencesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppPreferencesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AppPreferencesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<double> playbackSpeed = const Value.absent(),
                Value<int> skipBackwardSec = const Value.absent(),
                Value<int> skipForwardSec = const Value.absent(),
                Value<bool> rewindOnResume = const Value.absent(),
                Value<bool> hidePlayed = const Value.absent(),
                Value<bool> wifiOnlyDownloads = const Value.absent(),
                Value<bool> autoDownload = const Value.absent(),
                Value<bool> deleteAfterPlayed = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<String> themePreference = const Value.absent(),
                Value<double> textScale = const Value.absent(),
                Value<bool> reduceMotion = const Value.absent(),
                Value<String> librarySort = const Value.absent(),
                Value<String> libraryViewMode = const Value.absent(),
              }) => AppPreferencesTableCompanion(
                id: id,
                playbackSpeed: playbackSpeed,
                skipBackwardSec: skipBackwardSec,
                skipForwardSec: skipForwardSec,
                rewindOnResume: rewindOnResume,
                hidePlayed: hidePlayed,
                wifiOnlyDownloads: wifiOnlyDownloads,
                autoDownload: autoDownload,
                deleteAfterPlayed: deleteAfterPlayed,
                notificationsEnabled: notificationsEnabled,
                themePreference: themePreference,
                textScale: textScale,
                reduceMotion: reduceMotion,
                librarySort: librarySort,
                libraryViewMode: libraryViewMode,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<double> playbackSpeed = const Value.absent(),
                Value<int> skipBackwardSec = const Value.absent(),
                Value<int> skipForwardSec = const Value.absent(),
                Value<bool> rewindOnResume = const Value.absent(),
                Value<bool> hidePlayed = const Value.absent(),
                Value<bool> wifiOnlyDownloads = const Value.absent(),
                Value<bool> autoDownload = const Value.absent(),
                Value<bool> deleteAfterPlayed = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<String> themePreference = const Value.absent(),
                Value<double> textScale = const Value.absent(),
                Value<bool> reduceMotion = const Value.absent(),
                Value<String> librarySort = const Value.absent(),
                Value<String> libraryViewMode = const Value.absent(),
              }) => AppPreferencesTableCompanion.insert(
                id: id,
                playbackSpeed: playbackSpeed,
                skipBackwardSec: skipBackwardSec,
                skipForwardSec: skipForwardSec,
                rewindOnResume: rewindOnResume,
                hidePlayed: hidePlayed,
                wifiOnlyDownloads: wifiOnlyDownloads,
                autoDownload: autoDownload,
                deleteAfterPlayed: deleteAfterPlayed,
                notificationsEnabled: notificationsEnabled,
                themePreference: themePreference,
                textScale: textScale,
                reduceMotion: reduceMotion,
                librarySort: librarySort,
                libraryViewMode: libraryViewMode,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $AppPreferencesTableTable,
                    AppPreferencesTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AppPreferencesTableTable,
                    AppPreferencesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppPreferencesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppPreferencesTableTable,
      AppPreferencesTableData,
      $$AppPreferencesTableTableFilterComposer,
      $$AppPreferencesTableTableOrderingComposer,
      $$AppPreferencesTableTableAnnotationComposer,
      $$AppPreferencesTableTableCreateCompanionBuilder,
      $$AppPreferencesTableTableUpdateCompanionBuilder,
      (
        AppPreferencesTableData,
        BaseReferences<
          _$AppDatabase,
          $AppPreferencesTableTable,
          AppPreferencesTableData
        >,
      ),
      AppPreferencesTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PodcastsTableTableTableManager get podcastsTable =>
      $$PodcastsTableTableTableManager(_db, _db.podcastsTable);
  $$SubscriptionsTableTableTableManager get subscriptionsTable =>
      $$SubscriptionsTableTableTableManager(_db, _db.subscriptionsTable);
  $$EpisodesTableTableTableManager get episodesTable =>
      $$EpisodesTableTableTableManager(_db, _db.episodesTable);
  $$EpisodeChaptersTableTableTableManager get episodeChaptersTable =>
      $$EpisodeChaptersTableTableTableManager(_db, _db.episodeChaptersTable);
  $$EpisodeBookmarksTableTableTableManager get episodeBookmarksTable =>
      $$EpisodeBookmarksTableTableTableManager(_db, _db.episodeBookmarksTable);
  $$PlaybackProgressTableTableTableManager get playbackProgressTable =>
      $$PlaybackProgressTableTableTableManager(_db, _db.playbackProgressTable);
  $$PlaybackQueueTableTableTableManager get playbackQueueTable =>
      $$PlaybackQueueTableTableTableManager(_db, _db.playbackQueueTable);
  $$DownloadsTableTableTableManager get downloadsTable =>
      $$DownloadsTableTableTableManager(_db, _db.downloadsTable);
  $$AppPreferencesTableTableTableManager get appPreferencesTable =>
      $$AppPreferencesTableTableTableManager(_db, _db.appPreferencesTable);
}
