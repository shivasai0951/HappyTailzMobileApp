import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import '../constant/ConstantUrl.dart';
import 'package:happy_tailz/models/hospital_model.dart';
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as p;

import '../models/plan_Model.dart';


class PlanService {


  Future<List<plan_model>> get() async {
    final response = await http.get(Uri.parse(ConstantUrl().adminPlan), headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Hive.box('authBox').get('token')}",
    });

    print(response.request!.url);
    print(response.body);
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map<plan_model>((json) => plan_model.fromJson(json)).toList();
    } else {
      throw Exception("Failed to fetch hospitals");
    }
  }


  Future<bool> deletePlans(String id) async {
    final response = await http.delete(
      Uri.parse("${ConstantUrl().adminPlan}/$id"),
      headers: {"Content-Type": "application/json", "Authorization": "Bearer ${Hive.box('authBox').get('token')}",},
    );

    print(response.body);
    print(response.request!.url);
    print(response.statusCode);
    if (response.statusCode == 200) {
      return true;
    } else {
      throw Exception("Failed to delete plan");
    }
  }


  Future<bool> addPlan({
    required String name,
    required String durationDays,
    required String price,
    required String oldPrice,
    required String discount,
    required String description,
    required bool active,
  }) async {
    try {
      final token = Hive.box('authBox').get('token');

      final body = {
        "name": name,
        "durationDays": durationDays,
        "price": price,
        "oldPrice": oldPrice,
        "discount": discount,
        "description": description,
        "active": active,
      };

      final response = await http.post(
        Uri.parse(ConstantUrl().adminPlan),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(body),
      );

      print("➡️ URL: ${response.request!.url}");
      print("➡️ Status: ${response.statusCode}");
      print("➡️ Body Sent: $body");
      print("➡️ Response Body: ${response.body}");

      if (response.statusCode == 201 || response.statusCode == 200) {
        return true;
      }
      throw Exception("Failed to add plan → ${response.statusCode}");
    } catch (e) {
      throw Exception("Add Plan Error → $e");
    }
  }

  Future<bool> updatePlan({
    required String id,
    required String name,
    required String durationDays,
    required String price,
    required String oldPrice,
    required String discount,
    required String description,
    required bool active,
  }) async {
    try {
      final token = Hive.box('authBox').get('token');

      final body = {
        "name": name,
        "durationDays": durationDays,
        "price": price,
        "oldPrice": oldPrice,
        "discount": discount,
        "description": description,
        "active": active,
      };

      final response = await http.put(
        Uri.parse("${ConstantUrl().adminPlan}/$id"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(body),
      );

      print("➡️ URL: ${response.request!.url}");
      print("➡️ Status: ${response.statusCode}");
      print("➡️ Body Sent: $body");
      print("➡️ Response Body: ${response.body}");

      if (response.statusCode == 200) {
        return true;
      }
      throw Exception("Failed to update plan → ${response.statusCode}");
    } catch (e) {
      throw Exception("Update Plan Error → $e");
    }
  }



}
