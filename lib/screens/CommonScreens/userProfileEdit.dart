import 'dart:convert';
import 'dart:io';
import 'package:mime/mime.dart';
import 'package:flutter/material.dart';
import 'package:happy_tailz/utilities/app_colors.dart';
import 'package:image_picker/image_picker.dart';
import '../../constant/appText.dart';
import '../../models/profile_model.dart';
import '../../Repo/Profile_service.dart';
import '../../utilities/image_helper.dart';
import '../../utilities/widgets/custom_appbar.dart';
import '../../utilities/widgets/custom_button.dart';
import '../../utilities/widgets/custom_showToast.dart';
import '../../utilities/widgets/custom_textfield.dart';
import 'package:provider/provider.dart';
import '../../utilities/FontSizeProvider.dart';

class UserProfileEdit extends StatefulWidget {
  final profileModel profile;

  const UserProfileEdit({super.key, required this.profile});
  @override
  _UserProfileEditState createState() => _UserProfileEditState();
}

class _UserProfileEditState extends State<UserProfileEdit> {


  final _formKey = GlobalKey<FormState>();
  final ProfileService _profileService = ProfileService();

  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _contactController;
  late TextEditingController _addressController;

  String? _imageBase64;
  String? _imageContentType;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.profile.name ?? "");
    _emailController = TextEditingController(text: widget.profile.email ?? "");
    _contactController =
        TextEditingController(text: widget.profile.contact ?? "");
    _addressController =
        TextEditingController(text: widget.profile.address ?? "");
    _imageBase64 = widget.profile.img?.data;
    _imageContentType = widget.profile.img?.contentType;
  }


  Future<void> _pickImage() async {
    final pickedFile =
    await ImagePicker().pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      File image = File(pickedFile.path);

      // Optional: compress if larger than 2MB
      const maxSize = 2 * 1024 * 1024; // 2MB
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
        _imageBase64 = base64Image; // for API
        _imageContentType = mimeType; // for API
      });
    }
  }


  Future<void> _saveProfile() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _loading = true);
      final result = await _profileService.updateProfile(
        name: _nameController.text,
        contact: _contactController.text,
        address: _addressController.text,
        imageData: _imageBase64,
        imageContentType: _imageContentType,
      );

      if (result['success']) {
        setState(() => _loading = false);

        showCustomToast(
          context: context,
          text: AppText().profileUpdatedSuccessfully,
          color: AppColors.green,
        );
        Navigator.pop(context, true); // return true to refresh
      } else {
        setState(() => _loading = false);

        showCustomToast(
          context: context,
          text: "${result['message']}",
          color: AppColors.green,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
     // appBar: AppBar(title: Text("Edit Profile")),
      appBar: CustomAppbar(
        title: AppText().editProfile,
        onPressed: () { Navigator.pop(context); },
        backgroundColor: Colors.white,
        textColor: Colors.black,),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Profile Image
              Center(
                child: GestureDetector(
                  onTap: _pickImage,
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: _imageBase64 != null
                        ? MemoryImage(base64Decode(_imageBase64!))
                        : null,
                    child: _imageBase64 == null
                        ? const Icon(Icons.camera_alt, size: 40,color: AppColors.buttonColor,)
                        : null,
                  ),
                ),
              ),
              const SizedBox(height: 20),


              ///name
              CustomTextField(
                controller: _nameController,
                label: "Name",
                prefixIcon: Icons.person,
                validator: (val) =>
                val == null || val.isEmpty ? "Enter name" : null,
              ),

              SizedBox(height: 15,),

              // Email (read-only)
              CustomTextFieldReadOnly(
                controller: _emailController,
                label: "Email",
                prefixIcon: Icons.email,
                validator: (val) =>
                val == null || val.isEmpty ? "Enter Email" : null, readOnly: true,
              ),

              SizedBox(height: 15,),

              ///Contact
              CustomTextField(
                controller: _contactController,
                label: "Contact",
                prefixIcon: Icons.phone,
                validator: (val) =>
                val == null || val.isEmpty ? "Enter Contact" : null,
                  number:true,
                  length:10
              ),

              SizedBox(height: 15,),




              ///Address
              CustomTextField(
                controller: _addressController,
                label: "Address",
                prefixIcon: Icons.location_on,
                validator: (val) =>
                val == null || val.isEmpty ? "Enter Address" : null,
              ),

              const SizedBox(height: 30),


              _loading
                  ? const SizedBox(
                height: 60.0,
                width: 60.0,
                child: Center(
                    child: CircularProgressIndicator()
                ),
              )
                  : CustomButton(
                text: AppText().save,
                onPressed: _saveProfile,
                color: AppColors.buttonColor,
              ),

            ],
          ),
        ),
      ),
    );
  }
}

