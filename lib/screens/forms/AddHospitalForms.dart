import 'dart:convert';
import 'dart:io';
import 'package:mime/mime.dart';
import 'package:flutter/material.dart';
import 'package:happy_tailz/models/hospital_model.dart';
import 'package:happy_tailz/utilities/app_colors.dart';
import 'package:image_picker/image_picker.dart';
import '../../Repo/hospital_service.dart';
import '../../constant/appText.dart';
import '../../utilities/image_helper.dart';
import '../../utilities/widgets/custom_appbar.dart';
import '../../utilities/widgets/custom_button.dart';
import '../../utilities/widgets/custom_showToast.dart';
import '../../utilities/widgets/custom_textfield.dart';
import 'package:provider/provider.dart';
import '../../utilities/FontSizeProvider.dart';

class HospitalFormScreen extends StatefulWidget {
  final HospitalModel? hospital; // null if new hospital
  const HospitalFormScreen({Key? key, this.hospital}) : super(key: key);
  @override
  _HospitalFormScreenState createState() => _HospitalFormScreenState();
}


class _HospitalFormScreenState extends State<HospitalFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _hospitalService = HospitalService();

  late TextEditingController _nameController;
  late TextEditingController _addressController;
  late TextEditingController _phoneController;
  late TextEditingController _servicesController;
  late TextEditingController _descriptionController;

  bool _isActive = true;
  bool _loading = false;

  File? _imageFile;
  String? _imageBase64;
  String? _imageContentType;

  // 🔹 Days of the week availability
  final List<String> _weekDays = [
    'Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'
  ];
  List<String> _availability = [];

  @override
  void initState() {
    super.initState();

    // Prefill fields if editing
    _nameController = TextEditingController(text: widget.hospital?.name ?? "");
    _addressController = TextEditingController(text: widget.hospital?.address ?? "");
    _phoneController = TextEditingController(text: widget.hospital?.phone ?? "");
    _servicesController =
        TextEditingController(text: widget.hospital?.services?.join(',') ?? "");
    _descriptionController =
        TextEditingController(text: widget.hospital?.description ?? "");
    _isActive = widget.hospital?.active ?? true;
    _imageBase64 = widget.hospital?.img?.data;
    _imageContentType = widget.hospital?.img?.contentType;

    // Prefill availability (if available)
    _availability = List<String>.from(widget.hospital?.availability ?? []);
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

      if (widget.hospital == null) {
        // 🔹 Add new hospital
        await _hospitalService.addHospital(
          name: _nameController.text,
          address: _addressController.text,
          phone: _phoneController.text,
          services: servicesList,
          description: _descriptionController.text,
          availability: _availability,
          active: _isActive,
          imageFile: imageFile!,
        );
      } else {
        // 🔹 Update existing hospital
        await _hospitalService.updateHospital(
          id: widget.hospital!.sId.toString(),
          name: _nameController.text,
          address: _addressController.text,
          phone: _phoneController.text,
          services: servicesList,
          description: _descriptionController.text,
          availability: _availability,
          active: _isActive,
          imageFile: imageFile, // optional
        );
      }


      showCustomToast(
        context: context,
        text: AppText().hospitalSavedSuccessfully,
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
        title: widget.hospital == null ? AppText().addHospital : AppText().editHospital,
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
                // 🔹 Image picker
                GestureDetector(
                  onTap: _pickImage,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundImage: _imageBase64 != null
                        ? MemoryImage(base64Decode(_imageBase64!))
                        : null,
                    child: _imageBase64 == null
                        ? const Icon(Icons.camera_alt, size: 40, color: AppColors.buttonColor)
                        : null,
                  ),
                ),

                const SizedBox(height: 20),

                // 🔹 Name
                CustomTextField(
                  controller: _nameController,
                  label: "Hospital Name",
                  prefixIcon: Icons.local_hospital,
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

                // 🔹 Phone
                CustomTextField(
                  controller: _phoneController,
                  label: "Phone",
                  prefixIcon: Icons.phone,
                  length: 10,
                  number: true,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),

                const SizedBox(height: 15),

                // 🔹 Services
                CustomTextField(
                  controller: _servicesController,
                  label: "Services (comma separated)",
                  prefixIcon: Icons.medical_services_outlined,
                ),

                const SizedBox(height: 15),

                // 🔹 Description
                CustomTextField(
                  controller: _descriptionController,
                  label: "Description",
                  prefixIcon: Icons.description,
                  maxline: 10,
                  length: 1000,
                ),

                const SizedBox(height: 15),

                // 🔹 Availability (7 days)
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Availability Days:",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: _weekDays.map((day) {
                    final isSelected = _availability.contains(day);
                    return FilterChip(
                      label: Text(day),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _availability.add(day);
                          } else {
                            _availability.remove(day);
                          }
                        });
                      },
                      selectedColor: AppColors.buttonColor.withOpacity(0.2),
                      checkmarkColor: AppColors.buttonColor,
                    );
                  }).toList(),
                ),

                const SizedBox(height: 20),

                SwitchListTile(
                  title: const Text("Active"),
                  value: _isActive,
                  onChanged: (val) => setState(() => _isActive = val),
                ),

                const SizedBox(height: 20),

                _loading
                    ? const CircularProgressIndicator()
                    : CustomButton(
                  text: widget.hospital == null
                      ? AppText().addHospital
                      : AppText().updateHospital,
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