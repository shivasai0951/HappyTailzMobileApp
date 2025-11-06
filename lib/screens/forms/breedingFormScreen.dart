import 'dart:convert';
import 'dart:io';
import '../../constant/appText.dart';
import '../../utilities/FontSizeProvider.dart';
import 'package:flutter/material.dart';
import 'package:happy_tailz/models/breedingModel.dart';
import 'package:happy_tailz/utilities/app_colors.dart';
import 'package:mime/mime.dart';
import '../../Repo/breeding_service.dart';
import '../../utilities/widgets/custom_appbar.dart';
import '../../utilities/widgets/custom_button.dart';
import '../../utilities/widgets/custom_showToast.dart';
import '../../utilities/widgets/custom_textfield.dart';
import 'package:image_picker/image_picker.dart';
import '../../utilities/image_helper.dart';

import 'package:provider/provider.dart';

class PetsFormScreen extends StatefulWidget {
  final pets_model? breeding;
  const PetsFormScreen({Key? key, this.breeding}) : super(key: key);
  @override
  _PetsFormScreenState createState() => _PetsFormScreenState();
}


class _PetsFormScreenState extends State<PetsFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final petsService _breedingService = petsService();

  late TextEditingController _nameController;
  late TextEditingController _ageController;
  String? selectedGender;
  String? selectedSpecies;
  String? selectedBreed;
  bool _isActive = true;
  bool _loading = false;
  File? _imageFile;
  String? _imageBase64;
  String? _imageContentType;

  final List<String> genders = ["male", "female", "other"];
  final List<String> species = ["Dog", "Cat", "Bird","Fish"];

  // 🐾 Breed options by species
  final Map<String, List<String>> breedOptions = {
    "Dog": [
      "Labrador Retriever", "German Shepherd", "Golden Retriever",
      "Bulldog", "Beagle", "Poodle", "Rottweiler", "Pug",
      "Shih Tzu", "Dachshund", "Husky", "Doberman", "Boxer",
      "Chihuahua", "Great Dane", "Maltese", "Dalmatian",
      "Cocker Spaniel", "Border Collie", "Pitbull"
    ],
    "Cat": [
      "Persian", "Siamese", "Maine Coon", "Bengal", "Ragdoll",
      "British Shorthair", "Sphynx", "Himalayan", "Russian Blue",
      "Scottish Fold", "Abyssinian", "Birman", "Oriental",
      "American Shorthair", "Savannah", "Turkish Angora",
      "Exotic Shorthair", "Norwegian Forest", "Manx", "Tonkinese"
    ],
    "Bird": [
      "Parrot", "Budgerigar", "Cockatiel", "Canary", "Finch",
      "Lovebird", "Macaw", "African Grey", "Parakeet", "Cockatoo",
      "Dove", "Sparrow", "Pigeon", "Lory", "Kingfisher",
      "Toucan", "Hornbill", "Nightingale", "Crow", "Robin"
    ],
    "Fish": [
      "Goldfish", "Betta", "Guppy", "Angelfish", "Neon Tetra",
      "Zebra Danio", "Cichlid", "Catfish", "Koi", "Oscar",
      "Molly", "Platy", "Swordtail", "Tetra", "Discus",
      "Arowana", "Barb", "Piranha", "Clownfish", "Shark"
    ],
  };

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: widget.breeding?.name ?? "");
    _ageController = TextEditingController(text: widget.breeding?.age?.toString() ?? "");

    selectedGender = widget.breeding?.gender;
    selectedSpecies = widget.breeding?.species;
    selectedBreed = widget.breeding?.breed;
    _isActive = widget.breeding?.showInBreeding ?? true;

    _imageBase64 = widget.breeding?.img?.data;
    _imageContentType = widget.breeding?.img?.contentType;
  }

  Future<void> _pickImage() async {
    final pickedFile =
    await ImagePicker().pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      File image = File(pickedFile.path);

      // Optional: compress if larger than 2MB
      final maxSize = 2 * 1024 * 1024; // 2MB
      if (image.lengthSync() > maxSize) {
        image = await ImageHelper.compressImage(
          image,
          maxWidth: 800,
          quality: 80,
        );

        showCustomToast(
          context: context,
          text: AppText().imageCompressedToReduceSize,
          color: AppColors.green,
        );
      }

      // ✅ Convert to base64
      final bytes = await image.readAsBytes();
      final base64Image = base64Encode(bytes);
      final mimeType = lookupMimeType(image.path);

      setState(() {
        _imageFile = image; // for preview
        _imageBase64 = base64Image; // for API
        _imageContentType = mimeType; // fo rAPI
      });
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (selectedSpecies == null) {

      showCustomToast(
        context: context,
        text: AppText().pleaseSelectASpecies,
        color: AppColors.red,
      );
      return;
    }
    if (selectedBreed == null) {
      showCustomToast(
        context: context,
        text: AppText().pleaseSelectABreed,
        color: AppColors.red,
      );

      return;
    }

    setState(() => _loading = true);

    try {
      File? imageFile;
      if (_imageFile != null) {
        imageFile = await ImageHelper.compressImage(_imageFile!);
      }

      if (widget.breeding == null) {
        // ➕ Add new
        await _breedingService.addBreeding(
          name: _nameController.text,
          species: selectedSpecies!,
          breed: selectedBreed!,
          gender: selectedGender ?? "",
          age: _ageController.text,
          imageFile: imageFile,
          showInBreeding: _isActive,
        );
      } else {
        // ✏️ Update existing
        await _breedingService.updateBreeding(
          id: widget.breeding!.sId.toString(),
          name: _nameController.text,
          species: selectedSpecies!,
          breed: selectedBreed!,
          gender: selectedGender ?? "",
          age: _ageController.text,
          imageFile: imageFile,
          showInBreeding: _isActive,
        );
      }


      showCustomToast(
        context: context,
        text: AppText().breedingSavedSuccessfully,
        color: AppColors.green,
      );
      Navigator.pop(context, true);
    } catch (e) {

      showCustomToast(
        context: context,
        text: "Error: $e",
        color: AppColors.red,
      );
    } finally {
      setState(() => _loading = false);
    }
  }

  Widget _buildDropdown({
    required String hint,
    required IconData leftIcon,
    required String? value,
    required List<String> items,
    required void Function(String?) onChanged,
    required double size,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Icon(leftIcon, color: AppColors.buttonColor),
          const SizedBox(width: 10),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: value,
                hint: Text(hint, style: TextStyle(fontSize: size)),
                items: items
                    .map((item) => DropdownMenuItem(
                  value: item,
                  child: Text(item, style: TextStyle(fontSize: size)),
                ))
                    .toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double headerSize = Provider.of<FontSizeProvider>(context).headerSize;
    double subtextSize = Provider.of<FontSizeProvider>(context).subtextSize;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppbar(
        title: widget.breeding == null ? AppText().createPet : AppText().updatePet,
        onPressed: () => Navigator.pop(context),
        backgroundColor: Colors.white,
        textColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                // 🖼 Image
                GestureDetector(
                  onTap: _pickImage,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundImage: _imageBase64 != null
                        ? MemoryImage(base64Decode(_imageBase64!))
                        : null,
                    child: _imageBase64 == null
                        ? Icon(Icons.camera_alt, size: 40, color: AppColors.buttonColor)
                        : null,
                  ),
                ),

                const SizedBox(height: 15),

                // 🏷 Name
                CustomTextField(
                  controller: _nameController,
                  label: "Breeding Name",
                  prefixIcon: Icons.pets,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),

                const SizedBox(height: 15),

                // 🐾 Age
                CustomTextField(
                  controller: _ageController,
                  length: 2,
                  number: true,
                  label: "Age",
                  prefixIcon: Icons.numbers,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),

                const SizedBox(height: 15),

                // ⚧ Gender
                _buildDropdown(
                  hint: "Select Gender",
                  leftIcon: Icons.male,
                  value: selectedGender,
                  items: genders,
                  onChanged: (val) => setState(() => selectedGender = val),
                  size: subtextSize - 1,
                ),

                const SizedBox(height: 15),

                // 🐕 Species
                _buildDropdown(
                  hint: "Select Species",
                  leftIcon: Icons.pets,
                  value: selectedSpecies,
                  items: species,
                  onChanged: (val) {
                    setState(() {
                      selectedSpecies = val;
                      selectedBreed = null; // reset breed
                    });
                  },
                  size: subtextSize - 1,
                ),

                const SizedBox(height: 15),

                // 🧬 Breed (depends on species)
                if (selectedSpecies != null)
                  _buildDropdown(
                    hint: "Select Breed",
                    leftIcon: Icons.category,
                    value: selectedBreed,
                    items: breedOptions[selectedSpecies] ?? [],
                    onChanged: (val) => setState(() => selectedBreed = val),
                    size: subtextSize - 1,
                  ),

                const SizedBox(height: 15),

                SwitchListTile(
                  title: Text(AppText().showInBreedingList),
                  value: _isActive,
                  onChanged: (val) => setState(() => _isActive = val),
                ),

                const SizedBox(height: 20),

                _loading
                    ? const CircularProgressIndicator()
                    : CustomButton(
                  text: widget.breeding == null
                      ? AppText().submit
                      : AppText().update,
                  onPressed: _submit,
                  color: AppColors.buttonColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
