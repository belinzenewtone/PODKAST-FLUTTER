import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/theme/app_theme.dart';
import 'package:podcast_player/core/widgets/app_brand_mark.dart';
import 'package:podcast_player/core/widgets/app_toast.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/core/widgets/editorial_controls.dart';
import 'package:podcast_player/data/discovery/interests_store.dart';

class InterestsGate extends ConsumerWidget {
  const InterestsGate({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(skipInterestsOnboardingProvider)) return child;
    final interests = ref.watch(interestsProvider);
    if (!interests.ready) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (!interests.onboardingDone) {
      return const InterestsScreen();
    }
    return child;
  }
}

class InterestsScreen extends ConsumerStatefulWidget {
  const InterestsScreen({super.key, this.editing = false});

  final bool editing;

  @override
  ConsumerState<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends ConsumerState<InterestsScreen> {
  late final Set<String> _selected;

  @override
  void initState() {
    super.initState();
    _selected = {...ref.read(interestsProvider).topics};
  }

  Future<void> _done({required bool save}) async {
    final notifier = ref.read(interestsProvider.notifier);
    if (save) {
      await notifier.save(_selected.toList());
      if (mounted) {
        AppToast.show(
          context,
          _selected.isEmpty
              ? 'Interests cleared'
              : 'Discover set for ${_selected.length} ${_selected.length == 1 ? 'topic' : 'topics'}',
        );
      }
    } else if (!widget.editing) {
      await notifier.skip();
    }
    if (widget.editing && mounted) Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 840;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: isWide ? 560 : 520),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
              children: [
                Row(
                  children: [
                    const AppBrandMark(size: 36),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'PODKAST',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontFamily: AppTokens.serifFamily,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ),
                    if (widget.editing)
                      IconButton(
                        tooltip: 'Close',
                        onPressed: () => Navigator.of(context).maybePop(),
                        icon: const Icon(Icons.close_rounded),
                      ),
                  ],
                ),
                const SizedBox(height: 22),
                Text(
                  widget.editing
                      ? 'Your interests'
                          : 'What do you like to listen to?',
                      style: theme.textTheme.headlineLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Pick a few topics so Discover can curate podcast recommendations around your tastes.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 22),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: theme.dividerColor),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            for (final topic in kDiscoverTopics)
                              EditorialFilterPill(
                                label: topic,
                                selected: _selected.contains(topic),
                                onTap: () {
                                  setState(() {
                                    if (_selected.contains(topic)) {
                                      _selected.remove(topic);
                                    } else {
                                      _selected.add(topic);
                                    }
                                  });
                                },
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        TextButton(
                          onPressed: () => _done(save: false),
                          child: Text(
                            widget.editing ? 'Cancel' : 'Skip for now',
                          ),
                        ),
                        const Spacer(),
                        FilledButton(
                          onPressed: () => _done(save: true),
                          child: Text(
                            widget.editing
                                ? (_selected.isEmpty
                                      ? 'Save'
                                      : 'Save (${_selected.length})')
                                : (_selected.isEmpty
                                      ? 'Continue'
                                      : 'Continue (${_selected.length})'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
  }
}
