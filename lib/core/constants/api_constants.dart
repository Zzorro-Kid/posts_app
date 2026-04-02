class ApiConstants {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String postsEndpoint = '/posts';
  static const Duration connectivityCheckTimeout = Duration(seconds: 10);
  static const Map<String, String> defaultHeaders = {
    'Accept': 'application/json',
  };
}
