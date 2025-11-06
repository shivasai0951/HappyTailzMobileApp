import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../Repo/walkingRequestHistory_service.dart';
import '../../models/WalkingRequestHistoryModel.dart';
import '../../utilities/FontSizeProvider.dart';
import '../../utilities/app_colors.dart';
import '../../utilities/widgets/custom_loader.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class WalkingRequestList extends StatefulWidget {

  const WalkingRequestList({super.key});

  @override
  State<WalkingRequestList> createState() => _WalkingRequestListState();
}

class _WalkingRequestListState extends State<WalkingRequestList> {
  WalkingRequestHistoryService requestHistoryService =WalkingRequestHistoryService();
  List<WalkingRequestHistoryModel>? _HistoryDataList = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchPets();
  }

  void _fetchPets() async {
    try {
      final List<WalkingRequestHistoryModel> requestHistoryListObj = await requestHistoryService.fetchWalkingRequestHistory();
      setState(() {
        _HistoryDataList = requestHistoryListObj;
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


      body: ListView.builder(
        itemCount: _HistoryDataList!.length,
        itemBuilder: (context, index) {
          final singleHistoryRecord = _HistoryDataList![index];



          return walkingHistoryCard(singleHistoryRecord,headerSize,subtextSize);
        },
      ),

    );
  }
}


Widget walkingHistoryCard(singleHistoryRecord,headerTitleSize,subtitleSize) {
/// 🟢 Safe date formatter
  String formatDate(dynamic date) {
    if (date == null) return '--';
    try {
      var datetime= date.toString().substring(0, 10);
      return DateFormat('dd/MMM/yyyy').format(DateTime.parse(datetime));
    } catch (_) {
      return '--';
    }
  }



  final planName = singleHistoryRecord?.plan?.name ?? "No Plan";
  final statusText = (singleHistoryRecord?.status?.toString().toUpperCase() ?? "UNKNOWN");
  final price = singleHistoryRecord?.plan?.price?.toString() ?? '--';
  final petName = singleHistoryRecord?.pet?.name ?? "Unknown Pet";
  final location = singleHistoryRecord?.location ?? "No location";
  final scheduleAtDate = formatDate(singleHistoryRecord?.scheduleAt);
  final scheduleAtDateTime = formatDateFun(singleHistoryRecord?.scheduleAt);
  final days = singleHistoryRecord?.days ?? 0;

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

        title: ListTile(
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.red.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child:  const Icon(Icons.pets, color: AppColors.buttonColor, size: 28),
          ),
          title: Text(
            "$planName plan",
            style:  TextStyle(
              fontSize: headerTitleSize,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          subtitle: Row(
            children: [
              const Icon(Icons.date_range, size: 16, color: Colors.grey),
              const SizedBox(width: 6),
              Text(
                scheduleAtDate,
                style:  TextStyle(fontSize: subtitleSize, color: Colors.black87),
              ),
            ],
          ),
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(
              color: getStatusColor(singleHistoryRecord?.status?.toString().toLowerCase()),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.black.withOpacity(0.8),
                width: 1, // slimmer border
              ),
            ),
            constraints: const BoxConstraints(
              minWidth: 0,
            ),
            child: Text(
              (singleHistoryRecord?.status?.toString() ?? "UNKNOWN"),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: subtitleSize-1, // a bit smaller for compact look
              ),
            ),
          ),
        ),

        children: [
          const SizedBox(height: 4),

          // 🔹 Price
          Row(
            children: [
              const Icon(Icons.currency_rupee, size: 16, color: Colors.grey),
              const SizedBox(width: 6),
              Text(
                "Plan price : $price/-",
                style:  TextStyle(fontSize: subtitleSize, color: Colors.black87),
              ),
            ],
          ),
          const SizedBox(height: 4),

          // 🔹 Pet Name
          Row(
            children: [
              const Icon(Icons.pets, size: 16, color: Colors.grey),
              const SizedBox(width: 6),
              Text(
                "PetName :  $petName",
                style:  TextStyle(fontSize: subtitleSize, color: Colors.black87),
              ),
            ],
          ),
          const SizedBox(height: 4),

          // 🔹 Date
          Row(
            children: [
              const Icon(Icons.date_range, size: 16, color: Colors.grey),
              const SizedBox(width: 6),
              Text(
                "Started at : $scheduleAtDateTime",
                style:  TextStyle(fontSize: subtitleSize, color: Colors.black87),
              ),
            ],
          ),
          const SizedBox(height: 4),

          // 🔹 Location
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.location_on, size: 16, color: Colors.grey),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  "Address : $location",
                  style:  TextStyle(fontSize: subtitleSize, color: Colors.black87),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // ✅ Expansion for Days List
          ExpansionTile(
            title: Text(
              "Walking info",
              style: TextStyle(
                fontSize: headerTitleSize,
                fontWeight: FontWeight.bold,
                color: AppColors.orange,
              ),
            ),
            collapsedShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: BorderSide(color: Colors.orangeAccent),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            childrenPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),

            children: [
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: days!.length,
                itemBuilder: (context, index) {
                  final day = days![index];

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
                          formatDate(day.date.toString()),
                          style: TextStyle(fontSize: subtitleSize, fontWeight: FontWeight.w600),
                        ),

                        // ✅ Status
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                          decoration: BoxDecoration(
                            color: _getSubStatusBGColor(day.status),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            day.status.toUpperCase(),
                            style: TextStyle(
                              fontSize: subtitleSize,
                              color: _getSubStatusColor(day.status),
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

        ],
      )
    );
}

/// 🔹 Helper: Choose color for status
Color getStatusColor(String? status) {
  switch (status?.toLowerCase()) {
    case 'requested':
      return Colors.orangeAccent;
      case 'approved':
      return Colors.blue;
      case 'assigned':
      return Colors.deepOrangeAccent;
      case 'rejected':
      return Colors.redAccent;
      case 'cancelled':
      return Colors.redAccent;
    case 'completed':
      return AppColors.green;
    default:
      return Colors.grey;
  }
}

String formatDateFun(String? date) {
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
