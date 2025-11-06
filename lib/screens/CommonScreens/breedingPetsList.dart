import 'package:flutter/cupertino.dart';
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

import '../../Repo/breeding_service.dart';
import '../../models/BreedingPetsModel.dart';
import '../detailsScreen/details.dart';

class BreedingPetsList extends StatefulWidget {
  bool? isAdmin;
  bool? isSubscribed=true;

  BreedingPetsList ({ Key? key,required this.isAdmin,this.isSubscribed }): super(key: key);

  @override
  State<BreedingPetsList> createState() => _BreedingPetsListState();
}

class _BreedingPetsListState extends State<BreedingPetsList> {
  final petsService _petsService = petsService();
  List<PetsObj>? _pets = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchPets();
  }

  void _fetchPets() async {
    try {
      final List<PetsObj> petsListObj = await _petsService.getBreedingPets();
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
        title: AppText().breedingPets,
        onPressed: () { Navigator.pop(context); },
        backgroundColor: Colors.white,
        textColor: Colors.black,),

      body: ListView.builder(
        itemCount: _pets!.length,
        itemBuilder: (context, index) {
          final singlePet = _pets![index];



          return GestureDetector(
            onTap: () {

               if(widget.isSubscribed==true){
                 NavigatorClass.navigateToNextScreen(
                   context,
                   DetailsScreen(
                       WhatIsThisScreen: 'Breeding',
                       index: index,
                       breeding: _pets,
                       isAdmin:widget.isAdmin
                   ),
                   onReturn: () {
                     _fetchPets();
                   },
                 );
               }else{
                 showCustomToast(
                   context: context,
                   text: AppText().oopsYouDoNotHaveAPlanYetPickOneToUnlockThisFeature,
                   color: AppColors.red,
                 );
               }

            },
            child: Card(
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
                      child: singlePet!.image?.data != null
                          ? Image.memory(
                        base64Decode(singlePet!.image!.data!),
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
                          Text(
                            singlePet.name.toString(),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            singlePet.breed.toString(),
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),

                        ],
                      ),
                    ),

                  ],
                ),
              ),
            ),
          );
        },
      ),

    );
  }
}