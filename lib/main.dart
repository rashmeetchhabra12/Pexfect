import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  // Ensure binding initialization
  WidgetsFlutterBinding.ensureInitialized();
  
  // TODO: Initialize Clerk Auth here if key is available
  // await Clerk.initialize(publishableKey: '...');
  
  runApp(const ProviderScope(child: PinterestCloneApp()));
}

class PinterestCloneApp extends ConsumerWidget {
  const PinterestCloneApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Pinterest Clone',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
