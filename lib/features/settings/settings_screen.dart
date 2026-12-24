import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/theme/app_theme.dart';
import 'package:podcast_player/core/widgets/app_toast.dart';
import 'package:podcast_player/core/widgets/editorial_controls.dart';
import 'package:podcast_player/data/auth/account_service.dart';
import 'package:podcast_player/data/discovery/interests_store.dart';
import 'package:podcast_player/data/ota/ota_service.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';
import 'package:podcast_player/features/onboarding/interests_screen.dart';
import 'package:podcast_player/features/player/player_sheets.dart';
import 'package:podcast_player/features/subscriptions/add_podcast_sheet.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key, this.standalone = false});

  final bool standalone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 840;
    final hPad = isWide ? AppTokens.desktopGutter : AppTokens.mobileGutter;
    final prefs =
        ref.watch(preferencesProvider).value ?? const PlaybackPreferences();
    final repo = ref.read(preferencesRepositoryProvider);
    final account = ref.watch(accountProvider);
    final interests = ref.watch(interestsProvider);
    final ota = ref.watch(otaProvider);

    void update(PlaybackPreferences next) => repo.savePreferences(next);

    final session = account.session;
    final updateLabel = switch (ota.phase) {
      OtaPhase.checking => 'Checking for updates…',
      OtaPhase.upToDate => '$kFlutterAppVersion · Up to date',
      OtaPhase.available => 'v${ota.latestVersion} available',
      OtaPhase.error => ota.message ?? 'Could not check for updates.',
      OtaPhase.idle => 'Version $kFlutterAppVersion',
    };

    final body = ListView(
      padding: EdgeInsets.fromLTRB(
        hPad,
        isWide ? 28 : (standalone ? 4 : 16),
        hPad,
        isWide ? 40 : 100,
      ),
      children: [
        EditorialPageHeader(
          title: 'Settings',
          isWide: isWide,
          topPadding: 0,
          bottomPadding: 8,
          horizontalPadding: 0,
        ),
        const _GroupTitle('ACCOUNT'),
        _GroupCard(
          children: [
            _AccountSettingRow(
              session: session,
              syncing: account.syncStatus == AccountSyncStatus.syncing,
              onTap: () => context.push(session == null ? '/auth' : '/account'),
            ),
          ],
        ),
        const _GroupTitle('PLAYBACK'),
        _GroupCard(
          children: [
            _SettingRow(
              title: 'Skip back',
              trailing: EditorialSegmentedControl<int>(
                compact: true,
                segments: const [
                  EditorialSegment(value: 10, label: '10s'),
                  EditorialSegment(value: 15, label: '15s'),
                  EditorialSegment(value: 30, label: '30s'),
                ],
                selected: prefs.skipBackwardSeconds,
                onChanged: (v) =>
                    update(prefs.copyWith(skipBackwardSeconds: v)),
              ),
            ),
            _SettingRow(
              title: 'Skip forward',
              trailing: EditorialSegmentedControl<int>(
                compact: true,
                segments: const [
                  EditorialSegment(value: 15, label: '15s'),
                  EditorialSegment(value: 30, label: '30s'),
                  EditorialSegment(value: 45, label: '45s'),
                ],
                selected: prefs.skipForwardSeconds,
                onChanged: (v) => update(prefs.copyWith(skipForwardSeconds: v)),
              ),
            ),
            _SettingRow(
              title: 'Default speed',
              onTap: () => showSpeedSheet(context, ref),
              trailing: Text(
                '${prefs.playbackSpeed}×',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.primary,
                  fontFeatures: AppTokens.tabularFigures,
                ),
              ),
            ),
            SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 2,
              ),
              title: const Text(
                'Rewind slightly on resume',
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w500),
              ),
              subtitle: const Text('3 seconds, so you never lose your place'),
              value: prefs.rewindOnResume,
              onChanged: (v) => update(prefs.copyWith(rewindOnResume: v)),
            ),
            SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 2,
              ),
              title: const Text(
                'Hide played episodes',
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w500),
              ),
              subtitle: const Text('In every podcast episode list'),
              value: prefs.hidePlayed,
              onChanged: (v) => update(prefs.copyWith(hidePlayed: v)),
            ),
          ],
        ),
        const _GroupTitle('DOWNLOADS'),
        _GroupCard(
          children: [
            SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 2,
              ),
              title: const Text(
                'Download on Wi-Fi only',
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w500),
              ),
              value: prefs.wifiOnlyDownloads,
              onChanged: (v) => update(prefs.copyWith(wifiOnlyDownloads: v)),
            ),
            SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 2,
              ),
              title: const Text(
                'Delete after playing',
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w500),
              ),
              value: prefs.deleteAfterPlayed,
              onChanged: (v) => update(prefs.copyWith(deleteAfterPlayed: v)),
            ),
          ],
        ),
        const _GroupTitle('LIBRARY & FEEDS'),
        _GroupCard(
          children: [
            _SettingRow(
              title: 'Refresh all feeds',
              trailing: Icon(
                Icons.refresh_rounded,
                size: 20,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              onTap: () async {
                AppToast.show(
                  context,
                  'Refreshing subscribed feeds…',
                  icon: Icons.refresh_rounded,
                );
                final n = await ref
                    .read(feedSyncServiceProvider)
                    .refreshAllSubscribed();
                if (context.mounted) {
                  AppToast.show(
                    context,
                    n > 0
                        ? 'Updated $n feed${n == 1 ? '' : 's'}'
                        : 'All feeds up to date',
                    icon: Icons.check_rounded,
                  );
                }
              },
            ),
            _SettingRow(
              title: 'Import subscriptions (OPML)',
              trailing: Icon(
                Icons.upload_file_outlined,
                size: 20,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              onTap: () => showOpmlImportSheet(context),
            ),
            _SettingRow(
              title: 'Export subscriptions (OPML)',
              subtitle: 'Copies OPML XML to clipboard',
              trailing: Icon(
                Icons.download_for_offline_outlined,
                size: 20,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              onTap: () async {
                final xml = await ref
                    .read(feedSyncServiceProvider)
                    .exportSubscribedOpml();
                await Clipboard.setData(ClipboardData(text: xml));
                if (context.mounted) {
                  AppToast.show(
                    context,
                    'OPML copied to clipboard',
                    icon: Icons.check_rounded,
                  );
                }
              },
            ),
          ],
        ),
        const _GroupTitle('APPEARANCE & ACCESSIBILITY'),
        _GroupCard(
          children: [
            _SettingRow(
              title: 'Theme',
              trailing: EditorialSegmentedControl<AppThemePreference>(
                compact: true,
                useSoftAccent: false,
                segments: const [
                  EditorialSegment(
                    value: AppThemePreference.system,
                    label: 'Auto',
                  ),
                  EditorialSegment(
                    value: AppThemePreference.light,
                    label: 'Light',
                  ),
                  EditorialSegment(
                    value: AppThemePreference.dark,
                    label: 'Dark',
                  ),
                ],
                selected: prefs.themePreference,
                onChanged: (v) => update(prefs.copyWith(themePreference: v)),
              ),
            ),
            _SettingRow(
              title: 'Text size',
              trailing: EditorialSegmentedControl<double>(
                compact: true,
                useSoftAccent: false,
                segments: const [
                  EditorialSegment(value: 0.92, label: 'Small'),
                  EditorialSegment(value: 1.0, label: 'Default'),
                  EditorialSegment(value: 1.14, label: 'Large'),
                ],
                selected: prefs.textScale,
                onChanged: (v) => update(prefs.copyWith(textScale: v)),
              ),
            ),
            SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 2,
              ),
              title: const Text(
                'Reduce motion',
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w500),
              ),
              value: prefs.reduceMotion,
              onChanged: (v) => update(prefs.copyWith(reduceMotion: v)),
            ),
            _SettingRow(
              title: 'Interests',
              subtitle: interests.topics.isEmpty
                  ? 'Pick topics for Discover'
                  : interests.topics.join(', '),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () {
                Navigator.of(context, rootNavigator: true).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const InterestsScreen(editing: true),
                  ),
                );
              },
            ),
          ],
        ),
        if (isWide) ...[
          const _GroupTitle('KEYBOARD SHORTCUTS'),
          const _GroupCard(
            children: [
              _SettingRow(title: 'Play / pause', trailing: Text('Space')),
              _SettingRow(
                title: 'Seek back / forward',
                trailing: Text('←  /  →'),
              ),
              _SettingRow(title: 'Search Discover', trailing: Text('Ctrl + K')),
              _SettingRow(title: 'Close panel', trailing: Text('Esc')),
            ],
          ),
        ],
        const _GroupTitle('UPDATES'),
        _GroupCard(
          children: [
            _SettingRow(
              title: 'App updates',
              subtitle: session?.isBetaChannel == true
                  ? '$updateLabel · Beta channel'
                  : updateLabel,
              trailing: ota.phase == OtaPhase.checking
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.refresh_rounded),
              onTap: () => ref
                  .read(otaProvider.notifier)
                  .check(includePrereleases: session?.isBetaChannel == true),
            ),
            if (ota.phase == OtaPhase.available) ...[
              _SettingRow(
                title: 'Copy release page',
                subtitle: ota.releaseUrl,
                trailing: const Icon(Icons.link_rounded),
                onTap: () async {
                  final url = ota.releaseUrl;
                  if (url == null || url.isEmpty) return;
                  await Clipboard.setData(ClipboardData(text: url));
                  if (context.mounted) {
                    AppToast.show(context, 'Release page copied');
                  }
                },
              ),
              if ((ota.notes ?? '').trim().isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
                  child: Text(
                    ota.notes!.trim(),
                    maxLines: 6,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall,
                  ),
                ),
            ],
          ],
        ),
        const _GroupTitle('ABOUT'),
        _GroupCard(
          children: [
            const _SettingRow(title: 'Version', trailing: Text(kFlutterAppVersion)),
            _SettingRow(
              title: 'Your data',
              subtitle: session == null
                  ? 'Stored locally on this device. Sign-in is optional.'
                  : 'Local-first. Cloud sync is optional.',
            ),
          ],
        ),
      ],
    );

    if (standalone) {
      return Scaffold(appBar: AppBar(), body: body);
    }
    return body;
  }
}

class _AccountSettingRow extends StatelessWidget {
  const _AccountSettingRow({
    required this.session,
    required this.syncing,
    required this.onTap,
  });

  final AccountSession? session;
  final bool syncing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final initials = (session?.displayName ?? '')
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .take(2)
        .map((w) => w[0].toUpperCase())
        .join();
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: theme.colorScheme.primaryContainer,
              foregroundColor: theme.colorScheme.primary,
              child: session == null
                  ? const Icon(Icons.person_outline_rounded, size: 20)
                  : Text(
                      initials.isEmpty ? '?' : initials,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    session?.displayName ?? 'Sign in to sync',
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    session == null
                        ? 'Sync shows, history & bookmarks across devices'
                        : (syncing ? 'Syncing…' : session!.email),
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            OutlinedButton(
              onPressed: onTap,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(0, 34),
                padding: const EdgeInsets.symmetric(horizontal: 14),
                visualDensity: VisualDensity.compact,
              ),
              child: Text(session == null ? 'Sign in' : 'Manage'),
            ),
          ],
        ),
      ),
    );
  }
}

class _GroupTitle extends StatelessWidget {
  const _GroupTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 22, 4, 8),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          letterSpacing: 1.2,
          fontWeight: FontWeight.w700,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _GroupCard extends StatelessWidget {
  const _GroupCard({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return EditorialHairlineCard(
      borderRadius: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const Divider(height: 1),
            children[i],
          ],
        ],
      ),
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final narrow = MediaQuery.sizeOf(context).width < 340 && trailing is EditorialSegmentedControl;
    final row = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      child: narrow
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(subtitle!, style: theme.textTheme.bodySmall),
                ],
                if (trailing != null) ...[
                  const SizedBox(height: 10),
                  trailing!,
                ],
              ],
            )
          : Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(subtitle!, style: theme.textTheme.bodySmall),
                      ],
                    ],
                  ),
                ),
                if (trailing != null) ...[const SizedBox(width: 12), trailing!],
              ],
            ),
    );
    if (onTap == null) return row;
    return InkWell(onTap: onTap, child: row);
  }
}
