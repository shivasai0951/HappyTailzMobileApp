import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:happy_tailz/models/grooming_model.dart';
import '../../Repo/grooming_service.dart';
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

import '../detailsScreen/details.dart';
import '../detailsScreen/mapsScreen.dart';
import '../forms/add_edit_groomingForm.dart';



class GroomingListScreen extends StatefulWidget {

  bool? isAdmin;
  bool? isSubscribed=true;
  GroomingListScreen ({ Key? key,required this.isAdmin ,this.isSubscribed}): super(key: key);
  @override
  _GroomingListScreenState createState() => _GroomingListScreenState();
}

class _GroomingListScreenState extends State<GroomingListScreen> {
  final GroomingService _groomingService = GroomingService();
  List<GroomingModel> _grooming = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchGrooming();
  }

  void _fetchGrooming() async {
    try {
      final List<GroomingModel> groomings = await _groomingService.getGrooming();
      setState(() {
        _grooming = groomings;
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
        title: AppText().grooming,
        textColor: Colors.black,
        onPressed: () { Navigator.pop(context); },
        backgroundColor: Colors.white,
        ),

      body: ListView.builder(
        itemCount: _grooming.length,
        itemBuilder: (context, index) {
          final grooming = _grooming[index];

          return GestureDetector(
            onTap: () {
              if (widget.isAdmin != true) {
                NavigatorClass.navigateToNextScreen(
                  context,
                  DetailsScreen(
                    WhatIsThisScreen: 'Grooming',
                    index: index,
                    grooming: _grooming,
                      isSubscribed:widget.isSubscribed
                  ),
                  onReturn: () {
                    _fetchGrooming();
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
                      child: grooming!.image?.data != null
                          ? Image.memory(
                        base64Decode(grooming!.image!.data!),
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
                            grooming.name.toString(),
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
                            grooming.services!.isNotEmpty
                                ? grooming.services!.last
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
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit, color: Colors.blue),
                            onPressed: () async {
                              final result = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => GroomingFormScreen(grooming: grooming),
                                ),
                              );

                              if (result == true) {
                                // Refresh the hospital list
                                _fetchGrooming();
                              }
                            },
                          ),
                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () async {
                              try {

                                final deleted = await _groomingService.deleteGrooming(grooming.sId.toString());
                                if (deleted) {
                                  setState(() {
                                    _grooming.removeWhere((h) => h.sId == grooming.sId);
                                  });
                                  showCustomToast(
                                    context: context,
                                    text: "${grooming.name} ${AppText().deleted} ",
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
            NavigatorClass.navigateToNextScreen(context, GroomingFormScreen(),onReturn: (){_fetchGrooming();});
          },
          child: new Icon(Icons.add),
        ),
      ),
    );
  }
}
