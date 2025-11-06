import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:happy_tailz/utilities/app_colors.dart';
import 'package:intl/intl.dart';
import '../../Repo/adminDashboardRepo.dart';
import '../../models/walkingRequestModel.dart';
import '../../utilities/NextScreen_Utility.dart';
import '../../utilities/widgets/custom_loader.dart';
import 'WalkingRequestDetailsScreen.dart';

class Admininfo extends StatefulWidget {
  const Admininfo({super.key});

  @override
  State<Admininfo> createState() => _AdmininfoState();
}

class _AdmininfoState extends State<Admininfo> {

  late Future<List<WalkingRequestModel>> _futureRequests;

  @override
  void initState() {
    super.initState();
    _futureRequests = AdminDashboardRepo().getWalkingRequestData();
  }

  String formatDate(String? date) {
    if (date == null) return "-";
    try {
      return DateFormat('dd/MMM/yyyy').format(DateTime.parse(date));
    } catch (e) {
      return date;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: FutureBuilder<List<WalkingRequestModel>>(
        future: _futureRequests,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const GifLoader();
          } else if (snapshot.hasError) {
            return ErrorLoader();
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No walking requests found"));
          }

          final requests = snapshot.data!;

          return ListView.builder(
            itemCount: requests.length,
            padding: const EdgeInsets.all(12),
            itemBuilder: (context, index) {
              final req = requests[index];//showRequestPopup
              return GestureDetector(
                onTap: (){
                  NavigatorClass.navigateToNextScreen(context,WalkingRequestDetailsScreen(request: req,),onReturn: (){ setState(() {
                    _futureRequests = AdminDashboardRepo().getWalkingRequestData();
                  });});
                },
                child:  Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                 Row(
                                   children: [
                                     const Icon(Icons.person, color: Colors.blueGrey),
                                     const SizedBox(width: 6),
                                     Text(
                                       req.user?.name ?? "Unknown User",
                                       style: const TextStyle(
                                         fontWeight: FontWeight.bold,
                                         fontSize: 16,
                                       ),
                                     ),
                                   ],
                                 ),
                                  SizedBox(height: 8,),
                                  Row(
                                    children: [
                                      const Icon(Icons.event, size: 18, color: Colors.grey),
                                      const SizedBox(width: 6),
                                      Text("Schedule : ${formatDate(req.scheduleAt)}"),
                                    ],
                                  ),

                                ],
                              )
                            ),
                            Chip(
                              label: Text(
                                statusText(req.status ?? "N/A"),
                                style: const TextStyle(color: Colors.white),
                              ),
                              backgroundColor: _getStatusColor(req.status),
                            ),
                          ],
                        ),




                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case "approved":
        return Colors.blue;
      case "pending":
        return Colors.yellow;
      case "rejected":
        return Colors.red;
      case "completed":
        return Colors.green;
      case "requested":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  String statusText(String? status){
    switch (status?.toLowerCase()) {
      case "approved":
        return "Approved";
      case "pending":
        return "Pending";
      case "rejected":
        return "Rejected";
        case "completed":
        return "Completed";
        case "requested":
        return "Requested";
      default:
        return "N/A";
    }
  }

}
