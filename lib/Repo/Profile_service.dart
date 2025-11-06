import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';

import '../constant/ConstantUrl.dart';

class ProfileService {


  Future<Map<String, dynamic>> getProfile() async {
    try {
      var box = Hive.box('authBox');
      final token = box.get('token');

      if (token == null) {
        return {"success": false, "message": "No token found"};
      }

      final response = await http.get(
        Uri.parse(ConstantUrl().profile),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print(response.request!.url);
      print(response.statusCode);
      print(response.request!.headers);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {"success": true, "data": data};
      } else {
        return {
          "success": false,
          "message": "Failed to fetch profile (Status: ${response.statusCode})"
        };
      }
    } catch (e) {
      return {"success": false, "message": e.toString()};
    }
  }


  /// ✅ Update Profile (PUT)
  Future<Map<String, dynamic>> updateProfile({
    required String name,
    required String contact,
    required String address,
    String? imageData,
    String? imageContentType,
  })
  async {
    try {
      var box = Hive.box('authBox');
      final token = box.get('token');

      if (token == null) {
        return {"success": false, "message": "No token found"};
      }

      final body = {
        "name": name,
        "contact": contact,
        "address": address,
        if (imageData != null) "imageData": imageData,
        if (imageContentType != null) "imageContentType": imageContentType,
      };

      final response = await http.put(
        Uri.parse(ConstantUrl().profile),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {"success": true, "data": data};
      } else {
        return {
          "success": false,
          "message":
          "Failed to update profile (Status: ${response.statusCode})"
        };
      }
    } catch (e) {
      return {"success": false, "message": e.toString()};
    }
  }
}

