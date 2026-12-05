import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/preferences.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/auth_api.dart';
import '../domain/login.dart';
import 'device_approval.dart';

/// Login (`Login.dc.html`): company code + email/phone + password, language switch,
/// show/hide password, forgot password, device-binding note.
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _form = GlobalKey<FormState>();
  late final _code = TextEditingController(text: ref.read(lastCompanyCodeProvider) ?? '');
  final _id = TextEditingController();
  final _password = TextEditingController();
  bool _showPassword = false;
  bool _busy = false;
  String? _error;
  bool _codeError = false;

  @override
  void dispose() {
    _code.dispose();
    _id.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _error = null;
      _codeError = false;
    });
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    final l = context.l10n;
    final outcome = await ref
        .read(loginServiceProvider)
        .login(companyCode: _code.text, identifier: _id.text, password: _password.text);
    if (!mounted) return;
    setState(() {
      _busy = false;
      switch (outcome) {
        case LoginSuccess():
          break;
        case LoginDeviceNeedsApproval():
          ref.read(deviceApprovalPendingProvider.notifier).set(true);
        case LoginUnknownCompany():
          _codeError = true;
          _error = l.loginErrUnknownCompany;
        case LoginInvalidCredentials():
          _error = l.loginErrInvalid;
        case LoginWrongCompany():
          _codeError = true;
          _error = l.loginErrWrongCompany;
        case LoginNoAccess():
          _error = l.noAccessBody;
        case LoginFailed(:final failure):
          _error = switch (failure.code) {
            'network' => l.loginErrNetwork,
            'over_request_rate_limit' || 'over_email_send_rate_limit' || 'too_many_attempts' => l.loginErrTooMany,
            _ => l.commonErrorBody,
          };
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final l = context.l10n;
    String? required(String? v) => (v == null || v.trim().isEmpty) ? l.commonRequired : null;
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _form,
          child: AutofillGroup(
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsetsDirectional.fromSTEB(24, 24, 24, 24),
                  sliver: SliverFillRemaining(
                    hasScrollBody: false,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _Header(onSwitchLanguage: () => ref.read(localeProvider.notifier).toggle()),
                        const SizedBox(height: 44),
                        Semantics(header: true, child: Text(l.loginWelcome, style: HrType.titleLarge)),
                        const SizedBox(height: HrSpace.s8),
                        Text(l.loginSubtitle, style: HrType.body.copyWith(color: c.textSecondary, height: 1.7)),
                        const SizedBox(height: 28),
                        HrField(
                          label: l.loginCompanyCode,
                          controller: _code,
                          icon: Icons.apartment_outlined,
                          ltr: true,
                          textCapitalization: TextCapitalization.characters,
                          textInputAction: TextInputAction.next,
                          validator: (v) => required(v) ?? (_codeError ? '' : null),
                        ),
                        const SizedBox(height: HrSpace.s16),
                        HrField(
                          label: l.loginIdentifier,
                          controller: _id,
                          icon: Icons.person_outline,
                          ltr: true,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.username, AutofillHints.email],
                          validator: required,
                        ),
                        const SizedBox(height: HrSpace.s16),
                        HrField(
                          label: l.loginPassword,
                          controller: _password,
                          icon: Icons.lock_outline,
                          obscure: !_showPassword,
                          ltr: true,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [AutofillHints.password],
                          validator: required,
                          onSubmitted: (_) => _submit(),
                          trailing: IconButton(
                            tooltip: _showPassword ? l.loginHidePassword : l.loginShowPassword,
                            icon: Icon(
                              _showPassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                              size: 20,
                              color: c.textSecondary,
                            ),
                            onPressed: () => setState(() => _showPassword = !_showPassword),
                          ),
                        ),
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: TextButton(
                            style: TextButton.styleFrom(
                              foregroundColor: c.primary,
                              padding: EdgeInsets.zero,
                              minimumSize: const Size(0, HrSize.touchTargetMin),
                              textStyle: HrType.label,
                            ),
                            onPressed: () => _forgot(context),
                            child: Text(l.loginForgot),
                          ),
                        ),
                        const Spacer(),
                        const SizedBox(height: HrSpace.s16),
                        if (_error != null) ...[_ErrorBox(message: _error!), const SizedBox(height: HrSpace.s12)],
                        HrButton(label: l.loginSubmit, loading: _busy, onPressed: _submit),
                        const SizedBox(height: 18),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.info_outline, size: 18, color: c.textSecondary),
                            const SizedBox(width: HrSpace.s8),
                            Expanded(
                              child: Text(
                                l.loginDeviceNote,
                                style: HrType.caption.copyWith(color: c.textSecondary, height: 1.6),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _forgot(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _ForgotSheet(initial: _id.text.contains('@') ? _id.text.trim() : ''),
  );
}

class _Header extends StatelessWidget {
  const _Header({required this.onSwitchLanguage});

  final VoidCallback onSwitchLanguage;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final l = context.l10n;
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(color: c.primary, borderRadius: BorderRadius.circular(HrRadius.webControl)),
          child: Icon(Icons.badge_outlined, size: 22, color: c.onPrimary),
        ),
        const SizedBox(width: 10),
        Text(l.appName, style: HrType.titleSmall.copyWith(fontWeight: FontWeight.w600)),
        const Spacer(),
        Semantics(
          button: true,
          label: l.loginSwitchLanguageLabel,
          onTap: onSwitchLanguage,
          excludeSemantics: true,
          child: OutlinedButton(
            onPressed: onSwitchLanguage,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(0, 36),
              tapTargetSize: MaterialTapTargetSize.padded,
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 14),
              shape: const StadiumBorder(),
              side: BorderSide(color: c.border),
              backgroundColor: c.bgSurface,
              foregroundColor: c.textPrimary,
              textStyle: HrType.label,
            ),
            child: Text(l.loginSwitchLanguage),
          ),
        ),
      ],
    );
  }
}

class _ErrorBox extends StatelessWidget {
  const _ErrorBox({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 14, vertical: HrSpace.s12),
        decoration: BoxDecoration(color: c.absentBg, borderRadius: BorderRadius.circular(HrRadius.webControl)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.error_outline, size: 20, color: c.absentText),
            const SizedBox(width: 10),
            Expanded(
              child: Text(message, style: HrType.bodySmall.copyWith(color: c.absentText)),
            ),
          ],
        ),
      ),
    );
  }
}

class _ForgotSheet extends ConsumerStatefulWidget {
  const _ForgotSheet({required this.initial});

  final String initial;

  @override
  ConsumerState<_ForgotSheet> createState() => _ForgotSheetState();
}

class _ForgotSheetState extends ConsumerState<_ForgotSheet> {
  late final _email = TextEditingController(text: widget.initial);
  final _form = GlobalKey<FormState>();
  bool _busy = false;
  bool _sent = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    final api = ref.read(authApiProvider);
    try {
      await api.resetPassword(_email.text.trim().toLowerCase());
    } on Exception {
      // Same message either way — never reveal whether an email is registered.
    }
    if (mounted) {
      setState(() {
        _busy = false;
        _sent = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final l = context.l10n;
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(24, 0, 24, 24 + MediaQuery.viewInsetsOf(context).bottom),
      child: Form(
        key: _form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.loginForgotTitle, style: HrType.titleMedium),
            const SizedBox(height: HrSpace.s8),
            Text(
              _sent ? l.loginForgotSent : l.loginForgotBody,
              style: HrType.body.copyWith(color: c.textSecondary, height: 1.7),
            ),
            if (!_sent) ...[
              const SizedBox(height: HrSpace.s16),
              HrField(
                label: l.loginForgotEmail,
                controller: _email,
                icon: Icons.mail_outline,
                ltr: true,
                keyboardType: TextInputType.emailAddress,
                validator: (v) => RegExp(r'^\S+@\S+\.\S+$').hasMatch(v?.trim() ?? '') ? null : l.commonInvalidEmail,
              ),
              const SizedBox(height: HrSpace.s20),
              HrButton(label: l.loginForgotSend, loading: _busy, onPressed: _send),
            ] else ...[
              const SizedBox(height: HrSpace.s20),
              HrButton(label: l.commonClose, kind: HrButtonKind.secondary, onPressed: () => Navigator.pop(context)),
            ],
          ],
        ),
      ),
    );
  }
}
