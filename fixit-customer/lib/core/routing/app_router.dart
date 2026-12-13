import 'package:go_router/go_router.dart';

import '../../features/addresses/domain/entities/address.dart';
import '../../features/addresses/presentation/screens/address_form_screen.dart';
import '../../features/addresses/presentation/screens/addresses_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/chat/presentation/screens/chat_screen.dart';
import '../../features/jobs/domain/entities/job.dart';
import '../../features/jobs/presentation/screens/create_job_screen.dart';
import '../../features/jobs/presentation/screens/edit_job_screen.dart';
import '../../features/jobs/presentation/screens/home_screen.dart';
import '../../features/jobs/presentation/screens/job_detail_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/splash/presentation/pages/splash_screen.dart';
import 'routes.dart';

class AppRouter {
  late final GoRouter router = GoRouter(
    initialLocation: Routes.splash,
    routes: [
      GoRoute(
        path: Routes.splash,
        builder: (_, _) => const SplashScreen(),
      ),
      GoRoute(
        path: Routes.login,
        builder: (_, _) => const LoginScreen(),
      ),
      GoRoute(
        path: Routes.register,
        builder: (_, _) => const RegisterScreen(),
      ),
      GoRoute(
        path: Routes.home,
        builder: (_, _) => const HomeScreen(),
      ),
      GoRoute(
        path: Routes.profile,
        builder: (_, _) => const ProfileScreen(),
      ),
      GoRoute(
        path: Routes.addresses,
        builder: (_, _) => const AddressesScreen(),
        routes: [
          GoRoute(
            path: 'form',
            builder: (_, state) => AddressFormScreen(address: state.extra as Address?),
          ),
        ],
      ),
      GoRoute(
        path: Routes.createJob,
        builder: (_, _) => const CreateJobScreen(),
      ),
      GoRoute(
        path: Routes.editJob,
        builder: (_, state) => EditJobScreen(job: state.extra as Job),
      ),
      GoRoute(
        path: Routes.chat,
        builder: (_, state) => ChatScreen(job: state.extra as Job),
      ),
      GoRoute(
        path: Routes.jobDetail,
        builder: (_, state) => JobDetailScreen(jobId: state.pathParameters['id']!),
      ),
    ],
  );
}
