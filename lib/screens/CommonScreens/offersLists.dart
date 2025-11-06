import 'package:flutter/material.dart';
import 'package:happy_tailz/models/plan_Model.dart';
import '../../Repo/PlanService.dart';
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

import '../forms/add_edit_priceFoem.dart';

class plan {
  final String name;
  final String price;
  final String discount;

  plan({required this.name, required this.price, required this.discount});
}

class PlanListScreen extends StatefulWidget {
  bool? isAdmin;
   PlanListScreen ({ Key? key,required this.isAdmin }): super(key: key);
  @override
  _PlanListScreenState createState() => _PlanListScreenState();
}

class _PlanListScreenState extends State<PlanListScreen> {
  final PlanService _planService = PlanService();
  List<plan_model> _plans = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchHospitals();
  }

  void _fetchHospitals() async {
    try {
      final List<plan_model> plans = await _planService.get();
      setState(() {
        _plans = plans;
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
        title: AppText().plansList,
        onPressed: () { Navigator.pop(context); },
        backgroundColor: Colors.white,
        textColor: Colors.black,),

      body: ListView.builder(
        itemCount: _plans.length,
        itemBuilder: (context, index) {
          final plan = _plans[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [


                  // User Details (Center - aligned left)
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(plan.name.toString(),
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: headerSize)),
                        const SizedBox(height: 8),

                        Text(plan.oldPrice.toString(),
                            style: TextStyle(color: Colors.grey[600],fontSize: subtextSize)),
                      ],
                    ),
                  ),

                  // Edit & Delete (Right side)
                  if(widget.isAdmin==true)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () async {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PriceFormScreen(planing: plan),
                              ),
                            );

                            if (result == true) {
                              // Refresh the hospital list
                              _fetchHospitals();
                            }
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () async {
                            try {

                              final deleted = await _planService.deletePlans(plan.sId.toString());
                              if (deleted) {
                                setState(() {
                                  _plans.removeWhere((h) => h.sId == plan.sId);
                                });


                                showCustomToast(
                                  context: context,
                                  text: "${plan.name} ${AppText().deleted}",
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
          );
        },
      ),
      floatingActionButton: new Visibility(
        visible: widget.isAdmin!,
        child: new FloatingActionButton(
          backgroundColor: AppColors.buttonColor,
          foregroundColor: AppColors.white,
          onPressed: (){
            NavigatorClass.navigateToNextScreen(context, PriceFormScreen(),onReturn: (){_fetchHospitals();});
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
