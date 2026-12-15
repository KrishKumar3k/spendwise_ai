// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/router.dart';
import 'app/theme.dart';
import 'client.dart';
import 'screens/sign_in_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const ProviderScope(child: SpendWiseApp()));
}

class SpendWiseApp extends StatelessWidget {
  const SpendWiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'SpendWise AI',
      debugShowCheckedModeBanner: false,
      theme: buildSpendWiseTheme(),
      routerConfig: appRouter,
      builder: (context, child) => SignInScreen(
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}
