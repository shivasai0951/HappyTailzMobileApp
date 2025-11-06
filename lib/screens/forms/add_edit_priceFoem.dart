import 'package:flutter/material.dart';
import 'package:happy_tailz/models/plan_Model.dart';
import 'package:happy_tailz/Repo/PlanService.dart';
import 'package:happy_tailz/utilities/app_colors.dart';

import '../../constant/appText.dart';
import '../../utilities/widgets/custom_appbar.dart';
import '../../utilities/widgets/custom_button.dart';
import '../../utilities/widgets/custom_showToast.dart';
import '../../utilities/widgets/custom_textfield.dart';
import 'package:provider/provider.dart';
import '../../utilities/FontSizeProvider.dart';

class PriceFormScreen extends StatefulWidget {
  final plan_model? planing;
  const PriceFormScreen({Key? key, this.planing}) : super(key: key);

  @override
  _PriceFormScreenState createState() => _PriceFormScreenState();
}

class _PriceFormScreenState extends State<PriceFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final PlanService _planService = PlanService();

  late TextEditingController _nameController;
  late TextEditingController _durationDateController;
  late TextEditingController _priceController;
  late TextEditingController _oldPriceController;
  late TextEditingController _discountController;
  late TextEditingController _descriptionController;
  bool _isActive = true;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // Prefill if editing
    _nameController = TextEditingController(text: widget.planing?.name ?? "");
    _durationDateController = TextEditingController(text: widget.planing?.durationDays.toString() ?? "");
    _priceController = TextEditingController(text: widget.planing?.price.toString() ?? "");
    _oldPriceController = TextEditingController(text: widget.planing?.oldPrice.toString() ?? "");
    _discountController = TextEditingController(text: widget.planing?.discount.toString() ?? "");
    _descriptionController = TextEditingController(text: widget.planing?.description ?? "");

    _isActive = widget.planing?.active ?? true;

  }



  bool _loading = false;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    try {
      // Compress image if selected


      if (widget.planing == null) {
        // New grooming
        await _planService.addPlan(
          name: _nameController.text,
          active: _isActive,
        price: _priceController.text,
          oldPrice: _oldPriceController.text,
          durationDays: _durationDateController.text,
          discount: _discountController.text,
          description: _descriptionController.text,
        );
      }
      else {
        // Edit grooming
        await _planService.updatePlan(
          id: widget.planing!.sId.toString(),
          name: _nameController.text,
          active: _isActive,
          price: _priceController.text,
          oldPrice: _oldPriceController.text,
          durationDays: _durationDateController.text,
          discount: _discountController.text,
          description: _descriptionController.text,
        );
      }
      showCustomToast(
        context: context,
        text: AppText().groomingSavedSuccessfully,
        color: AppColors.green,
      );

      Navigator.pop(context, true); // return true to refresh list
    } catch (e) {

      showCustomToast(
        context: context,
        text: "Error: $e",
        color: AppColors.red,
      );
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: AppColors.white,

      appBar: CustomAppbar(
        title: AppText().plansCreation,
        onPressed: () { Navigator.pop(context); },
        backgroundColor: Colors.white,
        textColor: Colors.black,),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [

                ///name
                CustomTextField(
                  controller: _nameController,
                  label: "Plan Name",
                  prefixIcon: Icons.next_plan,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),
                SizedBox(height: 15,),

                ///duration Days
                CustomTextField(
                  controller: _durationDateController,
                  label: "Duration days",
                  prefixIcon: Icons.timelapse,
                  number: true,
                  length: 2,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),
                SizedBox(height: 15,),

                ///price
                CustomTextField(
                  controller: _priceController,
                  label: "Price",
                  prefixIcon: Icons.price_change_sharp,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                  number: true,
                  length: 5,
                ),
                SizedBox(height: 15,),

                ///old price
                CustomTextField(
                  controller: _oldPriceController,
                  label: "Old price",
                  prefixIcon: Icons.price_change_sharp,
                  number: true,
                  length: 5,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),
                SizedBox(height: 15,),

                ///discount
                CustomTextField(
                  controller: _discountController,
                  label: "discount",
                  number: true,
                  length: 2,
                  prefixIcon: Icons.discount,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),
                SizedBox(height: 15,),

                ///description
                CustomTextField(
                  controller: _descriptionController,
                  label: "description",
                  prefixIcon: Icons.description,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),
                SizedBox(height: 15,),


                SwitchListTile(
                  title: Text("Active"),
                  value: _isActive,
                  onChanged: (val) => setState(() => _isActive = val),
                ),
                SizedBox(height: 10),


                SizedBox(height: 20),
                CustomButton(
                  text: widget.planing == null ? AppText().createPlan : AppText().updatePlan,
                  onPressed: _submit,
                  color: AppColors.buttonColor,
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}