import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import '../constant/ConstantUrl.dart';
import 'package:happy_tailz/models/hospital_model.dart';
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as p;


class HospitalService {


  Future<List<HospitalModel>> getHospitals(bool isAdmin) async {
    final response = await http.get(Uri.parse(isAdmin==true?ConstantUrl().adminHospitals:ConstantUrl().hospitals), headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Hive.box('authBox').get('token')}",
    });
    print(response.body);
    print(response.request!.url);
    print(response.statusCode);
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map<HospitalModel>((json) => HospitalModel.fromJson(json)).toList();
    } else {
      throw Exception("Failed to fetch hospitals");
    }
  }


  Future<bool> deleteHospital(String id) async {
    final response = await http.delete(
      Uri.parse("${ConstantUrl().adminHospitals}/$id"),
      headers: {"Content-Type": "application/json", "Authorization": "Bearer ${Hive.box('authBox').get('token')}",},
    );

    print(response.body);
    print(response.request!.url);
    print(response.statusCode);
    if (response.statusCode == 200) {
      return true;
    } else {
      throw Exception("Failed to delete hospital");
    }
  }


  Future<bool> addHospital({
    required String name,
    required String address,
    required String phone,
    required List<String> services,
    required bool active,
    required File imageFile,
    required String description,
    required List<String> availability,
  })
  async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse(ConstantUrl().adminHospitals),
    );

    // Authorization header only
    request.headers['authorization'] =
    "Bearer ${Hive.box('authBox').get('token')}";

    // Fields
    request.fields['name'] = name;
    request.fields['address'] = address;
    request.fields['phone'] = phone;
    request.fields['services'] = services.join(",");
    request.fields['availability'] = availability.join(",");
    request.fields['active'] = active.toString();
    request.fields['active'] = active.toString();
    request.fields['description'] = description.toString();
    request.fields['imageUrl'] = "string";

    // Detect MIME type based on extension
    final ext = p.extension(imageFile.path).toLowerCase();
    final contentType =
    (ext == ".png") ? MediaType('image', 'png') : MediaType('image', 'jpeg');

    request.files.add(
      await http.MultipartFile.fromPath(
        'image',
        imageFile.path,
        contentType: contentType,
      ),
    );

    var response = await request.send();
    final respStr = await response.stream.bytesToString();

    print("➡️ Fields: ${request.fields}");
    print("➡️ URL: ${response.request!.url}");
    print("➡️ Status: ${response.statusCode}");
    print("➡️ Headers: ${request.headers}");
    print("➡️ Response Body: $respStr");

    if (response.statusCode == 201 || response.statusCode == 200) {
      return true;
    } else {
      throw Exception("Failed to add hospital → ${response.statusCode}");
    }
  }

  Future<bool> updateHospital({
    required String id,
    required String name,
    required String address,
    required String phone,
    required List<String> services,
    required bool active,
    File? imageFile, // optional
    required String description,
    required List<String> availability,
  }) async {
    var request = http.MultipartRequest(
      'PUT',
      Uri.parse("${ConstantUrl().adminHospitals}/$id"),
    );

    request.headers['authorization'] = "Bearer ${Hive.box('authBox').get('token')}";

    request.fields['name'] = name;
    request.fields['address'] = address;
    request.fields['phone'] = phone;
    request.fields['services'] = services.join(",");
    request.fields['active'] = active.toString();
    request.fields['description'] = description.toString();
    request.fields['availability'] = availability.join(",");

    if (imageFile != null) {
      final ext = p.extension(imageFile.path).toLowerCase();
      final contentType =
      (ext == ".png") ? MediaType('image', 'png') : MediaType('image', 'jpeg');
      request.files.add(await http.MultipartFile.fromPath(
        'image',
        imageFile.path,
        contentType: contentType,
      ));
    }

    var response = await request.send();
    final respStr = await response.stream.bytesToString();

    if (response.statusCode == 200) return true;
    throw Exception("Failed to update hospital → ${response.statusCode}: $respStr");
  }


}
