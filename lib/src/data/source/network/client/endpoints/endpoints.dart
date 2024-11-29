// ignore_for_file: library_private_types_in_public_api

class Endpoints {
  const Endpoints._();

  static const _AuthEndpoints auth = _AuthEndpoints();

  static final List<String> _companyEndpoints = [];

  static bool isCompanyEndpoint(String endpoint) {
    return _companyEndpoints.contains(endpoint);
  }
}

class _AuthEndpoints {
  const _AuthEndpoints();

  String get refreshAccessToken => '';
}
