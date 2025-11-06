import 'dart:convert';
import 'package:http/http.dart' as http;

Future<String> getLocationFromIP() async {
  try {
    final response = await http.get(Uri.parse('https://ipinfo.io/json'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      String city = data['city'] ?? 'Unknown';
      String region = data['region'] ?? '';
      String country = data['country'] ?? '';
      return '$city, $region, $country';
    } else {
      return 'Unable to fetch location';
    }
  } catch (e) {
    return 'Error: $e';
  }
}
