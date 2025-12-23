class ApiClient {
  ApiClient._();

  static const String baseUrl = 'https://api.example.com';
  
  static Map<String, String> getHeaders() {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
  }
}

