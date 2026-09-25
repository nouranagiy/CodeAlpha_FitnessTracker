import 'package:flutter/material.dart';
import '../../../generated/l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/router/app_router.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_text_field.dart';
import '../../profile/data/profile_provider.dart';
import '../data/auth_service.dart';
import 'widgets/auth_screen_scaffold.dart';
import 'widgets/password_visibility_toggle.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _authService = AuthService();
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String _getErrorMessage(AppLocalizations l10n, dynamic error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'email-already-in-use':
          return l10n.errorEmailInUse;
        case 'invalid-email':
          return l10n.errorInvalidEmail;
        case 'weak-password':
          return l10n.errorWeakPassword;
        case 'network-request-failed':
          return l10n.errorNetwork;
        default:
          return l10n.errorGeneric;
      }
    }
    return l10n.errorGeneric;
  }

  Future<void> _signUp() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      await _authService.signUp(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
      // Reload the freshly-created Firestore profile so the Welcome
      // Header shows the account name without a race with auth state change.
      if (!mounted) return;
      await context.read<ProfileProvider>().refreshProfile();
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(AppRouter.home);
    } catch (e) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_getErrorMessage(l10n, e)),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return AuthScreenScaffold(
      icon: Icons.person_add_rounded,
      title: l10n.signUp,
      subtitle: l10n.signUpSubtitle,
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTextField(
              controller: _nameController,
              labelText: l10n.fullName,
              hintText: l10n.nameHint,
              prefixIcon: Icons.person_outline,
              keyboardType: TextInputType.name,
              validator: _validateName,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppTextField(
              controller: _emailController,
              labelText: l10n.email,
              hintText: l10n.emailHint,
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              validator: _validateEmail,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppTextField(
              controller: _passwordController,
              labelText: l10n.password,
              hintText: l10n.passwordHint,
              prefixIcon: Icons.lock_outline,
              obscureText: _obscurePassword,
              suffixIcon: PasswordVisibilityToggle(
                obscured: _obscurePassword,
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
              ),
              validator: _validatePassword,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppTextField(
              controller: _confirmPasswordController,
              labelText: l10n.confirmPassword,
              hintText: l10n.confirmPasswordHint,
              prefixIcon: Icons.lock_outline,
              obscureText: _obscureConfirmPassword,
              suffixIcon: PasswordVisibilityToggle(
                obscured: _obscureConfirmPassword,
                onPressed: () => setState(
                  () => _obscureConfirmPassword = !_obscureConfirmPassword,
                ),
              ),
              validator: _validateConfirmation,
            ),
            const SizedBox(height: AppSpacing.xxl),
            AppButton(
              label: l10n.createAccount,
              onPressed: _isLoading ? null : _signUp,
              isLoading: _isLoading,
              icon: Icons.person_add_rounded,
            ),
            const SizedBox(height: AppSpacing.xxl),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(l10n.hasAccount, style: theme.textTheme.bodyMedium),
                TextButton(
                  onPressed: () => Navigator.of(
                    context,
                  ).pushReplacementNamed(AppRouter.login),
                  child: Text(l10n.login),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String? _validateName(String? value) {
    final l10n = AppLocalizations.of(context)!;
    if (value == null || value.trim().isEmpty) return l10n.errorNameRequired;
    return null;
  }

  String? _validateEmail(String? value) {
    final l10n = AppLocalizations.of(context)!;
    if (value == null || value.trim().isEmpty) return l10n.errorEmailRequired;
    if (!value.contains('@') || !value.contains('.')) {
      return l10n.errorInvalidEmail;
    }
    return null;
  }

  String? _validatePassword(String? value) {
    final l10n = AppLocalizations.of(context)!;
    if (value == null || value.isEmpty) return l10n.errorPasswordRequired;
    if (value.length < 6) return l10n.errorWeakPassword;
    return null;
  }

  String? _validateConfirmation(String? value) {
    final l10n = AppLocalizations.of(context)!;
    if (value == null || value.isEmpty) return l10n.errorPasswordRequired;
    if (value != _passwordController.text) return l10n.errorPasswordMismatch;
    return null;
  }
}
