// services/space_api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class SpaceApiService {
  static const String nasaApiKey = 'RM9ZZMLyCTd9O5bZTeUoIBSAImRfLheeDtrSXmwn'; // Get from https://api.nasa.gov/
  static const String nasaBaseUrl = 'https://api.nasa.gov/planetary';

  // Get Astronomy Picture of the Day
  static Future<Map<String, dynamic>> getAstronomyPictureOfTheDay() async {
    try {
      final response = await http.get(
          Uri.parse('$nasaBaseUrl/apod?api_key=$nasaApiKey')
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load APOD');
      }
    } catch (e) {
      throw Exception('Failed to fetch data: $e');
    }
  }

  // Get ISS current location
  static Future<Map<String, dynamic>> getISSLocation() async {
    try {
      final response = await http.get(
          Uri.parse('http://api.open-notify.org/iss-now.json')
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load ISS location');
      }
    } catch (e) {
      throw Exception('Failed to fetch ISS data: $e');
    }
  }

  // Get people currently in space
  static Future<Map<String, dynamic>> getAstronautsInSpace() async {
    try {
      final response = await http.get(
          Uri.parse('http://api.open-notify.org/astros.json')
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load astronaut data');
      }
    } catch (e) {
      throw Exception('Failed to fetch astronaut data: $e');
    }
  }

  // Get upcoming SpaceX launches
  static Future<List<dynamic>> getUpcomingLaunches() async {
    try {
      final response = await http.get(
          Uri.parse('https://api.spacexdata.com/v4/launches/upcoming')
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load launch data');
      }
    } catch (e) {
      throw Exception('Failed to fetch launch data: $e');
    }
  }
}