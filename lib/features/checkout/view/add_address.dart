import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../shared/custom_appbar.dart';
import '../widgets/checkout_btn.dart';
import '../widgets/header.dart';
import '../widgets/textfield.dart';

class AddAddress extends StatefulWidget {
  const AddAddress({super.key, this.editData});
  final dynamic editData;
  @override
  State<AddAddress> createState() => _AddAddressState();
}

class _AddAddressState extends State<AddAddress> {
  final _formKey = GlobalKey<FormState>();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final zipController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.editData != null) {
      firstNameController.text = widget.editData!["first"];
      lastNameController.text = widget.editData!["last"];
      addressController.text = widget.editData!["address"];
      cityController.text = widget.editData!["city"];
      stateController.text = widget.editData!["state"];
      zipController.text = widget.editData!["zip"];
      phoneController.text = widget.editData!["phone"];
    }
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    addressController.dispose();
    cityController.dispose();
    stateController.dispose();
    zipController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppbar(isBlac: false),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Header(title: "ADD SHIPPING ADDRESS"),
              const Gap(30),

              Row(
                children: [
                  Expanded(
                    child: CustomUnderlineTextField(
                      hint: "First name",
                      controller: firstNameController,
                    ),
                  ),
                  const Gap(20),
                  Expanded(
                    child: CustomUnderlineTextField(
                      hint: "Last name",
                      controller: lastNameController,
                    ),
                  ),
                ],
              ),

              const Gap(30),

              CustomUnderlineTextField(
                hint: "Address",
                controller: addressController,
              ),

              const Gap(30),

              CustomUnderlineTextField(
                hint: "City",
                controller: cityController,
              ),

              const Gap(30),

              Row(
                children: [
                  Expanded(
                    child: CustomUnderlineTextField(
                      hint: "State",
                      controller: stateController,
                    ),
                  ),
                  const Gap(20),
                  Expanded(
                    child: CustomUnderlineTextField(
                      hint: "ZIP code",
                      controller: zipController,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),

              const Gap(30),

              CustomUnderlineTextField(
                hint: "Phone number",
                controller: phoneController,
                keyboardType: TextInputType.phone,
              ),

              const Gap(50),

              CheckoutBtn(
                title: "Add now",
                isSvgg: false,
                onTab: () {
                  if (_formKey.currentState!.validate()) {
                    final data = {
                      "first": firstNameController.text,
                      "last": lastNameController.text,
                      "address": addressController.text,
                      "city": cityController.text,
                      "state": stateController.text,
                      "zip": zipController.text,
                      "phone": phoneController.text,
                    };

                    Navigator.pop(context, data);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
