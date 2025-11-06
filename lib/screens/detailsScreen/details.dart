import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:happy_tailz/utilities/app_colors.dart';
import '../../constant/appText.dart';
import '../../models/BreedingPetsModel.dart';
import '../../models/grooming_model.dart';
import '../../utilities/FontSizeProvider.dart';
import 'package:happy_tailz/models/hospital_model.dart';
import 'package:provider/provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../utilities/widgets/custom_appbar.dart';
import '../../utilities/widgets/custom_showToast.dart';


class DetailsScreen extends StatefulWidget {
  List<HospitalModel>? hospital;
  List<GroomingModel>? grooming;
  List<PetsObj>? breeding;
  String? WhatIsThisScreen;
  int index;
  bool? isAdmin=false;
  bool? isSubscribed=true;
   DetailsScreen({this.hospital,this.grooming,this.isAdmin,this.breeding,required this.WhatIsThisScreen,required this.index,this.isSubscribed});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  Widget build(BuildContext context) {

    double headerSize =  Provider.of<FontSizeProvider>(context).headerSize;
    double subtextSize = Provider.of<FontSizeProvider>(context).subtextSize;

    ///hospital Details
    if(widget.WhatIsThisScreen.toString().trim() == "Hospital"){
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: CustomAppbar(
          title: widget.hospital![widget.index].name.toString(),
          onPressed: () { Navigator.pop(context); },
          backgroundColor: Colors.white,
          textColor: Colors.black,),
        body: ListView(
          children: [

            Image.memory(
              base64Decode(widget.hospital![widget.index].img!.data.toString()),
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.cover,
            ),

            Padding(padding: const EdgeInsets.fromLTRB(16, 5, 16, 5),child:   Text(widget.hospital![widget.index].description.toString(),style: TextStyle(fontSize: subtextSize),),),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 5, 16, 5),
              child: ExpansionTile(
                title: Text(
                  "Services",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: headerSize,
                  ),
                ),
                children: [
                  if (widget.hospital![widget.index].services != null &&
                      widget.hospital![widget.index].services!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: widget.hospital![widget.index].services!.map((service) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                              children: [
                                const Icon(Icons.check_circle,
                                    color: AppColors.buttonColor, size: 18),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    service,
                                    style:  TextStyle(
                                      fontSize: subtextSize,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    )
                  else
                    const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text(
                        "No services available",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 5, 16, 5),
              child: ExpansionTile(
                title: Text(
                  "Availability",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: headerSize,
                  ),
                ),
                children: [
                  if (widget.hospital![widget.index].availability != null &&
                      widget.hospital![widget.index].availability!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: widget.hospital![widget.index].availability!.map((service) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                              children: [
                                const Icon(Icons.access_time_outlined,
                                    color: AppColors.orange, size: 18),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    service,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    )
                  else
                     Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text(
                        "No time available",
                        style: TextStyle(color: Colors.grey,fontSize: subtextSize),
                      ),
                    ),
                ],
              ),
            ),


            Padding(padding: const EdgeInsets.fromLTRB(16, 5, 16, 5),child:  Row(
              children: [
                const Icon(Icons.phone,
                    color: AppColors.buttonColor, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    maskNumber(widget.hospital![widget.index].phone.toString(),widget.isSubscribed),
                    style:  TextStyle(
                      fontSize: subtextSize,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
            ),

            Padding(padding: const EdgeInsets.fromLTRB(16, 10, 16, 5),child:   Text(" ${widget.hospital![widget.index].address.toString()}",style: TextStyle(fontSize: subtextSize),),),

          ],
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              // Button 1
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    if(widget.isSubscribed==true){
                      openMap(widget.hospital![widget.index].address.toString());
                    }else{
                      showCustomToast(
                        context: context,
                        text:AppText().oopsYouDoNotHaveAPlanYetPickOneToUnlockThisFeature,
                        color: AppColors.red,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.orange, // 🔵 button color
                    foregroundColor: Colors.white, // text color
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12), // 🌐 rounded corners
                    ),
                  ),
                  child: Icon(Icons.directions,color: AppColors.black,)
                ),
              ),

              const SizedBox(width: 12), // space between buttons

              // Button 2
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    if(widget.isSubscribed==true){
                      openContact(widget.hospital![widget.index].phone.toString());
                    }else{
                      showCustomToast(
                        context: context,
                        text: AppText().oopsYouDoNotHaveAPlanYetPickOneToUnlockThisFeature,
                        color: AppColors.red,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonColor, // 🟢 button color
                    foregroundColor: Colors.white, // text color
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Icon(Icons.phone,),
                ),
              ),
            ],
          ),
        ),

      );
    }
    ///grooming Details
    else if(widget.WhatIsThisScreen.toString().trim() == "Grooming"){
      final item = widget.grooming![widget.index];
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: CustomAppbar(
          title: widget.grooming![widget.index].name.toString(),
          onPressed: () { Navigator.pop(context); },
          backgroundColor: Colors.white,
          textColor: Colors.black,),
        body: ListView(
          children: [

            // 🖼️ Hero Image Banner
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
              child: Image.memory(
                base64Decode(item.image!.data.toString()),
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height / 2.3,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 16),

            // 🧾 Price Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // 💰 Price and Old Price
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "₹${item.price}",
                        style: TextStyle(
                          fontSize: headerSize + 6,
                          fontWeight: FontWeight.bold,
                          color: AppColors.buttonColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        "₹${(int.parse(item.price.toString()) * 1.25).toStringAsFixed(0)}",
                        style: TextStyle(
                          fontSize: headerSize,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),

                  // 🔥 Discount Badge (Right Side)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.buttonColor.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "25% OFF",
                      style:  TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: subtextSize,
                      ),
                    ),
                  ),
                ],
              ),
            ),


            const SizedBox(height: 8),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.book_rounded, color:AppColors.buttonColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item.description ?? "-",
                      style:  TextStyle(fontSize: subtextSize),
                    ),
                  ),
                ],
              ),
            ),

            // ⏱ Duration + 📍 Address
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Row(
                children: [
                  const Icon(Icons.timer, color: AppColors.orange),
                  const SizedBox(width: 8),
                  Text(
                    "Duration: ${item.durationMinutes} mins",
                    style:  TextStyle(fontSize: subtextSize),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.location_on, color:AppColors.buttonColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item.address ?? "No address available",
                      style:  TextStyle(fontSize: subtextSize),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.phone, color:AppColors.orange),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(maskNumber(item.contact?? "-",widget.isSubscribed),
                      style:  TextStyle(fontSize: subtextSize),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // 💅 Services List (ExpansionTile)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      offset: const Offset(0, 2),
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: ExpansionTile(
                  tilePadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  childrenPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  title: Text(
                    "Included Services",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: headerSize,
                    ),
                  ),
                  children: [
                    if (item.services != null && item.services!.isNotEmpty)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: item.services!.map<Widget>((service) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Row(
                              children: [
                                 Icon(Icons.check_circle,
                                    color: AppColors.orange, size: 18),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    service.toString(),
                                    style:  TextStyle(
                                      fontSize: subtextSize,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      )
                    else
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          "No services available",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),



          ],
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [

              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    if(widget.isSubscribed==true){
                      openMap(widget.grooming![widget.index].address.toString());
                    }else{
                      showCustomToast(
                        context: context,
                        text: AppText().oopsYouDoNotHaveAPlanYetPickOneToUnlockThisFeature,
                        color: AppColors.red,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.orange, // 🔵 button color
                    foregroundColor: Colors.white, // text color
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12), // 🌐 rounded corners
                    ),
                  ),
                  child: Icon(Icons.directions,color: Colors.black,)
                ),
              ),

              const SizedBox(width: 12), // space between buttons

              // Button 2
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    if(widget.isSubscribed==true){
                     if(widget.grooming![widget.index].contact.toString().trim().length<5){
                       showCustomToast(
                         context: context,
                         text: "Oops! ${widget.grooming![widget.index].name.toString()} is not provided contact",
                         color: AppColors.red,
                       );
                     }else{
                       openContact(widget.grooming![widget.index].contact.toString());
                     }
                    }else{
                      showCustomToast(
                        context: context,
                        text: AppText().oopsYouDoNotHaveAPlanYetPickOneToUnlockThisFeature,
                        color: AppColors.red,
                      );
                    }

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonColor, // 🟢 button color
                    foregroundColor: Colors.white, // text color
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Icon(Icons.phone)
                ),
              ),
            ],
          ),
        ),

      );
    }
    ///breeding Details
    else if(widget.WhatIsThisScreen.toString().trim() == "Breeding"){
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: CustomAppbar(
          title: widget.breeding![widget.index].name.toString(),
          onPressed: () { Navigator.pop(context); },
          backgroundColor: Colors.white,
          textColor: Colors.black,),
        body: ListView(
          children: [
            // 🖼️ Pet Image (top half of the screen)
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              child: Image.memory(
                base64Decode(widget.breeding![widget.index].image!.data.toString()),
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height / 2,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 16),

            // 🐾 Pet Info Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          widget.breeding![widget.index].name.toString(),
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const Divider(height: 24),

                      _infoRow(Icons.pets, "Species",
                          widget.breeding![widget.index].species.toString()),
                      _infoRow(Icons.cake, "Age",
                          "${widget.breeding![widget.index].age.toString()} year"),
                      _infoRow(Icons.wc, "Gender",
                          widget.breeding![widget.index].gender.toString()),
                      _infoRow(Icons.category, "Breed",
                          widget.breeding![widget.index].breed.toString()),

                      if(widget.isAdmin==true)
                      ExpansionTile(title: Text("owner info"),
                      children:[
                        _infoRow(Icons.person, "owner name", widget.breeding![widget.index].owner!.name.toString()),
                        _infoRow(Icons.email, "email", widget.breeding![widget.index].owner!.email.toString()),
                        _infoRow(Icons.phone, "Contact", widget.breeding![widget.index].owner!.contact.toString()),
                        _infoRow(Icons.location_on, "address", widget.breeding![widget.index].owner!.address.toString()),
                      ]
                      ),

                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),



      );
    }
    ///else
    else{
      return Scaffold(
        backgroundColor: AppColors.white,
      );
    }

  }
}

///  Open contact (dial a phone number)
Future<void> openContact(String phoneNumber) async {
  final Uri uri = Uri(scheme: 'tel', path: phoneNumber);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri);
  } else {
    throw 'Could not open phone dialer';
  }
}

///  Open Google Maps with an address
Future<void> openMap(String address) async {
  final Uri uri = Uri.parse('https://www.google.com/maps/search/?api=1&query=$address');
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } else {
    throw 'Could not open Google Maps';
  }
}

Widget _infoRow(IconData icon, String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      children: [
        Icon(icon, color: AppColors.buttonColor, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            "$label : $value",
            style: const TextStyle(fontSize: 16, color: Colors.black87),
          ),
        ),
      ],
    ),
  );
}


String maskNumber(String number, bool? condition) {
  if (condition!) return number;

  if (number.length <= 6) return number; // too short to mask safely

  final start = number.substring(0, 3);
  final end = number.substring(number.length - 3);
  final masked = 'X' * (number.length - 6);

  return '$start$masked$end';
}


