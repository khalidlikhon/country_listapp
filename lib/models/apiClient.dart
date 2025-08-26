import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/country_dataModel.dart';
import 'dart:developer' as dev;

class apiClient {
  static const String _baseUrl = 'https://countrylist.teamrabbil.com/api';
  static const String _countryListEndpoint = '/country-list';

  // Get all countries
  Future<List<Country>> getCountryList() async {
    try {
      final response = await http
          .get(
        Uri.parse('$_baseUrl$_countryListEndpoint'),
        headers: {'Content-Type': 'application/json'},
      )
          .timeout(const Duration(seconds: 20)); // Increased timeout

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body);
        return jsonData.map((json) => Country.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load countries: HTTP ${response.statusCode}');
      }
    } catch (e) {
      if (e is http.ClientException) {
        throw Exception('Network error: Unable to connect to the server');
      } else if (e is FormatException) {
        throw Exception('Invalid response format from server');
      }
      throw Exception('Failed to load countries: $e');
    }
  }

  // Search countries by name
  Future<List<Country>> getSearchCountry(String query) async {
    if (query.isEmpty) return [];

    try {
      final response = await http
          .get(
        Uri.parse('$_baseUrl/country-search?name=$query'),
        headers: {'Content-Type': 'application/json'},
      )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body);
        return jsonData.map((json) => Country.fromJson(json)).toList();
      } else {
        throw Exception('Failed to search countries: HTTP ${response.statusCode}');
      }
    } catch (e) {
      if (e is http.ClientException) {
        throw Exception('Network error: Unable to connect to the server');
      } else if (e is FormatException) {
        throw Exception('Invalid response format from server');
      }
      throw Exception('Failed to search countries: $e');
    }
  }
}