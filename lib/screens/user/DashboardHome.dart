import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../Repo/userDashboardrepo.dart';
import '../../models/userDashboardModel.dart';
import '../../utilities/app_colors.dart';
import '../../utilities/FontSizeProvider.dart';
import '../../utilities/NextScreen_Utility.dart';
import '../../utilities/widgets/custom_loader.dart';
import '../../utilities/widgets/custom_showToast.dart';

import 'package:provider/provider.dart';

import '../CommonScreens/breedingPetsList.dart';
import '../CommonScreens/groomingList.dart';
import '../CommonScreens/hospitalsList.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:intl/intl.dart';

import '../CommonScreens/walkingrequest.dart';

class UserHome extends StatefulWidget {
  const UserHome({super.key});

  @override
  State<UserHome> createState() => _UserHomeState();
}

class _UserHomeState extends State<UserHome> {

  final UserDashboardRepo userDashboardService = UserDashboardRepo();

  late Future<UseDashboardModel> userData;

  @override
  void initState() {
    super.initState();
    userData =  userDashboardService.getUserDashboardData();
  }

    @override
    Widget build(BuildContext context) {
      double headerSize = Provider.of<FontSizeProvider>(context).headerSize;
      double subtextSize = Provider.of<FontSizeProvider>(context).subtextSize;
      return Scaffold(
        backgroundColor: AppColors.white,
        body: FutureBuilder<UseDashboardModel>(
        future: userData,
        builder:(BuildContext context, AsyncSnapshot<UseDashboardModel> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const GifLoader();
          } else if (snapshot.hasError) {
            return ErrorLoader(); // Show error message
          } else if (snapshot.hasData) {


            final days = snapshot.data?.walkingRequests?.current?.days ?? [];


            return Padding(
              padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
              child:  SingleChildScrollView(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // 📸 Image Slider
                    CarouselSlider(
                      items: [
                        "assets/images/add_one.jpg",
                        "assets/images/add_three.jpg",
                        "assets/images/add_two.jpg",
                      ].map((imagePath) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            imagePath,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        );
                      }).toList(),
                      options: CarouselOptions(
                        height: 180,
                        autoPlay: true,
                        enlargeCenterPage: true,
                        viewportFraction: 1,
                      ),
                    ),

                    const SizedBox(height: 10),


                    if(snapshot.data!.hasPlan==true)
                    Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    margin: const EdgeInsets.all(10),
                    child: Container(
                      width: double.infinity,
                      decoration:  BoxDecoration(
                        gradient: LinearGradient(
                          colors: [

                            AppColors.orange,
                            AppColors.buttonColor,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: const BorderRadius.only(

                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            offset: Offset(0, 6),
                            blurRadius: 12,
                          ),
                        ],
                      ), // 👈 Makes the Card full width
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Duration: ${snapshot.data!.plan!.durationDays} days",
                                  style:  TextStyle(fontSize: headerSize,color: AppColors.white,),
                                ),
                                Text(
                                  "₹${snapshot.data!.plan!.price}",
                                  style:  TextStyle(
                                      fontSize: headerSize+2, fontWeight: FontWeight.bold,color: AppColors.white),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Start Date:", style: TextStyle(color: AppColors.white,fontSize:subtextSize,)),
                                Text(formatDate(snapshot.data!.plan!.startDate.toString()),style: TextStyle(fontSize:subtextSize,color: AppColors.white),)
                              ],
                            ),
                            const SizedBox(height: 6),

                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "Days Left: ${snapshot.data!.plan!.daysLeft}",
                                    style:  TextStyle(fontSize:headerSize, fontWeight: FontWeight.bold,color: AppColors.white),
                                    overflow: TextOverflow.ellipsis, // avoids overflow
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Flexible(
                                  fit: FlexFit.loose,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                                    decoration: BoxDecoration(
                                      color: snapshot.data!.plan!.status == 'active'
                                          ? Colors.green.withOpacity(0.2)
                                          : Colors.red.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          snapshot.data!.plan!.status == 'active'
                                              ? Icons.check_circle
                                              : Icons.cancel,
                                          color: snapshot.data!.plan!.status == 'active'
                                              ? Colors.green
                                              : Colors.red,
                                          size: 18,
                                        ),
                                        const SizedBox(width: 6),
                                        Flexible(
                                          child: Text(
                                            " ${snapshot.data!.plan!.status.toString().toUpperCase()}",
                                            style: TextStyle(
                                              fontSize: subtextSize,
                                              color: snapshot.data!.plan!.status == 'active'
                                                  ? Colors.green
                                                  : Colors.red,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),
                            const SizedBox(height: 10),

// ✅ Expansion for Days List
                            ExpansionTile(
                              title: Text(
                                "Walking information",
                                style: TextStyle(
                                  fontSize: headerSize,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.white,
                                ),
                              ),
                              trailing: const Icon(Icons.arrow_drop_down,color: AppColors.white,),
                              collapsedShape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                                side: BorderSide(color: Colors.white),
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              childrenPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),

                              children: [
                                ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: snapshot.data!.walkingRequests!.current?.days!.length,
                                  itemBuilder: (context, index) {
                                    final day = snapshot.data!.walkingRequests?.current?.days![index];

                                    return Container(
                                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                      margin: const EdgeInsets.only(bottom: 10),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Colors.black12,
                                            blurRadius: 4,
                                            offset: Offset(0,2),
                                          )
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          // ✅ Date formatted
                                          Text(
                                            formatDate(day?.date.toString()??""),
                                            style: TextStyle(fontSize: subtextSize, fontWeight: FontWeight.w600),
                                          ),

                                          // ✅ Status
                                          Container(
                                            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                                            decoration: BoxDecoration(
                                              color: _getSubStatusBGColor(day?.status??""),
                                              borderRadius: BorderRadius.circular(6),
                                            ),
                                            child: Text(
                                              day?.status.toString().toUpperCase()??"",
                                              style: TextStyle(
                                                fontSize: subtextSize,
                                                color: _getSubStatusColor(day?.status),
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),


                            const SizedBox(height: 10),
                            if (snapshot.data!.plan!.isActive == false)
                              ElevatedButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.auto_awesome),
                                label: const Text("Renew Plan"),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),


                    if(snapshot.data!.hasPlan==false)
                      const SizedBox(height: 10),
                    if(snapshot.data!.hasPlan==false)
                      Container(
                          width: double.infinity,

                          child:ElevatedButton.icon(
                            onPressed: () {
                              NavigatorClass.navigateToNextScreen(
                                  context,
                                  PlansScreen(),onReturn: (){ userData =  userDashboardService.getUserDashboardData();}
                              );
                            },
                            icon: const Icon(Icons.auto_awesome,color: AppColors.white,),
                            label:  Text("Plan Details",style: TextStyle(color: AppColors.white),),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.buttonColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                      ),


                    const SizedBox(height: 12),

                    Card(
                      elevation: 5,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      margin: const EdgeInsets.all(5),
                      child: SizedBox(
                        width: double.infinity, // 👈 Makes the Card full width
                        child: Column(

                          children: [
                            SizedBox(height: 10,),
                         Text(
                              "Services",
                              style: TextStyle(fontSize: headerSize, fontWeight: FontWeight.bold),
                           ),
                            Padding(
                                padding: const EdgeInsets.all(10),
                                child:   GridView.count(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(), // optional if inside ScrollView
                                  crossAxisCount: 2, // 2 cards per row
                                  childAspectRatio: 240 / 200, // width/height ratio
                                  children: [
                                    _buildServiceCard("assets/images/Hospitals.png","Hospitals",0,headerSize,snapshot.data!.hasPlan),
                                    _buildServiceCard("assets/images/walking.png","Walking",1,headerSize,snapshot.data!.hasPlan),
                                    _buildServiceCard("assets/images/grooming.png","Grooming",2,headerSize,snapshot.data!.hasPlan),
                                    _buildServiceCard("assets/images/breeding.png","Breeding",3,headerSize,snapshot.data!.hasPlan),
                                  ],
                                )
                            ),
                          ],
                        )
                      ),
                    ),

                  ],
                ),
              ),
            ); // Display the fetched data
          } else {
            return Text('No data'); // Handle cases where no data is returned
          }
        },
      ),

      );
    }


  Widget _buildServiceCard(String imagePath, String title, int index, var fontSize, bool? isPlanActive) {
    return GestureDetector(
      onTap: () {
        ///hospital
        if (index == 0) {
          NavigatorClass.navigateToNextScreen(
            context,
            HospitalListScreen(isAdmin: false,isSubscribe:isPlanActive),
          );
        }
        ///walking
        else if (index == 1) {
          if(isPlanActive==false){
            NavigatorClass.navigateToNextScreen(
              context,
                const PlansScreen(),onReturn: (){ userData =  userDashboardService.getUserDashboardData();}
            );
          }else{
            showCustomToast(
              context: context,
              text: "You already have running plan!",
              color: AppColors.green,
            );
          }
        }
        ///grooming
        else if (index == 2) {
          NavigatorClass.navigateToNextScreen(
            context,
            GroomingListScreen(isAdmin: false,isSubscribed:isPlanActive),

          );
        }
        ///breeding
        else if (index == 3) {
          NavigatorClass.navigateToNextScreen(
            context,
            BreedingPetsList(isAdmin: false,isSubscribed:isPlanActive),
          );
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 🖼️ Image Card
          Container(
            width: 120,
            height: 80,
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade400, width: 2),
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 6,
                  offset: const Offset(2, 4),
                ),
              ],
            ),
          ),

          // 📝 Text Below the Image
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style:  TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
                fontSize: fontSize,
              ),
            ),
          ),
        ],
      ),
    );
  }




  String formatDate(String? date) {
    if (date == null) return "-";
    try {
      return DateFormat('dd/MMM/yyyy, hh:mm a').format(DateTime.parse(date));
    } catch (e) {
      return date;
    }
  }

  Color _getSubStatusBGColor(String? status) {
    switch (status?.toLowerCase()) {

      case "pending":
        return Colors.orange.withOpacity(.2);
      case "done":
        return Colors.green.withOpacity(.2);
      case "skipped":
        return Colors.red.withOpacity(.2);
      case "missed":
        return Colors.red.withOpacity(.2);
      default:
        return Colors.grey;
    }
  }

  Color _getSubStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case "pending":
        return Colors.orange;
      case "done":
        return Colors.green;
      case "skipped":
        return Colors.red;
      case "missed":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
  }