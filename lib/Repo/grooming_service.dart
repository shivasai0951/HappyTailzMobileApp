import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import '../constant/ConstantUrl.dart';
import 'package:happy_tailz/models/hospital_model.dart';
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as p;

import '../models/grooming_model.dart';


class GroomingService {


  Future<List<GroomingModel>> getGrooming() async {
    final response = await http.get(Uri.parse(ConstantUrl().grooming), headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Hive.box('authBox').get('token')}",
    });

    print(response.request!.url);
    print(response.body);
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map<GroomingModel>((json) => GroomingModel.fromJson(json)).toList();
    } else {
      throw Exception("Failed to fetch hospitals");
    }
  }


  Future<bool> deleteGrooming(String id) async {
    final response = await http.delete(
      Uri.parse("${ConstantUrl().adminGrooming}/$id"),
      headers: {"Content-Type": "application/json", "Authorization": "Bearer ${Hive.box('authBox').get('token')}",},
    );

    print(response.body);
    print(response.request!.url);
    print(response.statusCode);
    if (response.statusCode == 200) {
      return true;
    } else {
      throw Exception("Failed to delete grooming");
    }
  }


  Future<bool> addGrooming({
    required String name,
    required  durationMinutes,
    required String contact,
    required String description,
    required String address,
    required String price,
    required String oldPrice,
    required List<String> services,
    required bool active,
    required File imageFile,
  })
  async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse(ConstantUrl().adminGrooming),
    );

    // Authorization header only
    request.headers['authorization'] =
    "Bearer ${Hive.box('authBox').get('token')}";

    // Fields
    request.fields['description'] = description;
    request.fields['contact'] = contact;
    request.fields['durationMinutes'] = durationMinutes;
    request.fields['name'] = name;
    request.fields['address'] = address;
    request.fields['price'] = price.toString();
    request.fields['oldprice'] = oldPrice.toString();
    request.fields['services'] = services.join(",");
    request.fields['active'] = active.toString();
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
      throw Exception("Failed to add grooming → ${response.statusCode}");
    }
  }

  Future<bool> updateGrooming({
    required String id,
    required String name,
    required String contact,
    required String description,
    required String address,
    required  price,
    required  durationMinutes,
    required String oldPrice,
    required List<String> services,
    required bool active,
    File? imageFile, // optional
  })
  async {
    var request = http.MultipartRequest(
      'PUT',
      Uri.parse("${ConstantUrl().adminGrooming}/$id"),
    );

    request.headers['authorization'] = "Bearer ${Hive.box('authBox').get('token')}";
    request.fields['description'] = description;
    request.fields['contact'] = contact;
    request.fields['name'] = name;
    request.fields['address'] = address;
    request.fields['price'] = price;
    request.fields['durationMinutes'] = durationMinutes;
    request.fields['services'] = services.join(",");
    request.fields['active'] = active.toString();
    request.fields['price'] = price.toString();
    request.fields['oldprice'] = oldPrice.toString();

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
    throw Exception("Failed to update grooming → ${response.statusCode}: $respStr");
  }


}
