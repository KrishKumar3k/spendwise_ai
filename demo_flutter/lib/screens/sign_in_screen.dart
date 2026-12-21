// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../app/theme.dart';
import '../client.dart';
import '../widgets/editorial.dart';
import '../widgets/magic_ui.dart';

class SignInScreen extends StatefulWidget {
  final Widget child;
  const SignInScreen({super.key, required this.child});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _isSignedIn = false;
  bool _profileReady = false;
  bool _requiresName = false;
  bool _profileSetupInProgress = false;
  String? _profileSetupError;
  String? _nameError;
  final _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    client.auth.authInfoListenable.addListener(_updateSignedInState);
    _isSignedIn = client.auth.isAuthenticated;
    if (_isSignedIn) {
      _scheduleProfileSetup();
    }
  }

  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_updateSignedInState);
    _nameController.dispose();
    super.dispose();
  }

  void _updateSignedInState() {
    final isSignedIn = client.auth.isAuthenticated;
    setState(() {
      _isSignedIn = isSignedIn;
      if (!isSignedIn) {
        _profileReady = false;
        _requiresName = false;
        _profileSetupError = null;
        _nameError = null;
      }
    });
    if (isSignedIn) _scheduleProfileSetup();
  }

  void _scheduleProfileSetup() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _ensureProfileSetup();
    });
  }

  Future<void> _ensureProfileSetup() async {
    if (!mounted ||
        !client.auth.isAuthenticated ||
        _profileSetupInProgress ||
        _profileReady) {
      return;
    }
    _profileSetupInProgress = true;
    setState(() => _profileSetupError = null);
    var stage = 'Loading your profile';
    try {
      final profile = await client.profile.getOrCreate();
      final currentName = profile.displayName.trim();
      if (currentName.isEmpty || currentName.toLowerCase() == 'student') {
        if (!mounted) return;
        setState(() {
          _requiresName = true;
          _nameError = null;
        });
        return;
      }
      if (mounted) setState(() => _profileReady = true);
    } catch (error, stackTrace) {
      debugPrint('Account setup failed while $stage: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) setState(() => _profileSetupError = '$stage: $error');
    } finally {
      _profileSetupInProgress = false;
      if (mounted) setState(() {});
    }
  }

  Future<void> _saveRequiredName() async {
    if (_profileSetupInProgress) return;
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _nameError = 'Enter your name to continue.');
      return;
    }

    _profileSetupInProgress = true;
    setState(() {
      _nameError = null;
      _profileSetupError = null;
    });
    try {
      await client.profile.update(
        displayName: name,
        onboardingComplete: true,
      );
      if (mounted) {
        setState(() {
          _requiresName = false;
          _profileReady = true;
        });
      }
    } catch (error, stackTrace) {
      debugPrint('Account setup failed while Saving your name: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) {
        setState(() => _profileSetupError = 'Saving your name: $error');
      }
    } finally {
      _profileSetupInProgress = false;
      if (mounted) setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    if (_isSignedIn) {
      if (_profileReady) return widget.child;
      if (_requiresName) {
        return Scaffold(
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: SurfaceCard(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'What should we call you?',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Add your name to finish setting up your account.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: _nameController,
                        autofocus: true,
                        enabled: !_profileSetupInProgress,
                        maxLength: 60,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _saveRequiredName(),
                        decoration: InputDecoration(
                          labelText: 'Your name',
                          errorText: _nameError,
                        ),
                      ),
                      if (_profileSetupError != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          _profileSetupError!,
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(color: colors.error),
                        ),
                      ],
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: _profileSetupInProgress
                            ? null
                            : _saveRequiredName,
                        child: _profileSetupInProgress
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text('Continue'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }
      return Scaffold(
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: SurfaceCard(
                child: _profileSetupError == null
                    ? const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(height: 16),
                          Text('Setting up your account…'),
                        ],
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Could not finish setting up your account.',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(_profileSetupError!),
                          const SizedBox(height: 16),
                          FilledButton(
                            onPressed: _ensureProfileSetup,
                            child: const Text('Try again'),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: MagicDotPattern(
        dotColor: AppColors.line.withValues(alpha: 0.6),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: MagicBlurFade(
                child: SurfaceCard(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AppLogo(),
                      const SizedBox(height: 16),
                      Text(
                        'Know Your Money.\nTrack Your Dues.',
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Sign in with your email to access your personal student ledger, Udhar tracker, and AI coach.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 20),
                      SignInWidget(
                        client: client,
                        onAuthenticated: () {
                          context.showSnackBar(
                            message: 'Welcome back to SpendWise AI.',
                            backgroundColor: colors.primaryContainer,
                            foregroundColor: colors.onPrimaryContainer,
                          );
                          _scheduleProfileSetup();
                        },
                        onError: (error) {
                          context.showSnackBar(
                            message: 'Authentication failed: $error',
                            backgroundColor: colors.errorContainer,
                            foregroundColor: colors.onErrorContainer,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

extension on BuildContext {
  void showSnackBar({
    required String message,
    required Color backgroundColor,
    required Color foregroundColor,
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: foregroundColor)),
        backgroundColor: backgroundColor,
        duration: const Duration(seconds: 5),
      ),
    );
  }
}
