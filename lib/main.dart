import 'package:arb_test/core/router.dart';
import 'package:arb_test/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(ProviderScope(child: const OfflineFormsApp()));
}

class OfflineFormsApp extends ConsumerWidget {
  const OfflineFormsApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Arb Forms',
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
