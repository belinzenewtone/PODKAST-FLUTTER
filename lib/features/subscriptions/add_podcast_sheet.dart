import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/theme/app_motion.dart';
import 'package:podcast_player/core/errors/app_failure.dart';
import 'package:podcast_player/data/opml/opml_service.dart';
import 'package:podcast_player/domain/models/podcast_models.dart';

/// Opens the Add Podcast by RSS URL sheet/dialog.
Future<Podcast?> showAddRssSheet(BuildContext context) {
  final isWide = MediaQuery.sizeOf(context).width >= 840;
  if (isWide) {
    return showDialog<Podcast>(
      context: context,
      builder: (_) => Dialog(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: const _AddRssContent(),
        ),
      ),
    );
  }
  return showModalBottomSheet<Podcast>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
      child: const _AddRssContent(),
    ),
  );
}

class _AddRssContent extends ConsumerStatefulWidget {
  const _AddRssContent();

  @override
  ConsumerState<_AddRssContent> createState() => _AddRssContentState();
}

class _AddRssContentState extends ConsumerState<_AddRssContent> {
  final _controller = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    if (data?.text != null && mounted) {
      setState(() {
        _controller.text = data!.text!.trim();
        _error = null;
      });
    }
  }

  Future<void> _submit() async {
    final raw = _controller.text.trim();
    if (raw.isEmpty || _loading) return;
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final podcast = await ref
          .read(feedSyncServiceProvider)
          .addPodcastByUrl(raw);
      if (mounted) {
        Navigator.of(context).pop(podcast);
      }
    } on AppFailure catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = e.message;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error =
              'Could not add this feed. Please check the URL and try again.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SmoothSize(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Add by RSS address',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Paste the RSS feed address from the publisher’s website.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              enabled: !_loading,
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              onChanged: (_) => setState(() => _error = null),
              decoration: InputDecoration(
                hintText: 'https://example.com/feed.xml',
                prefixIcon: const Icon(Icons.link),
                suffixIcon: TextButton(
                  onPressed: _loading ? null : _paste,
                  child: const Text('Paste'),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                errorText: _error,
                helperText: _error == null
                    ? 'Only http and https addresses are supported.'
                    : null,
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _loading || _controller.text.trim().isEmpty
                  ? null
                  : _submit,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
                shape: const StadiumBorder(),
              ),
              child: _loading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Add podcast'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Opens the OPML Import sheet/dialog (paste OPML XML to preview & import).
Future<void> showOpmlImportSheet(BuildContext context) {
  final isWide = MediaQuery.sizeOf(context).width >= 840;
  if (isWide) {
    return showDialog<void>(
      context: context,
      builder: (_) => Dialog(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: const _OpmlImportContent(),
        ),
      ),
    );
  }
  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
      child: const _OpmlImportContent(),
    ),
  );
}

class _OpmlImportContent extends ConsumerStatefulWidget {
  const _OpmlImportContent();

  @override
  ConsumerState<_OpmlImportContent> createState() => _OpmlImportContentState();
}

class _OpmlImportContentState extends ConsumerState<_OpmlImportContent> {
  final _xmlCtrl = TextEditingController();
  List<OpmlFeedEntry>? _parsed;
  final Set<String> _selected = {};
  bool _importing = false;
  String? _error;
  String? _summary;

  @override
  void dispose() {
    _xmlCtrl.dispose();
    super.dispose();
  }

  void _parse() {
    setState(() => _error = null);
    try {
      final entries = ref.read(opmlServiceProvider).parseOpml(_xmlCtrl.text);
      if (entries.isEmpty) {
        setState(
          () => _error = 'No valid podcast feed URLs found in this OPML.',
        );
        return;
      }
      setState(() {
        _parsed = entries;
        _selected
          ..clear()
          ..addAll(entries.map((e) => e.feedUrl));
      });
    } on AppFailure catch (e) {
      setState(() => _error = e.message);
    }
  }

  Future<void> _importSelected() async {
    final entries = _parsed!
        .where((e) => _selected.contains(e.feedUrl))
        .toList();
    setState(() => _importing = true);
    final report = await ref
        .read(feedSyncServiceProvider)
        .importOpmlEntries(entries);
    if (mounted) {
      setState(() {
        _importing = false;
        _summary =
            'Imported ${report.importedCount} podcast${report.importedCount == 1 ? '' : 's'}.'
            '${report.failedCount > 0 ? ' ${report.failedCount} could not be reached.' : ''}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SmoothSize(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Import OPML',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            if (_summary != null) ...[
              Text(_summary!, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Done'),
              ),
            ] else if (_parsed == null) ...[
              Text(
                'Paste the contents of an .opml export from another podcast app.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _xmlCtrl,
                maxLines: 6,
                decoration: InputDecoration(
                  hintText: '<opml version="2.0">...</opml>',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  errorText: _error,
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: _parse,
                child: const Text('Preview subscriptions'),
              ),
            ] else ...[
              Text(
                '${_parsed!.length} podcasts found',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 260),
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: _parsed!.length,
                  itemBuilder: (_, i) {
                    final entry = _parsed![i];
                    final checked = _selected.contains(entry.feedUrl);
                    return CheckboxListTile(
                      value: checked,
                      onChanged: _importing
                          ? null
                          : (v) => setState(() {
                              if (v == true) {
                                _selected.add(entry.feedUrl);
                              } else {
                                _selected.remove(entry.feedUrl);
                              }
                            }),
                      title: Text(
                        entry.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        entry.feedUrl,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      dense: true,
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: _importing || _selected.isEmpty
                    ? null
                    : _importSelected,
                child: _importing
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text('Import ${_selected.length} podcasts'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
