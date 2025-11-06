import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import '../constant/ConstantUrl.dart';
import '../models/PlanStatsModel.dart';
import '../models/userDashboardModel.dart';
import '../models/walkingRequestModel.dart';



class UserDashboardRepo{

  Future<UseDashboardModel> getUserDashboardData() async {

    final response = await http.get(Uri.parse(ConstantUrl().userDashboard), headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Hive.box('authBox').get('token')}",
    });

    print(response.request!.url);
    print(response.body);
    if (response.statusCode == 200) {
      final Jsondata = jsonDecode(response.body);
      return UseDashboardModel.fromJson(Jsondata);
    } else {
      throw Exception("Failed to fetch hospitals");
    }

  }


}