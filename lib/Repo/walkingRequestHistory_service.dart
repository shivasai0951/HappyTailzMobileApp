import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';

import '../constant/ConstantUrl.dart';
import '../models/UserModel.dart';
import '../models/WalkingRequestHistoryModel.dart';

class WalkingRequestHistoryService {



   Future<List<WalkingRequestHistoryModel>> fetchWalkingRequestHistory() async {
    var box = Hive.box('authBox');
    final token = box.get('token');
    final response = await http.get(Uri.parse(ConstantUrl().walkingRequestHistory),headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    },);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => WalkingRequestHistoryModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch users → ${response.body}");
    }
  }
}
