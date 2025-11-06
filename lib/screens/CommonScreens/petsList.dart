import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:happy_tailz/models/breedingModel.dart';
import 'package:happy_tailz/screens/forms/breedingFormScreen.dart';
import 'package:happy_tailz/Repo/breeding_service.dart';
import '../../constant/appText.dart';
import '../../utilities/FontSizeProvider.dart';
import '../../utilities/NextScreen_Utility.dart';
import '../../utilities/app_colors.dart';
import '../../utilities/widgets/custom_appbar.dart';
import '../../utilities/widgets/custom_button.dart';
import '../../utilities/widgets/custom_loader.dart';
import '../../utilities/widgets/custom_showToast.dart';
import '../../utilities/widgets/custom_textfield.dart';

import 'package:provider/provider.dart';



class PetListScreen extends StatefulWidget {

  bool? isAdmin;
  PetListScreen ({ Key? key,required this.isAdmin }): super(key: key);
  @override
  _PetListScreenState createState() => _PetListScreenState();
}

class _PetListScreenState extends State<PetListScreen> {
  final petsService _petsService = petsService();
  List<pets_model> _pets = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchPets();
  }

  void _fetchPets() async {
    try {
      final List<pets_model> petsListObj = await _petsService.getPets();
      setState(() {
        _pets = petsListObj;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {


    double headerSize = Provider.of<FontSizeProvider>(context).headerSize;
    double subtextSize = Provider.of<FontSizeProvider>(context).subtextSize;


    if (_loading) {
      return const GifLoader();
    }

    if (_error != null) {
      return ErrorLoader();
    }

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppbar(
        title: AppText().petsList,
        onPressed: () { Navigator.pop(context); },
        backgroundColor: Colors.white,
        textColor: Colors.black,),

      body: ListView.builder(
        itemCount: _pets.length,
        itemBuilder: (context, index) {
          final singlePet = _pets[index];

          return  Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            clipBehavior: Clip.antiAlias,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.white, Colors.grey.shade100],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Row(
                children: [
                  // Big Image (left)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: singlePet!.img?.data != null
                        ? Image.memory(
                      base64Decode(singlePet!.img!.data!),
                      height: 90,
                      width: 90,
                      fit: BoxFit.cover,
                    )
                        : Image.asset(
                      AppText().appIcon,
                      height: 90,
                      width: 90,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Text Section
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Name - ${singlePet!.name.toString()}",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: headerSize)),
                        SizedBox(height: 4),

                        SizedBox(height: 4),
                        Text("age - ${singlePet.age.toString()} years",
                            style: TextStyle(color: Colors.grey[600],fontSize: subtextSize)),
                      ],
                    ),
                  ),

                  // Admin Buttons (right)
                  if (widget.isAdmin == true)
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blueAccent),
                          onPressed: () async {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PetsFormScreen(breeding: singlePet),
                              ),
                            );

                            if (result == true) {
                              // Refresh the hospital list
                              _fetchPets();
                            }
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.redAccent),
                          onPressed: () async {
                            try {

                              final deleted = await _petsService.deleteSinglePet(singlePet.sId.toString());
                              if (deleted) {
                                setState(() {
                                  _pets.removeWhere((h) => h.sId == singlePet.sId);
                                });


                                showCustomToast(
                                  context: context,
                                  text: "${singlePet.name} ${AppText().deleted}",
                                  color: AppColors.green,
                                );
                              }
                            } catch (e) {

                              showCustomToast(
                                context: context,
                                text: "Delete failed ❌: $e",
                                color: AppColors.red,
                              );
                            }
                          },
                        ),
                      ],
                    ),
                ],
              ),
            ),
          );


        },
      ),
      floatingActionButton: new Visibility(
        visible: widget.isAdmin!,
        child: new FloatingActionButton(
          backgroundColor: AppColors.buttonColor,
          foregroundColor: AppColors.white,
          onPressed: (){
            NavigatorClass.navigateToNextScreen(context, PetsFormScreen(),onReturn: (){_fetchPets();});
          },
          child: new Icon(Icons.add),
        ),
      ),
    );
  }
}
