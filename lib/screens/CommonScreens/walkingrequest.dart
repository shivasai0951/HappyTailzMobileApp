import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:happy_tailz/constant/appText.dart';
import 'package:happy_tailz/screens/CommonScreens/petsList.dart';
import 'package:happy_tailz/utilities/app_colors.dart';
import 'package:http/http.dart' as http;
import 'package:hive/hive.dart';
import '../../Repo/Profile_service.dart';
import '../../constant/ConstantUrl.dart';
import '../../models/profile_model.dart';
import '../../utilities/NextScreen_Utility.dart';
import '../../utilities/custom_datepicker.dart';
import '../../utilities/getCurrentLocationText.dart';
import '../../utilities/widgets/custom_appbar.dart';
import '../../utilities/widgets/custom_button.dart';
import '../../utilities/widgets/custom_loader.dart';
import '../../utilities/widgets/custom_showToast.dart';
import '../user/UserDashboard.dart';


class PlansScreen extends StatefulWidget {
  const PlansScreen({Key? key}) : super(key: key);

  @override
  State<PlansScreen> createState() => _PlansScreenState();
}

class _PlansScreenState extends State<PlansScreen> {
  List plans = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchPlans();
  }

  Future<void> fetchPlans() async {
    try {
      final res = await http.get(Uri.parse(ConstantUrl().plans));
      if (res.statusCode == 200) {
        setState(() {
          plans = jsonDecode(res.body);
          loading = false;
        });
      } else {
        throw Exception('Failed to load plans');
      }
    } catch (e) {
      debugPrint('Error: $e');
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: "Select a plan",
        onPressed: () { Navigator.pop(context); },
        backgroundColor: Colors.white,
        textColor: Colors.black,),
      backgroundColor: AppColors.white,
      body: loading
          ? const GifLoader()
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: plans.length,
        itemBuilder: (context, index) {
          final plan = plans[index];
          return Card(
            color: getRandomColor(),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(plan['name'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  '₹${plan['price']} (was ₹${plan['oldPrice']})\n'
                      'Duration: ${plan['durationDays']} days\n'
                      'Discount: ${plan['discount']}%',
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FormScreen(selectedPlan: plan),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}



class FormScreen extends StatefulWidget {
  final Map<String, dynamic> selectedPlan;
  const FormScreen({Key? key, required this.selectedPlan}) : super(key: key);

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final TextEditingController locationController = TextEditingController();
  final TextEditingController notesController = TextEditingController();
  final TextEditingController contact = TextEditingController();
  DateTime? selectedDate;
  String? selectedPet;
  bool loading = false;
  bool petsLoading = true;
  List pets = [];

  @override
  void initState() {
    super.initState();
    fetchPets();
  }

  /// 🔹 Fetch pets from API
  Future<void> fetchPets() async {
    try {
      final res = await http.get(Uri.parse(ConstantUrl().breeding), headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Hive.box('authBox').get('token')}",
      });
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        setState(() {
          pets = data;
          petsLoading = false;
        });
        fetchUseProfile();
      } else {
        throw Exception('Failed to load pets');
      }
    } catch (e) {
      debugPrint('Error fetching pets: $e');
      setState(() => petsLoading = false);
    }
  }
  profileModel? _profileobj;
  String? _error;
  final ProfileService _profileService = ProfileService();


  Future<void> fetchUseProfile()async {
    try{
      final result = await _profileService.getProfile();

      if (result['success']) {
        setState(() {
          _profileobj = profileModel.fromJson(result['data']); // ✅ Parse into model
          contact.text=_profileobj!.contact.toString();
        });
      } else {
        setState(() {
          _error = result['message'];

        });
      }
    }catch(e){

    }
  }

  /// 🔹 Submit walking request
  Future<void> submitRequest() async {
    if (selectedPet == null || selectedDate == null || locationController.text.isEmpty) {
      showCustomToast(
        context: context,
        text: "Please fill all fields.",
        color: AppColors.red,
      );
      return;
    }

    setState(() => loading = true);

    final body = {
      "pet": selectedPet!,
      "plan": widget.selectedPlan["_id"],
      "scheduleAt": selectedDate!.toIso8601String(),
      "location": locationController.text,
      "notes": notesController.text
    };

    try {
      final res = await http.post(
        Uri.parse(ConstantUrl().walkingRequestAdmin), headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${Hive.box('authBox').get('token')}",
      },
        body: jsonEncode(body),
      );

      if (res.statusCode == 200 || res.statusCode == 201) {
        showCustomToast(
          context: context,
          text: AppText().planCreatedAwaitingTeamReviewForApproval,
          color: AppColors.green,
        );
        NavigatorClass.navigateToFinalScreen(
            context, const UserDashboard());

      } else {
        showCustomToast(
          context: context,
          text: "Failed: ${res.body}.",
          color: AppColors.red,
        );

      }
    } catch (e) {
      showCustomToast(
        context: context,
        text: "Failed: $e.",
        color: AppColors.red,
      );
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final plan = widget.selectedPlan;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppbar(
        title: "Book ${plan['name']} Plan",
        onPressed: () { Navigator.pop(context); },
        backgroundColor: Colors.white,
        textColor: Colors.black,),
      body: petsLoading
          ? const GifLoader()
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔹 Plan Info Card
            Card(
              color: Colors.blue.shade50,
                elevation: 3,
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                    color: Colors.black,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
              child: Container(
                width: MediaQuery.of(context).size.width-10,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(plan['name'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      SizedBox(height: 5,),
                      Text('₹${plan['price']} (was ₹${plan['oldPrice']})'),
                      Row(
                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       children: [
                         Text('Duration: ${plan['durationDays']} days'),
                       Container(
                         color: Colors.red.shade200,
                         child:  Padding(
                           padding: EdgeInsets.all(5),
                           child:  Text('Discount: ${plan['discount']}%',style: const TextStyle(fontWeight: FontWeight.bold),),
                         )
                       )
                       ],
                     ),

                          SizedBox(height: 5,),
                          Text(AppText().planSubmittedForReviewAssignedRefundsTakeDaysThankYouForUsingHappyTailz,
                              style: TextStyle(fontSize: 14,color: Colors.grey[700]),maxLines: 5,)


                    ],
                  ),
                ),
              )
            ),
            const SizedBox(height: 20),

            // 🔹 Pet Dropdown + Add Button
            Row(
              children: [
                Expanded(
                  child: pets.isEmpty
                      ?  Text(
                    AppText().noPetsFoundPleaseCreateOneToContinue,
                    style: const TextStyle(fontSize: 16),
                  )
                      : DropdownButtonFormField<String>(
                    value: selectedPet,
                    hint: const Text("Select Pet"),
                    items: pets
                        .map<DropdownMenuItem<String>>((pet) => DropdownMenuItem<String>(
                      value: pet['_id'].toString(), // ✅ ensure String type
                      child: Text(pet['name'] ?? 'Unnamed Pet'),
                    ))
                        .toList(),
                    onChanged: (val) => setState(() => selectedPet = val),
                    decoration: const InputDecoration(
                      labelText: "Pet",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(flex: 1,
                    child: CustomButton(
                      text: AppText().addPet,
                      onPressed: () {
                  NavigatorClass.navigateToNextScreen(
                    context,
                    PetListScreen(isAdmin: true),
                    onReturn: () {
                      fetchPets();
                    },
                  ); },
                    color: AppColors.buttonColor,))

              ],
            ),


            const SizedBox(height: 16),

            // 🔹 Date Picker
            TextFormField(

              readOnly: true,
              decoration: const InputDecoration(
                labelText: "Select Start Date",
                suffixIcon: Icon(Icons.calendar_today),
                border: OutlineInputBorder(),
              ),
              onTap: () async {

                DatePickerHelper.selectDateWidget(
                  context,
                  onDateSelected: (date) {
                    setState(() {
                      selectedDate = date;
                    });
                  },
                );

              },
              controller: TextEditingController(
                text: selectedDate == null
                    ? ''
                    : "${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}",
              ),
            ),

            const SizedBox(height: 16),

            // 🔹 Location
            TextField(
              controller: locationController,
              onTap: () async {
                      if(locationController.text.isEmpty){
                        locationController.text = "Fetching location....";
                        String loc = await getLocationFromIP();
                        locationController.text = loc;
                      }
                    },
              decoration: const InputDecoration(
                labelText: "Location",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),
            ),
            const SizedBox(height: 16),

            //contact
            if(_profileobj?.contact!=null)
            TextField(
              enabled: false,
              controller: contact,
              decoration: const InputDecoration(
                labelText: "Contact",
                border: OutlineInputBorder(),
              ),
            ),



            const SizedBox(height: 16),

            // 🔹 Notes
            TextField(
              controller: notesController,
              decoration: const InputDecoration(
                labelText: "Notes (optional)",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 24),

            // 🔹 Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.buttonColor,

                ),
                onPressed: loading ? null : submitRequest,
                child: loading
                    ? const CircularProgressIndicator(color: Colors.orange)
                    :  Text(AppText().submit,style: TextStyle(color: AppColors.white),),
              ),
            ),

          ],
        ),
      ),
    );
  }
}


Color getRandomColor() {
  final colors = [
    AppColors.orangeShade,
    AppColors.blueShade,
    AppColors.greenShade,
  ];
  return colors[Random().nextInt(colors.length)];
}