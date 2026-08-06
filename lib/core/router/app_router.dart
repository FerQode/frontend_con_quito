import 'package:go_router/go_router.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/meter_reading/presentation/screens/meter_reading_screen.dart';
import '../../features/billing/presentation/screens/billing_screen.dart';
import '../../features/rag_assistant/presentation/screens/rag_assistant_screen.dart';
import '../../features/governance/presentation/screens/governance_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'dashboard',
      builder: (context, state) => const DashboardScreen(),
    ),
    GoRoute(
      path: '/meter-reading',
      name: 'meter-reading',
      builder: (context, state) => const MeterReadingScreen(),
    ),
    GoRoute(
      path: '/billing',
      name: 'billing',
      builder: (context, state) => const BillingScreen(),
    ),
    GoRoute(
      path: '/rag-chat',
      name: 'rag-chat',
      builder: (context, state) => const RagAssistantScreen(),
    ),
    GoRoute(
      path: '/governance',
      name: 'governance',
      builder: (context, state) => const GovernanceScreen(),
    ),
  ],
);
