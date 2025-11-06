import '../models/AdminDashboardModel.dart';
import 'dart:convert';
import 'package:happy_tailz/models/breedingModel.dart';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import '../constant/ConstantUrl.dart';
import '../models/PlanStatsModel.dart';
import '../models/walkingRequestModel.dart';



class AdminDashboardRepo{

  Future<AdminDashboardModel> getAdminDashboardData() async {

    final response = await http.get(Uri.parse(ConstantUrl().adminDashboard), headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Hive.box('authBox').get('token')}",
    });

    print(response.request!.url);
    print(response.body);
    if (response.statusCode == 200) {
      final Jsondata = jsonDecode(response.body);
      return AdminDashboardModel.fromJson(Jsondata);
    } else {
      throw Exception("Failed to fetch hospitals");
    }


  }

  Future<PlanStatsModel> getPlanStats(String period) async {
    final url = Uri.parse(
        'https://happytailz-9qf9.onrender.com/api/admin/dashboard/plan-stats?period=$period');

    final response = await http.get(url, headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Hive.box('authBox').get('token')}",
    });

    print(response.request!.url);
    print(response.statusCode);
    print(response.body);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return PlanStatsModel.fromJson(data);
    } else {
      throw Exception('Failed to load plan stats');
    }
  }


  Future<List<WalkingRequestModel>> getWalkingRequestData() async {

    final response = await http.get(Uri.parse(ConstantUrl().walkingRequestAdmin), headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Hive.box('authBox').get('token')}",
    });

    print(response.request!.url);
    print(response.body);
    if (response.statusCode == 200) {
      final List<dynamic> jsonData = json.decode(response.body);
      return jsonData.map((e) => WalkingRequestModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch hospitals");
    }


  }

}