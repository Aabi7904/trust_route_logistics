import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// Agent Imports
import '../../features/agent/presentation/agent_shell_screen.dart';
import '../../features/agent/presentation/deliveries_screen.dart';
import '../../features/agent/presentation/profile_screen.dart';
import '../../features/agent/presentation/route_screen.dart';
import '../../features/agent/presentation/scan_screen.dart';
import '../../features/agent/presentation/verification/certificate_screen.dart';
import '../../features/agent/presentation/verification/proof_record_screen.dart';
import '../../features/agent/presentation/verification/verification_wizard_screen.dart';

// Enterprise Imports
import '../../features/auth/presentation/login_screen.dart';
import '../../features/enterprise/presentation/enterprise_shell_screen.dart';
import '../../features/enterprise/presentation/dashboard_screen.dart';
import '../../features/enterprise/presentation/new_delivery_screen.dart';
import '../../features/enterprise/presentation/enterprise_history_screen.dart';
import '../../features/enterprise/presentation/enterprise_proofs_screen.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      
      // ==============================
      // ENTERPRISE PORTAL
      // ==============================
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => EnterpriseShellScreen(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(routes: [GoRoute(path: '/dashboard', builder: (context, state) => const DashboardScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/new-delivery', builder: (context, state) => const NewDeliveryScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/enterprise-history', builder: (context, state) => const EnterpriseHistoryScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/enterprise-proofs', builder: (context, state) => const EnterpriseProofsScreen())]),
        ],
      ),

      // ==============================
      // AGENT PORTAL
      // ==============================
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => AgentShellScreen(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/route',
                builder: (context, state) => const RouteScreen(),
                routes: [GoRoute(path: 'delivery/:id', builder: (context, state) => VerificationWizardScreen(deliveryId: state.pathParameters['id'] ?? ''))],
              ),
            ],
          ),
          StatefulShellBranch(routes: [GoRoute(path: '/scan', builder: (context, state) => const ScanScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/deliveries', builder: (context, state) => const DeliveriesScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/profile', builder: (context, state) => const ProfileScreen())]),
        ],
      ),
      
      // SHARED ROUTES
      GoRoute(path: '/proof/:id', builder: (context, state) => ProofRecordScreen(deliveryId: state.pathParameters['id'] ?? '')),
      GoRoute(path: '/certificate/:id', builder: (context, state) => CertificateScreen(deliveryId: state.pathParameters['id'] ?? '')),
    ],
  );
});