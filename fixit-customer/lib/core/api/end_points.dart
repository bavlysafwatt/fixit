abstract final class EndPoints {
  // Auth
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String refresh = '/auth/refresh';
  static const String logout = '/auth/logout';
  static const String fcmToken = '/auth/fcm-token';

  // Profile
  static const String me = '/me';
  static const String addresses = '/me/addresses';
  static const String technicianMe = '/technicians/me';
  static const String technicianAvailability = '/technicians/me/availability';

  // Catalog
  static const String cities = '/cities';
  static const String categories = '/categories';

  static String districts(String cityId) => '/cities/$cityId/districts';

  // Jobs
  static const String jobs = '/jobs';
  static const String jobsMine = '/jobs/mine';
  static const String jobsAvailable = '/jobs/available';

  static String job(String jobId) => '/jobs/$jobId';
  static String jobCancel(String jobId) => '/jobs/$jobId/cancel';
  static String jobAccept(String jobId) => '/jobs/$jobId/accept';
  static String jobStatus(String jobId) => '/jobs/$jobId/status';
  static String jobPhotos(String jobId) => '/jobs/$jobId/photos';
  static String jobPhoto(String jobId, String photoId) => '/jobs/$jobId/photos/$photoId';
  static String jobReview(String jobId) => '/jobs/$jobId/review';

  // Chat
  static String jobMessages(String jobId) => '/jobs/$jobId/messages';
}
