import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../Repo/adminDashboardRepo.dart';
import '../../models/AdminDashboardModel.dart';
import '../../models/PlanStatsModel.dart';
import '../../utilities/app_colors.dart';
import '../../utilities/widgets/Custom_userPopup.dart';
import '../../utilities/widgets/custom_button.dart';
import '../../utilities/FontSizeProvider.dart';
import '../../utilities/NextScreen_Utility.dart';
import '../../utilities/widgets/custom_button.dart';
import '../../utilities/widgets/custom_loader.dart';
import '../../utilities/widgets/custom_textfield.dart';

import 'package:provider/provider.dart';


class AdminHome extends StatefulWidget {
  const AdminHome({super.key});

  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {

  final AdminDashboardRepo adminDashboardService = AdminDashboardRepo();

  late Future<AdminDashboardModel> adminData;

  @override
  void initState() {
    super.initState();
    adminData =  adminDashboardService.getAdminDashboardData();
  }

  @override
  Widget build(BuildContext context) {

    double headerSize = Provider.of<FontSizeProvider>(context).headerSize;
    double subtextSize = Provider.of<FontSizeProvider>(context).subtextSize;


    String selectedPeriod = 'day';
    PlanStatsModel? planStats;
    bool isLoading = false;
    String? error;

    Future<void> fetchData() async {
      print("clicked");
      setState(() {
        isLoading = true;
        error = null;
      });

      try {
        final data = await adminDashboardService.getPlanStats(selectedPeriod);
        setState(() {
          planStats = data;
        });
        print(data);
      } catch (e) {
        setState(() {
          error = e.toString();
        });
        print(e.toString());
      } finally {
        setState(() {
          isLoading = false;
        });
      }
    }



    return Scaffold(
      backgroundColor: AppColors.white,
      body: FutureBuilder<AdminDashboardModel>(
        future: adminData,
        builder:(BuildContext context, AsyncSnapshot<AdminDashboardModel> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const GifLoader();
          } else if (snapshot.hasError) {
            return Text('Error: ${snapshot.error}'); // Show error message
          } else if (snapshot.hasData) {
            return Padding(
              padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
              child: ListView(
                children: [

                  Card(
                    color: AppColors.buttonColor,
                    elevation: 10,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min, // 👈 key line — makes it dynamic height
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Overview",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: headerSize,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),

                          /// 3 boxes in one row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildStatBox("Users", snapshot.data!.users!.byRole!.user.toString(), subtextSize),
                              _buildStatBox("Subscriptions", snapshot.data!.subscriptions!.active.toString(), subtextSize),
                            ],
                          ),
                          SizedBox(height: 16,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildStatBox("Pets", snapshot.data!.pets!.total.toString(), subtextSize),
                              _buildStatBox("Walk Requests", snapshot.data!.walkingRequests!.total.toString(), subtextSize),
                            ],
                          ),

                          const SizedBox(height: 16),

                          /// Recent Logins List
                          Text(
                            "Recent Logins",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: subtextSize + 2,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            height: 80,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: snapshot.data!.users!.recent!.length ?? 0,
                              itemBuilder: (context, index) {
                                final user = snapshot.data!.users!.recent![index];
                                return GestureDetector(
                                  child: Container(
                                    width: 100,
                                    margin: const EdgeInsets.only(right: 12),
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.person, color: Colors.white, size: 30),
                                        const SizedBox(height: 4),
                                        Text(
                                          user.name ?? "User",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(color: Colors.white, fontSize: subtextSize - 1),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                  onTap: (){
                                    showUserPopup(context,snapshot.data!.users!.recent,index);
                                  },
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 16),


                          /// Recent Logins List
                          Text(
                            "Plan Status",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: subtextSize + 2,
                              fontWeight: FontWeight.w600,
                            ),
                          ),



                        ],
                      ),
                    ),
                  ),

                  PlanStatsCard()


                ],
              ),
            ); // Display the fetched data
          } else {
            return Text('No data'); // Handle cases where no data is returned
          }
        },
      )
    );
  }



  Widget _buildStatBox(String title, String value, double fontSize) {
    return Expanded(
      child: Container(
        height: 70,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              style: TextStyle(
                color: Colors.white,
                fontSize: fontSize + 4,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              maxLines: 1,
              style: TextStyle(color: Colors.white70, fontSize: fontSize),
            ),
          ],
        ),
      ),
    );
  }




}


class PlanStatsCard extends StatefulWidget {
  const PlanStatsCard({Key? key}) : super(key: key);

  @override
  State<PlanStatsCard> createState() => _PlanStatsCardState();
}

class _PlanStatsCardState extends State<PlanStatsCard> {
  final AdminDashboardRepo adminDashboardService = AdminDashboardRepo();
  String selectedPeriod = 'day';
  PlanStatsModel? planStats;
  bool isLoading = false;
  String? error;

  Future<void> fetchData() async {
    setState(() {
      isLoading = true;
      error = null;
    });

    try {
      final data = await adminDashboardService.getPlanStats(selectedPeriod);
      setState(() {
        planStats = data;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 Dropdown + Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DropdownButton<String>(
                  value: selectedPeriod,
                  items: const [
                    DropdownMenuItem(value: 'day', child: Text('Day')),
                    DropdownMenuItem(value: 'week', child: Text('Week')),
                    DropdownMenuItem(value: 'month', child: Text('Month')),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedPeriod = value!;
                    });
                  },
                ),
                ElevatedButton.icon(
                  onPressed: fetchData,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.search, color: Colors.white),
                  label: const Text(
                    'Search',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// 🔹 Loading / Error / Data UI
            if (isLoading)
         const Center(
        child: CircularProgressIndicator(),
    )
            else if (error != null)
              Text(
                'Error: $error',
                style: const TextStyle(color: Colors.red),
              )
            else if (planStats != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("📅 Period: ${planStats!.period}",
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text("🧾 Total: ${planStats!.total}"),
                    Text("👤 Unique Users: ${planStats!.totalUniqueUsers}"),
                    const SizedBox(height: 10),
                    const Text(
                      "Plan Breakdown:",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.black54),
                    ),
                    const SizedBox(height: 8),

                    /// Plans List
                    ...planStats!.byPlan!.map((plan) {
                      return Card(
                        color: Colors.blue.shade50,
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          title: Text(plan.plan ?? ""),
                          subtitle: Text("Users: ${plan.uniqueUsers}"),
                          trailing: Text(
                            "Count: ${plan.count}",
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      );
                    }),
                  ],
                )
              else
                const Text("Select a period and click search."),
          ],
        ),
      ),
    );
  }
}







