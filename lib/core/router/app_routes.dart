/// Named routes and path builders for the application.
abstract final class AppRoutes {
  static const String home = '/';
  static const String experience = '/experience';
  static const String projects = '/projects';
  static const String projectDetail = '/projects/:id';
  static const String skills = '/skills';
  static const String contact = '/contact';

  static String projectDetailPath(String id) => '/projects/$id';
  static String homeWithSection(String sectionId) => '/?section=$sectionId';
}
