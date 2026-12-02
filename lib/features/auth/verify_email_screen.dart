import 'package:arb_test/features/auth/auth_widgets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VerifyEmailScreen extends ConsumerStatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  ConsumerState<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends ConsumerState<VerifyEmailScreen> {
  @override
  void dispose() {
    super.dispose();
  }

  Widget build(BuildContext context) {
    return const AuthScaffold(
      title: 'Verify that email',
      subtitle: 'then you can finally submit some forms',
      child: Placeholder(),
    );
  }
}
