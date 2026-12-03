import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/preferences.dart';
import '../../../app/routes.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/auth_repository.dart';
import 'session_provider.dart';

/// Centered auth card with brand mark and language switch (no dashboard login design — built from the system).
class AuthScaffold extends ConsumerWidget {
  const AuthScaffold({super.key, required this.title, required this.child, this.subtitle});
  final String title;
  final String? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.hr;
    final l = context.l10n;
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            PositionedDirectional(
              top: HrSpace.s16,
              end: HrSpace.s16,
              child: TextButton.icon(
                onPressed: () => ref.read(localeProvider.notifier).toggle(),
                icon: const Icon(Icons.translate, size: 18),
                label: Text(l.commonLanguageToggle),
              ),
            ),
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(HrSpace.s24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: HrCard(
                    padding: const EdgeInsets.all(HrSpace.s32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(color: c.primary, borderRadius: BorderRadius.circular(HrRadius.webControl)),
                            child: Icon(Icons.check_circle_outline, color: c.onPrimary),
                          ),
                          const SizedBox(width: HrSpace.s12),
                          Text(l.appName, style: HrType.titleSmall.copyWith(color: c.textPrimary)),
                        ]),
                        const SizedBox(height: HrSpace.s24),
                        Semantics(header: true, child: Text(title, style: HrType.titleMedium.copyWith(color: c.textPrimary))),
                        if (subtitle != null) Text(subtitle!, style: HrType.bodySmall.copyWith(color: c.textSecondary)),
                        const SizedBox(height: HrSpace.s20),
                        child,
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key, this.from, this.superAdmin = false});
  final String? from;
  final bool superAdmin;

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  static const _codeKey = 'last_company_code';
  final _form = GlobalKey<FormState>();
  late final _code = TextEditingController(text: ref.read(sharedPreferencesProvider).getString(_codeKey) ?? '');
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _obscure = true;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _code.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    final l = context.l10n;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final session = await ref.read(authRepositoryProvider).signIn(
            companyCode: widget.superAdmin ? null : _code.text.trim(),
            email: _email.text,
            password: _password.text,
          );
      if (!widget.superAdmin) await ref.read(sharedPreferencesProvider).setString(_codeKey, _code.text.trim().toUpperCase());
      ref.read(sessionProvider.notifier).set(session);
      if (mounted && widget.from != null && widget.from!.startsWith('/')) context.go(widget.from!);
    } on SignInException catch (e) {
      setState(() => _error = switch (e.failure) {
            SignInFailure.companyNotFound => l.authErrorCompanyNotFound,
            SignInFailure.invalidCredentials => l.authErrorInvalidCredentials,
            SignInFailure.wrongCompany || SignInFailure.notDashboardUser => l.authErrorWrongCompany,
            SignInFailure.generic => l.authErrorGeneric,
          });
    } catch (_) {
      setState(() => _error = l.authErrorGeneric);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    String? required(String? v) => (v == null || v.trim().isEmpty) ? l.commonRequired : null;
    return AuthScaffold(
      title: widget.superAdmin ? l.authSuperAdminLink : l.authTitle,
      subtitle: widget.superAdmin ? l.navSaPanel : l.authSubtitle,
      child: Form(
        key: _form,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (!widget.superAdmin) ...[
                TextFormField(
                  controller: _code,
                  textCapitalization: TextCapitalization.characters,
                  textDirection: TextDirection.ltr,
                  decoration: InputDecoration(labelText: l.authCompanyCode, hintText: l.authCompanyCodeHint),
                  validator: required,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: HrSpace.s12),
              ],
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                textDirection: TextDirection.ltr,
                autofillHints: const [AutofillHints.email, AutofillHints.username],
                decoration: InputDecoration(labelText: l.authEmail),
                validator: required,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: HrSpace.s12),
              TextFormField(
                controller: _password,
                obscureText: _obscure,
                textDirection: TextDirection.ltr,
                autofillHints: const [AutofillHints.password],
                decoration: InputDecoration(
                  labelText: l.authPassword,
                  suffixIcon: IconButton(
                    tooltip: _obscure ? l.authShowPassword : l.authHidePassword,
                    icon: Icon(_obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                    onPressed: () => setState(() => _obscure = !_obscure),
                  ),
                ),
                validator: required,
                onFieldSubmitted: (_) => _submit(),
              ),
              if (_error != null) ...[
                const SizedBox(height: HrSpace.s12),
                Container(
                  padding: const EdgeInsets.all(HrSpace.s12),
                  decoration: BoxDecoration(color: c.absentBg, borderRadius: BorderRadius.circular(HrRadius.webControl)),
                  child: Text(_error!, style: HrType.bodySmall.copyWith(color: c.absentText)),
                ),
              ],
              const SizedBox(height: HrSpace.s20),
              FilledButton(
                onPressed: _busy ? null : _submit,
                child: _busy ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) : Text(l.authSignIn),
              ),
              const SizedBox(height: HrSpace.s8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(onPressed: () => context.go(Routes.forgotPassword), child: Text(l.authForgotPassword)),
                  if (!widget.superAdmin)
                    TextButton(onPressed: () => context.go(Routes.saLogin), child: Text(l.authSuperAdminLink, style: HrType.caption))
                  else
                    TextButton(onPressed: () => context.go(Routes.login), child: Text(l.authTitle, style: HrType.caption)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});
  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final _email = TextEditingController();
  bool _sent = false;
  bool _busy = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    return AuthScaffold(
      title: l.authForgotPassword,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_sent)
            Text(l.authResetSent, style: HrType.body.copyWith(color: c.presentText))
          else ...[
            TextField(controller: _email, textDirection: TextDirection.ltr, decoration: InputDecoration(labelText: l.authEmail)),
            const SizedBox(height: HrSpace.s16),
            FilledButton(
              onPressed: _busy
                  ? null
                  : () async {
                      setState(() => _busy = true);
                      try {
                        await ref.read(authRepositoryProvider).sendPasswordReset(_email.text, redirectTo: '${Uri.base.origin}${Routes.setPassword}');
                      } catch (_) {
                        // Same message either way: don't reveal whether the email exists.
                      }
                      if (mounted) setState(() => _sent = true);
                    },
              child: Text(l.commonConfirm),
            ),
          ],
          const SizedBox(height: HrSpace.s8),
          TextButton(onPressed: () => context.go(Routes.login), child: Text(l.commonBack)),
        ],
      ),
    );
  }
}

class SetPasswordPage extends ConsumerStatefulWidget {
  const SetPasswordPage({super.key});
  @override
  ConsumerState<SetPasswordPage> createState() => _SetPasswordPageState();
}

class _SetPasswordPageState extends ConsumerState<SetPasswordPage> {
  final _password = TextEditingController();
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AuthScaffold(
      title: l.authSetPasswordTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _password,
            obscureText: true,
            textDirection: TextDirection.ltr,
            decoration: InputDecoration(labelText: l.authPassword, errorText: _error),
          ),
          const SizedBox(height: HrSpace.s16),
          FilledButton(
            onPressed: _busy
                ? null
                : () async {
                    if (_password.text.length < 8) {
                      setState(() => _error = l.authPasswordTooShort);
                      return;
                    }
                    setState(() => _busy = true);
                    try {
                      await ref.read(authRepositoryProvider).setPassword(_password.text);
                      ref.read(passwordSetupProvider.notifier).set(false);
                      ref.read(sessionProvider.notifier).set(ref.read(authRepositoryProvider).current);
                    } catch (_) {
                      setState(() => _error = l.authErrorGeneric);
                    } finally {
                      if (mounted) setState(() => _busy = false);
                    }
                  },
            child: Text(l.authSetPasswordAction),
          ),
          if (ref.watch(sessionProvider) == null)
            TextButton(onPressed: () => context.go(Routes.login), child: Text(l.commonBack)),
        ],
      ),
    );
  }
}
