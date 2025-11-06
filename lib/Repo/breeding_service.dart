import 'dart:convert';
import 'dart:io';
import 'package:happy_tailz/models/breedingModel.dart';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import '../constant/ConstantUrl.dart';
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as p;

import '../models/BreedingPetsModel.dart';



class petsService {


  Future<List<pets_model>> getPets() async {
    final response = await http.get(Uri.parse(ConstantUrl().breeding), headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Hive.box('authBox').get('token')}",
    });

    print(response.request!.url);
    print(response.body);
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map<pets_model>((json) => pets_model.fromJson(json)).toList();
    } else {
      throw Exception("Failed to fetch hospitals");
    }
  }


  Future<bool> deleteSinglePet(String id) async {
    final response = await http.delete(
      Uri.parse("${ConstantUrl().adminBreeding}/$id"),
      headers: {"Content-Type": "application/json", "Authorization": "Bearer ${Hive.box('authBox').get('token')}",},
    );

    print(response.body);
    print(response.request!.url);
    print(response.statusCode);
    if (response.statusCode == 200) {
      return true;
    } else {
      throw Exception("Failed to delete breeding");
    }
  }


  Future<bool> addBreeding({

    required String breed,
    required String name,
    required String species,
    required String gender,
    required String age,
    required bool showInBreeding,
    required File? imageFile,
  })
  async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse(ConstantUrl().adminBreeding),
    );

    // Authorization header only
    request.headers['authorization'] =
    "Bearer ${Hive.box('authBox').get('token')}";

    // Fields
    request.fields['breed'] = breed;
    request.fields['name'] = name;
    request.fields['species'] = species;
    request.fields['gender'] = gender.toString();
    request.fields['age'] = age.toString();
    request.fields['showInBreeding'] = showInBreeding.toString();
    request.fields['imageUrl'] = "string";

    // Detect MIME type based on extension
    final ext = p.extension(imageFile!.path).toLowerCase();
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
      throw Exception("Failed to add breeding → ${response.statusCode}");
    }
  }

  Future<bool> updateBreeding({
    required String id,
    required String name,
    required String breed,
    required String species,
    required String gender,
    required String age,
    required bool showInBreeding,
    required File? imageFile,
  })
  async {
    var request = http.MultipartRequest(
      'PUT',
      Uri.parse("${ConstantUrl().adminBreeding}/$id"),
    );

    request.headers['authorization'] = "Bearer ${Hive.box('authBox').get('token')}";

    request.fields['id'] = id;
    request.fields['name'] = breed;
    request.fields['name'] = name;
    request.fields['species'] = species;
    request.fields['gender'] = gender;
    request.fields['age'] = age;
    request.fields['showInBreeding'] = showInBreeding.toString();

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
    throw Exception("Failed to update breeding → ${response.statusCode}: $respStr");
  }
///-------------------------------
///
///
  Future<List<PetsObj>> getBreedingPets() async {
    final response = await http.get(
      Uri.parse(ConstantUrl().breedingPets),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Hive.box('authBox').get('token')}",
      },
    );

    print("📡 Request URL: ${response.request!.url}");
    print("📦 Status: ${response.statusCode}");
    print("🧾 Raw Response: ${response.body}");

    if (response.statusCode == 200) {
      try {
        final decoded = jsonDecode(response.body);

        // ✅ Safely extract the pets list
        final List<dynamic> data = decoded['pets'] ?? [];

        // ✅ Optional: debug log
        print("🐾 Pets count: ${data.length}");

        List<PetsObj> petsList = [];

        for (int i = 0; i < data.length; i++) {
          final jsonItem = data[i];
          try {
            final pet = PetsObj.fromJson(jsonItem);
            petsList.add(pet);
          } catch (e, stack) {
            print("❌ Error parsing item at index $i");
            print("🧩 Raw item: $jsonItem");
            print("⚠️ Exception: $e");
            print("📚 Stack trace: $stack");
          }
        }

        print("✅ Successfully parsed ${petsList.length}/${data.length} pets");
        return petsList;
      } catch (e, stack) {
        print("💥 JSON decoding error: $e");
        print(stack);
        throw Exception("Invalid JSON format in breeding pets");
      }
    } else {
      print("🚫 Server error: ${response.statusCode}");
      throw Exception("Failed to fetch breeding list");
    }
  }


}
