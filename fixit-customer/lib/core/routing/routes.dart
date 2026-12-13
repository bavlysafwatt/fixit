abstract final class Routes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String addresses = '/addresses';
  static const String addressForm = '/addresses/form';
  static const String createJob = '/jobs/create';
  static const String editJob = '/jobs/:id/edit';
  static const String chat = '/jobs/:id/chat';
  static const String jobDetail = '/jobs/:id';

  static String jobDetailPath(String jobId) => '/jobs/$jobId';

  static String editJobPath(String jobId) => '/jobs/$jobId/edit';

  static String chatPath(String jobId) => '/jobs/$jobId/chat';
}
