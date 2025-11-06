import 'dart:convert';

import 'package:flutter/material.dart';
import '../../Repo/hospital_service.dart';
import '../../constant/appText.dart';
import '../../utilities/FontSizeProvider.dart';
import '../../utilities/NextScreen_Utility.dart';
import '../../utilities/app_colors.dart';
import '../../utilities/widgets/custom_appbar.dart';

import 'package:happy_tailz/models/hospital_model.dart';

import 'package:provider/provider.dart';

import '../../utilities/widgets/custom_loader.dart';
import '../../utilities/widgets/custom_showToast.dart';
import '../detailsScreen/details.dart';
import '../detailsScreen/mapsScreen.dart';
import '../forms/AddHospitalForms.dart';

class Hospital {
  final String name;
  final String contact;
  final String type;

  Hospital({required this.name, required this.contact, required this.type});
}

class HospitalListScreen extends StatefulWidget {

  bool? isAdmin;
  bool? isSubscribe=true;

  HospitalListScreen ({ Key? key,required this.isAdmin ,this.isSubscribe}): super(key: key);

  @override
  _HospitalListScreenState createState() => _HospitalListScreenState();
}

class _HospitalListScreenState extends State<HospitalListScreen> {
  final HospitalService _hospitalService = HospitalService();

  List<HospitalModel> _hospitals = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchHospitals(widget.isAdmin);
  }

  void _fetchHospitals(isAdmin) async {
    try {
      final List<HospitalModel> hospitals = await _hospitalService.getHospitals(isAdmin);
      setState(() {
        _hospitals = hospitals;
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
        title: AppText().hospitals,
        onPressed: () { Navigator.pop(context); },
        backgroundColor: Colors.white,
        textColor: Colors.black,
        actionIcon: Icons.map,
        onActionPressed: () {
        if(widget.isSubscribe==true){
          NavigatorClass.navigateToNextScreen(context, HospitalMapScreen(hospitals: _hospitals,));
        }else{
          showCustomToast(
            context: context,
            text: AppText().oopsYouDoNotHaveAPlanYetPickOneToUnlockThisFeature,
            color: AppColors.red,
          );

        }
        },
      ),

      body: ListView.builder(
        itemCount: _hospitals.length,
        itemBuilder: (context, index) {
          final hospital = _hospitals[index];

          return GestureDetector(
            onTap: () {
              if (widget.isAdmin != true) {
                NavigatorClass.navigateToNextScreen(
                  context,
                  DetailsScreen(
                    WhatIsThisScreen: 'Hospital',
                    index: index,
                    hospital: _hospitals,
                      isSubscribed:widget.isSubscribe
                  ),
                  onReturn: () {
                    _fetchHospitals(widget.isAdmin);
                  },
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
                      child: hospital!.img?.data != null
                          ? Image.memory(
                        base64Decode(hospital!.img!.data!),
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
                            hospital.name.toString(),
                            style:  TextStyle(
                              fontSize: headerSize,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            hospital.services!.isNotEmpty
                                ? hospital.services!.last
                                : "No services listed",
                            style: TextStyle(
                              fontSize: subtextSize,
                              color: Colors.grey[700],
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),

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
                                  builder: (context) =>
                                      HospitalFormScreen(hospital: hospital),
                                ),
                              );
                              if (result == true) _fetchHospitals(widget.isAdmin);
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.redAccent),
                            onPressed: () async {
                              try {
                                final deleted = await _hospitalService
                                    .deleteHospital(hospital.sId.toString());
                                if (deleted) {
                                  setState(() {
                                    _hospitals.removeWhere((h) => h.sId == hospital.sId);
                                  });

                                  showCustomToast(
                                    context: context,
                                    text: "${hospital.name} ${AppText().deleted}",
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
            NavigatorClass.navigateToNextScreen(context, HospitalFormScreen(),onReturn: (){_fetchHospitals(widget.isAdmin);});
          },
          child: new Icon(Icons.add),
        ),
      ),
    );
  }
}
