import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/providers.dart';
import 'package:podcast_player/app/theme/app_theme.dart';
import 'package:podcast_player/core/errors/app_failure.dart';
import 'package:podcast_player/core/widgets/app_toast.dart';
import 'package:podcast_player/core/widgets/editorial_controls.dart';
import 'package:podcast_player/data/auth/account_service.dart';

enum _AuthMode { login, register, verify, reset, resetConfirm }

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _name = TextEditingController();
  final _code = TextEditingController();
  _AuthMode _mode = _AuthMode.login;
  bool _busy = false;
  String? _pendingEmail;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    _name.dispose();
    _code.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final account = ref.read(accountProvider.notifier);
    setState(() => _busy = true);
    try {
      switch (_mode) {
        case _AuthMode.login:
          await account.login(
            email: _email.text.trim(),
            password: _password.text,
          );
          if (mounted) context.go('/account');
        case _AuthMode.register:
          if (_password.text.length < 8) {
            throw const NetworkFailure(
              'Password must be at least 8 characters.',
            );
          }
          if (_password.text != _confirm.text) {
            throw const NetworkFailure('Passwords do not match.');
          }
          final email = await account.register(
            email: _email.text.trim(),
            password: _password.text,
            displayName: _name.text.trim(),
          );
          _pendingEmail = email;
          setState(() => _mode = _AuthMode.verify);
          if (mounted) {
            AppToast.show(context, 'Check your email for a 6-digit code.');
          }
        case _AuthMode.verify:
          await account.verifyEmail(
            email: _pendingEmail ?? _email.text.trim(),
            code: _code.text.trim(),
          );
          if (mounted) context.go('/account');
        case _AuthMode.reset:
          await account.requestPasswordReset(_email.text.trim());
          _pendingEmail = _email.text.trim();
          if (mounted) {
            AppToast.show(
              context,
              'If an account matches that email, a 6-digit code has been sent.',
            );
            setState(() => _mode = _AuthMode.resetConfirm);
          }
        case _AuthMode.resetConfirm:
          if (_password.text.length < 8) {
            throw const NetworkFailure(
              'New password must be at least 8 characters.',
            );
          }
          if (_password.text != _confirm.text) {
            throw const NetworkFailure('Passwords do not match.');
          }
          await account.verifyPasswordReset(
            email: _pendingEmail ?? _email.text.trim(),
            code: _code.text.trim(),
            newPassword: _password.text,
          );
          _password.clear();
          _confirm.clear();
          _code.clear();
          if (mounted) {
            AppToast.show(context, 'Password updated. You can now sign in.');
            setState(() => _mode = _AuthMode.login);
          }
      }
    } on VerificationRequiredFailure catch (e) {
      _pendingEmail = e.email;
      setState(() => _mode = _AuthMode.verify);
      if (mounted) AppToast.show(context, e.message, isError: true);
    } on AppFailure catch (e) {
      if (mounted) {
        AppToast.show(context, e.message, isError: true);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _resend() async {
    final email = _pendingEmail ?? _email.text.trim();
    setState(() => _busy = true);
    try {
      await ref.read(accountProvider.notifier).resendVerification(email);
      if (mounted) {
        AppToast.show(context, 'A new 6-digit confirmation code has been sent.');
      }
    } on AppFailure catch (e) {
      if (mounted) AppToast.show(context, e.message, isError: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final title = switch (_mode) {
      _AuthMode.login => 'Sign in',
      _AuthMode.register => 'Create account',
      _AuthMode.verify => 'Confirm email',
      _AuthMode.reset => 'Reset password',
      _AuthMode.resetConfirm => 'New password',
    };
    final action = switch (_mode) {
      _AuthMode.login => 'Sign in',
      _AuthMode.register => 'Create account',
      _AuthMode.verify => 'Verify & sign in',
      _AuthMode.reset => 'Send reset code',
      _AuthMode.resetConfirm => 'Update password',
    };
    final subtitle = switch (_mode) {
      _AuthMode.login =>
        'Sign in to keep shows, history, and bookmarks across devices. Listening still works without an account.',
      _AuthMode.register =>
        'Create an optional account to sync this library. You can keep listening without one.',
      _AuthMode.verify =>
        'Enter the 6-digit code sent to ${_pendingEmail ?? _email.text.trim()}.',
      _AuthMode.reset =>
        "Enter your account email and we'll send a 6-digit verification code.",
      _AuthMode.resetConfirm =>
        'Enter the 6-digit code from your inbox and choose a new password.',
    };

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            children: [
              Text(
                'Optional sync',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 2),
              Text(title, style: theme.textTheme.headlineLarge),
              const SizedBox(height: 8),
              Text(
                subtitle,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 22),
              if (_mode == _AuthMode.register) ...[
                _AuthField(
                  controller: _name,
                  hintText: 'Display name',
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 12),
              ],
              if (_mode != _AuthMode.verify && _mode != _AuthMode.resetConfirm)
                _AuthField(
                  controller: _email,
                  hintText: 'Email',
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                ),
              if (_mode == _AuthMode.verify ||
                  _mode == _AuthMode.resetConfirm) ...[
                _AuthField(
                  controller: _code,
                  hintText: '6-digit code',
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 12),
              ],
              if (_mode == _AuthMode.login ||
                  _mode == _AuthMode.register ||
                  _mode == _AuthMode.resetConfirm) ...[
                const SizedBox(height: 12),
                _AuthField(
                  controller: _password,
                  hintText: _mode == _AuthMode.resetConfirm
                      ? 'New password (8+ characters)'
                      : _mode == _AuthMode.register
                      ? 'Password (8+ characters)'
                      : 'Password',
                  obscureText: true,
                  textInputAction:
                      _mode == _AuthMode.login
                      ? TextInputAction.done
                      : TextInputAction.next,
                  onSubmitted: _mode == _AuthMode.login ? (_) => _submit() : null,
                ),
              ],
              if (_mode == _AuthMode.register ||
                  _mode == _AuthMode.resetConfirm) ...[
                const SizedBox(height: 12),
                _AuthField(
                  controller: _confirm,
                  hintText: _mode == _AuthMode.resetConfirm
                      ? 'Confirm new password'
                      : 'Confirm password',
                  obscureText: true,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submit(),
                ),
              ],
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _busy ? null : _submit,
                child: Text(_busy ? 'Please wait…' : action),
              ),
              const SizedBox(height: 8),
              if (_mode == _AuthMode.login) ...[
                TextButton(
                  onPressed: () => setState(() => _mode = _AuthMode.register),
                  child: const Text('Create an account'),
                ),
                TextButton(
                  onPressed: () => setState(() => _mode = _AuthMode.reset),
                  child: const Text('Forgot password'),
                ),
              ] else ...[
                if (_mode == _AuthMode.verify)
                  TextButton(
                    onPressed: _busy ? null : _resend,
                    child: const Text('Resend code'),
                  ),
                TextButton(
                  onPressed: () => setState(() {
                    _mode = _AuthMode.login;
                    _confirm.clear();
                    _code.clear();
                  }),
                  child: const Text('Back to sign in'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _AuthField extends StatelessWidget {
  const _AuthField({
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppTokens.inputRadius),
      ),
      alignment: Alignment.center,
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        onSubmitted: onSubmitted,
        style: theme.textTheme.bodyMedium,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          border: InputBorder.none,
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 12,
          ),
        ),
      ),
    );
  }
}

class AccountScreen extends ConsumerStatefulWidget {
  const AccountScreen({super.key});

  @override
  ConsumerState<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends ConsumerState<AccountScreen> {
  late final TextEditingController _name;
  bool _savingName = false;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(
      text: ref.read(accountProvider).session?.displayName ?? '',
    );
    _name.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _saveName() async {
    final next = _name.text.trim();
    if (next.isEmpty) return;
    setState(() => _savingName = true);
    try {
      await ref.read(accountProvider.notifier).updateDisplayName(next);
      if (mounted) AppToast.show(context, 'Display name updated');
    } on AppFailure catch (e) {
      if (mounted) AppToast.show(context, e.message, isError: true);
    } finally {
      if (mounted) setState(() => _savingName = false);
    }
  }

  Future<void> _sync() {
    return ref
        .read(accountProvider.notifier)
        .syncLibrary(
          podcasts: ref.read(podcastRepositoryProvider),
          episodes: ref.read(episodeRepositoryProvider),
          progress: ref.read(progressRepositoryProvider),
          queue: ref.read(queueRepositoryProvider),
          feeds: ref.read(feedSyncServiceProvider),
        );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final account = ref.watch(accountProvider);
    final session = account.session;
    if (session == null) {
      return const AuthScreen();
    }
    if (_name.text.isEmpty) {
      _name.text = session.displayName;
    }
    final initials = session.displayName
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .take(2)
        .map((w) => w[0].toUpperCase())
        .join();
    final lastSync = session.lastSyncMillis > 0
        ? DateTime.fromMillisecondsSinceEpoch(
            session.lastSyncMillis,
            isUtc: true,
          ).toLocal()
        : null;
    final syncLabel = switch (account.syncStatus) {
      AccountSyncStatus.syncing => 'Syncing…',
      AccountSyncStatus.error => account.message ?? 'Sync paused',
      AccountSyncStatus.synced =>
        lastSync == null
            ? 'Library is up to date'
            : 'Last synced ${lastSync.hour.toString().padLeft(2, '0')}:${lastSync.minute.toString().padLeft(2, '0')}',
      AccountSyncStatus.idle => 'Shows, history, and bookmarks',
    };
    final canSaveName =
        !_savingName &&
        _name.text.trim().isNotEmpty &&
        _name.text.trim() != session.displayName;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            children: [
              Text('Account', style: theme.textTheme.headlineLarge),
              const SizedBox(height: 18),
              EditorialHairlineCard(
                borderRadius: 16,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundColor: theme.colorScheme.primaryContainer,
                            foregroundColor: theme.colorScheme.primary,
                            child: Text(
                              initials.isEmpty ? '?' : initials,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  session.displayName,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  session.email,
                                  style: theme.textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _AuthField(
                            controller: _name,
                            hintText: 'Display name',
                            onSubmitted: (_) {
                              if (canSaveName) _saveName();
                            },
                          ),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.centerRight,
                            child: FilledButton(
                              onPressed: canSaveName ? _saveName : null,
                              child: Text(
                                _savingName ? 'Saving…' : 'Save name',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      title: const Text('Sync now'),
                      subtitle: Text(syncLabel),
                      trailing: account.syncStatus == AccountSyncStatus.syncing
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.sync_rounded),
                      onTap: account.syncStatus == AccountSyncStatus.syncing
                          ? null
                          : _sync,
                    ),
                    const Divider(height: 1),
                    ListTile(
                      title: const Text('Sign out'),
                      subtitle: const Text(
                        'This device keeps its local library',
                      ),
                      onTap: () async {
                        await ref.read(accountProvider.notifier).logout();
                        if (context.mounted) context.pop();
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
