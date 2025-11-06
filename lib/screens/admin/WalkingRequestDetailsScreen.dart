import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:happy_tailz/constant/appText.dart';
import 'package:happy_tailz/utilities/app_colors.dart';

import '../../models/walkingRequestModel.dart';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';

import '../../utilities/widgets/custom_appbar.dart';
import '../../utilities/widgets/custom_showToast.dart';
import '../../utilities/FontSizeProvider.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';


class WalkingRequestDetailsScreen extends StatefulWidget {
  final WalkingRequestModel request;

  const WalkingRequestDetailsScreen({Key? key, required this.request})
      : super(key: key);

  @override
  State<WalkingRequestDetailsScreen> createState() =>
      _WalkingRequestDetailsScreenState();
}

class _WalkingRequestDetailsScreenState
    extends State<WalkingRequestDetailsScreen> {
  late String selectedStatus;

  final List<String> statusOptions = [ 'requested', 'approved', 'assigned', 'completed', 'cancelled', 'rejected'];

  @override
  void initState() {
    super.initState();
    selectedStatus = widget.request.status ?? 'pending';
  }

  @override
  Widget build(BuildContext context) {
    double headerSize = Provider.of<FontSizeProvider>(context).headerSize;
    double subtextSize = Provider.of<FontSizeProvider>(context).subtextSize;
    return Scaffold(
      appBar: CustomAppbar(
        title: "Walking Request Details",
        onPressed: () { Navigator.pop(context); },
        backgroundColor: Colors.white,
        textColor: Colors.black,),
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// ---------------- USER DETAILS CARD ----------------
          Container(
          width: double.infinity, // full width
          margin: const EdgeInsets.only(bottom: 16),
          child: Card(
              color: AppColors.orange,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "User Details",
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Text("Name: ${widget.request.user?.name ?? '-'}"),
                    Text("Email: ${widget.request.user?.email ?? '-'}"),
                    Text("Role: ${widget.request.user?.role ?? '-'}"),
                    Text("Address: ${widget.request.location ?? '-'}"),
                  ],
                ),
              ),
            ),),

            /// ---------------- PET DETAILS CARD ----------------
        Container(
          width: double.infinity, // full width
          margin: const EdgeInsets.only(bottom: 16),
          child:  Card(
              color: AppColors.orange,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Pet Details",
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Text("Name: ${widget.request.pet?.name ?? '-'}"),
                    Text("Species: ${widget.request.pet?.species ?? '-'}"),
                    Text("Age: ${widget.request.pet?.age ?? '-'}"),
                    Text("Gender: ${widget.request.pet?.gender ?? '-'}"),
                  ],
                ),
              ),
            ),),


            /// ---------------- PLAN / SUBSCRIPTION DETAILS ----------------
        Container(
          width: double.infinity, // full width
          margin: const EdgeInsets.only(bottom: 16),
          child:  Card(
              color: AppColors.orange,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Subscription / Plan Details",
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Text("Plan Name: ${widget.request.plan?.name ?? '-'}"),
                    Text(
                        "Duration: ${widget.request.plan?.durationDays ?? '-'} days"),
                    Text("Price: \$${widget.request.plan?.price ?? '-'}"),
                  ],
                ),
              ),
            ),),

            /// ---------------- DAYS / SUBSCRIPTION DETAILS ----------------
            Card(
              color: AppColors.buttonColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 4,
              child:ExpansionTile(
                  title: Text(
                    "Walking info",
                    style: TextStyle(
                      fontSize: headerSize,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                  collapsedShape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: const BorderSide(color: Colors.white),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  childrenPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  trailing: Icon(Icons.arrow_drop_down,color: AppColors.white,),
                  children: [ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: widget.request!.days!.length,
                    itemBuilder: (context, index) {
                      final day = widget.request!.days![index];

                      return GestureDetector(
                        onTap: (){
                          print(day);
                          openDayEditDialog(context, day, widget.request.sId.toString(), index);
                        },
                        child: Container(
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
                                formatDate(day.date.toString()),
                                style: TextStyle(fontSize: subtextSize, fontWeight: FontWeight.w600),
                              ),

                              // ✅ Status
                              Container(
                                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                                decoration: BoxDecoration(
                                  color: _getSubStatusBGColor(day.status),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  day.status!.toUpperCase(),
                                  style: TextStyle(
                                    fontSize: subtextSize,
                                    color: _getSubStatusColor(day.status),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),])
            ),

            /// ---------------- STATUS DROPDOWN ----------------
            Card(
              color: AppColors.buttonColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Update Status",
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color:AppColors.white,),
                    ),
                    const SizedBox(height: 12),
                    DropdownButton<String>(
                      icon: Icon(Icons.arrow_drop_down_outlined,color: Colors.white,),
                      isExpanded: true,
                      value: selectedStatus,
                      dropdownColor: AppColors.black, // background color of dropdown
                     // style: TextStyle(color: AppColors.black), // color of selected value
                      items: statusOptions.map((e) {
                        return DropdownMenuItem<String>(
                          value: e,
                          child: Text(
                            e[0].toUpperCase() + e.substring(1),
                            style: const TextStyle(color: Colors.white), // color of items
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedStatus = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {

                          updateWalkingRequestStatus( context: context, status: widget.request!.status.toString(), dropdownValue: selectedStatus, id:widget.request!.sId.toString() ,);
                        },
                        child: const Text("Submit"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> updateWalkingRequestStatus({
  required BuildContext context,
  required String status,
  required String dropdownValue,
  required String id,
})
async {
  try {
    final url = "https://happytailz-9qf9.onrender.com/api/walkingrequests/$id/status";


    // 🔹 Make POST request
    final response = await http.post(
      Uri.parse(url)
        , headers: {
    "Content-Type": "application/json",
    "Authorization": "Bearer ${Hive.box('authBox').get('token')}",
    },
      body: '{"value": "$dropdownValue"}',
    );

    print(url);
    print(status);
    print(response.body!.toString());
    // 🔹 Handle response
    if (response.statusCode == 200) {

      showCustomToast(
        context: context,
        text: AppText().statusUpdatedSuccessfully,
        color: AppColors.green,
      );

      Navigator.pop(context);
    }
    else {
      debugPrint("❌ Error: ${response.statusCode} - ${response.body}");
      showCustomToast(
        context: context,
        text: "Error: ${response.reasonPhrase}",
        color: AppColors.red,
      );

    }
  } catch (e) {
    debugPrint("⚠️ Exception: $e");
    showCustomToast(
      context: context,
      text: "Something went wrong: $e",
      color: AppColors.red,
    );

  }
}

String formatDate(String? date) {
  if (date == null) return "-";
  try {
    return DateFormat('dd/MMM/yyyy, hh:mm a').format(DateTime.parse(date));
  } catch (e) {
    return date;
  }
}


Future<void> openDayEditDialog(BuildContext context, Days day, String id, int index) async {
  TextEditingController noteController = TextEditingController(text: day.note ?? "");

  List<String> statusOptions = ['pending', 'done', 'skipped', 'missed'];
  String selectedStatus = day.status ?? 'pending';

  await showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text("Update Day", style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// Date (Read Only)
            const Text("Date"),
            SizedBox(height: 5),
            TextField(
              controller: TextEditingController(
                text: day.date?.split("T")[0] ?? "",
              ),
              readOnly: true,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 12),

            /// Status Dropdown
            const Text("Status"),
            SizedBox(height: 5),
            DropdownButtonFormField<String>(
              value: selectedStatus,
              items: statusOptions.map((value) {
                return DropdownMenuItem(
                  value: value,
                  child: Text(value.toUpperCase()),
                );
              }).toList(),
              onChanged: (value) {
                selectedStatus = value!;
              },
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 12),

            /// Note
            const Text("Note"),
            SizedBox(height: 5),
            TextField(
              controller: noteController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter note",
              ),
            ),
          ],
        ),

        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),

          ElevatedButton(
            onPressed: () async {

              await updateDayAPI(
                id: id,
                index: index,
                status: selectedStatus,
                note: noteController.text.trim(),
                  Context:context
              );
              Navigator.pop(context);
            },
            child: const Text("Submit"),
          ),
        ],
      );
    },
  );
}



Future<void> updateDayAPI({
  required String id,
  required int index,
  required String status,
  required String note,
  required BuildContext Context
})
async {

  String url = "https://happytailz-9qf9.onrender.com/api/walkingrequests/$id/days/$index";

  var body = {
    "status": status,
    "note": note
  };

  final response = await http.patch(
    Uri.parse(url),
    headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${Hive.box('authBox').get('token')}",
    },
    body: jsonEncode(body),
  );

  if (response.statusCode == 200) {
    print("Updated Successfully ✅");
    showCustomToast(
      context: Context,
      text: AppText().statusUpdatedSuccessfully,
      color: AppColors.green,
    );
    Navigator.of(Context).pop();
  } else {
    print("Update Failed ❌ ${response.body}");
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

