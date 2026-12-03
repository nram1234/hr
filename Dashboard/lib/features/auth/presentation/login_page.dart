import 'package:flutter/material.dart';

/// Placeholder — implemented in D-08.
class LoginPage extends StatelessWidget {
  const LoginPage({super.key, this.from, this.superAdmin = false});
  final String? from;
  final bool superAdmin;
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox());
}

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox());
}

class SetPasswordPage extends StatelessWidget {
  const SetPasswordPage({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox());
}
