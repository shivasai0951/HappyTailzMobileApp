import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../utilities/NextScreen_Utility.dart';
import '../../utilities/app_colors.dart';
import '../../utilities/widgets/custom_button.dart';
import '../CommonScreens/breedingPetsList.dart';
import '../CommonScreens/petsList.dart';
import '../CommonScreens/groomingList.dart';
import '../CommonScreens/hospitalsList.dart';
import '../CommonScreens/offersLists.dart';
import '../CommonScreens/usersList.dart';

class AdminCreation extends StatefulWidget {
  const AdminCreation({super.key});

  @override
  State<AdminCreation> createState() => _AdminCreationState();
}

class _AdminCreationState extends State<AdminCreation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Padding(
        padding: EdgeInsets.all(18),
        child: Column(
        children: [
          SizedBox(height: 10,),

          ///Driver & Users  List
          CustomButton(
            text: "Driver & Users  List",
            textColor: AppColors.black,
            onPressed: (){
              NavigatorClass.navigateToNextScreen(context, UserListScreen(isAdmin:true));
            },
            color: AppColors.white,
            hasBorder: true,
          ),
          SizedBox(height: 10,),

          ///Create Hospital Lists
          CustomButton(
            text: "Hospital Lists",
            textColor: AppColors.black,
            onPressed: (){
              NavigatorClass.navigateToNextScreen(context, HospitalListScreen(isAdmin:true));
            },
            color: AppColors.white,
            hasBorder: true,
          ),
          SizedBox(height: 10,),

          ///Grooming center List
          CustomButton(
            text: "Grooming center List",
            textColor: AppColors.black,
            onPressed: (){
              NavigatorClass.navigateToNextScreen(context, GroomingListScreen(isAdmin:true));
            },
            color: AppColors.white,
            hasBorder: true,
          ),
          SizedBox(height: 10,),

          ///pets
          CustomButton(
            text: "My pets List",
            textColor: AppColors.black,
            onPressed: (){
              NavigatorClass.navigateToNextScreen(context, PetListScreen(isAdmin:true));
            },
            color: AppColors.white,
            hasBorder: true,
          ),
          SizedBox(height: 10,),

          ///Breeding
          CustomButton(
            text: "Breeding List",
            textColor: AppColors.black,
            onPressed: (){
              NavigatorClass.navigateToNextScreen(
                context,
                BreedingPetsList(isAdmin: true,isSubscribed: true,),
              );
            },
            color: AppColors.white,
            hasBorder: true,
          ),
          SizedBox(height: 10,),

          ///offers & price update
          CustomButton(
            text: "offers & price update",
            textColor: AppColors.black,
            onPressed: (){
              NavigatorClass.navigateToNextScreen(context, PlanListScreen(isAdmin:true));
            },
            color: AppColors.white,
            hasBorder: true,
          ),
          SizedBox(height: 10,),
        ],
      ),),
    );
  }
}
