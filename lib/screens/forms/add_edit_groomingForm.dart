import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:happy_tailz/utilities/app_colors.dart';
import 'package:mime/mime.dart';
import '../../constant/appText.dart';
import '../../models/grooming_model.dart';
import '../../Repo/grooming_service.dart';
import '../../utilities/widgets/custom_appbar.dart';
import '../../utilities/widgets/custom_button.dart';
import '../../utilities/widgets/custom_showToast.dart';
import '../../utilities/widgets/custom_textfield.dart';
import 'package:image_picker/image_picker.dart';
import '../../utilities/image_helper.dart';


class GroomingFormScreen extends StatefulWidget {
  final GroomingModel? grooming;
  const GroomingFormScreen({Key? key, this.grooming}) : super(key: key);
  @override
  _GroomingFormScreenState createState() => _GroomingFormScreenState();
}

class _GroomingFormScreenState extends State<GroomingFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _groomingService = GroomingService();

  late TextEditingController _nameController;
  late TextEditingController _addressController;
  late TextEditingController _contactController;
  late TextEditingController _servicesController;
  late TextEditingController _descriptionController;
  late TextEditingController _priceController;
  late TextEditingController _oldPriceController;
  late TextEditingController _durationController;

  bool _isActive = true;
  bool _loading = false;
  File? _imageFile;
  String? _imageBase64;
  String? _imageContentType;

  @override
  void initState() {
    super.initState();

    // Prefill if editing
    _nameController = TextEditingController(text: widget.grooming?.name ?? "");
    _addressController = TextEditingController(text: widget.grooming?.address ?? "");
    _contactController = TextEditingController(text: widget.grooming?.contact ?? "");
    _servicesController = TextEditingController(text: widget.grooming?.services?.join(',') ?? "");
    _descriptionController = TextEditingController(text: widget.grooming?.description ?? "");
    _priceController = TextEditingController(text: widget.grooming?.price?.toString() ?? "");
    _oldPriceController = TextEditingController(text: widget.grooming?.oldprice?.toString() ?? "");
    _durationController = TextEditingController(text: widget.grooming?.durationMinutes?.toString() ?? "");
    _isActive = widget.grooming?.active ?? true;
    _imageBase64 = widget.grooming?.image?.data;
    _imageContentType = widget.grooming?.image?.contentType;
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
        _imageContentType = mimeType; // for API
      });
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    try {
      File? imageFile;
      if (_imageFile != null) {
        imageFile = await ImageHelper.compressImage(_imageFile!);
      }

      final servicesList = _servicesController.text
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();



      if (widget.grooming == null) {
        // New grooming
        await _groomingService.addGrooming(
          name: _nameController.text,
          address: _addressController.text,
          contact: _contactController.text,
          services: servicesList,
          price: _priceController.text,
          oldPrice: _oldPriceController.text,
          description: _descriptionController.text,
          durationMinutes: _durationController.text,
          active: _isActive,
          imageFile: imageFile!,
        );
      } else {
        // Edit grooming
        await _groomingService.updateGrooming(
          id: widget.grooming!.sId.toString(),
          name: _nameController.text,
          address: _addressController.text,
          contact: _contactController.text,
          services: servicesList,
          price: _priceController.text,
          oldPrice: _oldPriceController.text,
          description: _descriptionController.text,
          durationMinutes: _durationController.text,
          active: _isActive,
          imageFile: imageFile,
        );
      }


      showCustomToast(
        context: context,
        text: AppText().groomingSavedSuccessfully,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppbar(
        title: widget.grooming == null ? AppText().addGrooming : AppText().editGrooming,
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
                // 🔹 Image Picker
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

                const SizedBox(height: 20),

                // 🔹 Name
                CustomTextField(
                  controller: _nameController,
                  label: "Grooming Name",
                  prefixIcon: Icons.pets,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),

                const SizedBox(height: 15),

                // 🔹 Address
                CustomTextField(
                  controller: _addressController,
                  label: "Address",
                  prefixIcon: Icons.location_on,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),

                const SizedBox(height: 15),

                // 🔹 Contact
                CustomTextField(
                  controller: _contactController,
                  label: "Contact Number",
                  prefixIcon: Icons.phone,
                  number: true,
                  length: 10,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),

                const SizedBox(height: 15),

                // 🔹 Services
                CustomTextField(
                  controller: _servicesController,
                  label: "Services (comma separated)",
                  prefixIcon: Icons.miscellaneous_services,
                ),

                const SizedBox(height: 15),

                // 🔹 Price
                CustomTextField(
                  controller: _priceController,
                  label: "Price",
                  prefixIcon: Icons.currency_rupee,
                  number: true,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),

                const SizedBox(height: 15),

                // 🔹 Old Price
                CustomTextField(
                  controller: _oldPriceController,
                  label: "Old Price",
                  prefixIcon: Icons.price_change,
                  number: true,
                ),

                const SizedBox(height: 15),

                // 🔹 Duration
                CustomTextField(
                  controller: _durationController,
                  label: "Duration (minutes)",
                  prefixIcon: Icons.timer,
                  number: true,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),

                const SizedBox(height: 15),

                // 🔹 Description
                CustomTextField(
                  controller: _descriptionController,
                  label: "Description",
                  prefixIcon: Icons.description,
                  maxline: 5,
                ),

                const SizedBox(height: 15),

                // 🔹 Active switch
                SwitchListTile(
                  title: const Text("Active"),
                  value: _isActive,
                  onChanged: (val) => setState(() => _isActive = val),
                ),

                const SizedBox(height: 20),

                _loading
                    ? const CircularProgressIndicator()
                    : CustomButton(
                  text: widget.grooming == null
                      ? AppText().addGrooming
                      : AppText().updateGrooming,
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