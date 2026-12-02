import 'package:arb_test/core/theme.dart';
import 'package:arb_test/forms/validators.dart';
import 'package:flutter/material.dart';

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
  });
  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Insets.xl),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(title, style: context.text.headlineMedium),
                  const SizedBox(height: Insets.xs),
                  Text(
                    subtitle,
                    style: context.text.bodyLarge?.copyWith(
                      color: c.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: Insets.xl),
                  child,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class EmailField extends StatelessWidget {
  const EmailField({
    super.key,
    required this.controller,
    this.label = 'Email',
    this.validator,
    this.autofill = true,
  });
  final TextEditingController controller;
  final String label;
  final FormFieldValidator<String>? validator;
  final bool autofill;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: controller,
    keyboardType: TextInputType.emailAddress,
    autocorrect: false,
    autovalidateMode: AutovalidateMode.onUnfocus,
    autofillHints: autofill ? const [AutofillHints.email] : null,
    textInputAction: TextInputAction.next,
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: const Icon(Icons.email_outlined),
    ),
    validator: (v) =>
        Validators.required(v, const {}) ??
        Validators.email(v, const {}) ??
        validator?.call(v),
  );
}

class PasswordField extends StatefulWidget {
  const PasswordField({
    super.key,
    required this.controller,
    this.label = 'Password',
    this.autofillHint,
    this.validator,
    this.onSubmitted,
  });
  final TextEditingController controller;
  final String label;
  final String? autofillHint;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onSubmitted;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: widget.controller,
    obscureText: _obscure,
    autovalidateMode: AutovalidateMode.onUnfocus,
    autofillHints: widget.autofillHint == null ? null : [widget.autofillHint!],
    onFieldSubmitted: widget.onSubmitted,
    decoration: InputDecoration(
      labelText: widget.label,
      prefixIcon: const Icon(Icons.lock_outline),
      suffixIcon: IconButton(
        icon: Icon(
          _obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
        ),
        onPressed: () => setState(() => _obscure = !_obscure),
      ),
    ),
    validator:
        widget.validator ??
        (v) => (v == null || v.isEmpty) ? 'Enter your password' : null,
  );
}
