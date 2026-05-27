import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/router/app_router.dart';

void main() {
  // Wrapping the app in ProviderScope initializes Riverpod
  runApp(const ProviderScope(child: TrustRouteApp()));
}

class TrustRouteApp extends ConsumerWidget {
  const TrustRouteApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the router provider we set up in Step 2
    final goRouter = ref.watch(goRouterProvider);

    return MaterialApp.router(
      title: 'TrustRoute',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        // Apply Inter font globally
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
        // Make the default scaffold transparent so our gradient shows through
        scaffoldBackgroundColor: Colors.transparent, 
      ),
      // Hand over routing duties to go_router
      routerConfig: goRouter,
    );
  }
}