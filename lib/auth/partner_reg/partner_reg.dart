import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:nikait_customer/auth/otpVerify/otp_screen.dart';
import 'package:nikait_customer/auth/partner_reg/PartnerRegVm.dart';
import 'package:nikait_customer/auth/partner_reg/onboarding1.dart';
import 'package:nikait_customer/data/model/partnerRegReqResp.dart';
import 'package:nikait_customer/helper/buttonField.dart';
import 'package:nikait_customer/helper/textField.dart';
import 'package:nikait_customer/utils/UiState.dart';
import 'package:nikait_customer/utils/Utility.dart';
import 'package:nikait_customer/utils/reg_loc_data.dart';
import 'package:nikait_customer/utils/reg_map_loc_pick.dart';

class PartnerReg extends ConsumerStatefulWidget{
  const PartnerReg({super.key});

@override
ConsumerState<PartnerReg> createState() => _PartnerRegState();           
}

class _PartnerRegState extends ConsumerState<PartnerReg>{

String phoneNumber = '';
String countryCode = '';

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
final TextEditingController phoneController = TextEditingController();
final TextEditingController addressController = TextEditingController();
final TextEditingController stateController = TextEditingController();
final TextEditingController cityController = TextEditingController();
final TextEditingController pincodeController = TextEditingController();
final TextEditingController countryController = TextEditingController();
final FocusNode phoneFocusNode = FocusNode();

  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _countryController = TextEditingController();
  final _pincodeController = TextEditingController();

    final _permanentAddressController = TextEditingController();
  final _permanentCityController = TextEditingController();
    final _permanentStateController = TextEditingController();
  final _permanentCountryController = TextEditingController();
  final _permanentPincodeController = TextEditingController();

  // Permanent address checkbox
  bool _isPermanentSameAsCurrent = false;


    void _setupAddressListeners() {
    _addressController.addListener(_syncPermanentAddress);
    _cityController.addListener(_syncPermanentAddress);
    _stateController.addListener(_syncPermanentAddress);
    _countryController.addListener(_syncPermanentAddress);
    _pincodeController.addListener(_syncPermanentAddress);
  }

  void _syncPermanentAddress() {
    if (_isPermanentSameAsCurrent) {
      setState(() {
        _permanentAddressController.text = _addressController.text;
        _permanentCityController.text = _cityController.text;
        _permanentStateController.text = _stateController.text;
        _permanentCountryController.text = _countryController.text;
        _permanentPincodeController.text = _pincodeController.text;
      });
    }
  }


    // Open location picker for current address
  Future<void> _openLocationPicker({bool isPermanent = false}) async {
    final RegLocData? selectedLocation = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const MapLocationPickerScreen(),
      ),
    );

    if (selectedLocation != null) {
      setState(() {
        if (isPermanent) {
          _permanentAddressController.text = selectedLocation.address;
          _permanentCityController.text = selectedLocation.city;
          _permanentStateController.text = selectedLocation.state;
          _permanentCountryController.text = selectedLocation.country;
          _permanentPincodeController.text = selectedLocation.pincode;
        } else {
          _addressController.text = selectedLocation.address;
          _cityController.text = selectedLocation.city;
          _stateController.text = selectedLocation.state;
          _countryController.text = selectedLocation.country;
          _pincodeController.text = selectedLocation.pincode;
          
          // Auto-fill permanent if checkbox is checked
          if (_isPermanentSameAsCurrent) {
            _permanentAddressController.text = selectedLocation.address;
            _permanentCityController.text = selectedLocation.city;
            _permanentPincodeController.text = selectedLocation.pincode;
          }
        }
      });


    

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.white),
              const SizedBox(width: 12),
              Text(isPermanent 
                  ? 'Permanent location added successfully' 
                  : 'Current location added successfully'),
            ],
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          margin: const EdgeInsets.all(20),
        ),
      );
    }
  }


  @override
  void initState() {
    super.initState();
    _setupAddressListeners();
  }


      Widget _buildSameAsCurrentCheckbox() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: _isPermanentSameAsCurrent 
              ? const Color(0xFFFF5F6D)
              : Colors.grey.shade300,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: InkWell(
        onTap: () {
          setState(() {
            _isPermanentSameAsCurrent = !_isPermanentSameAsCurrent;
            
            if (_isPermanentSameAsCurrent) {
              // Copy current address to permanent
              _permanentAddressController.text = _addressController.text;
              _permanentCityController.text = _cityController.text;
              _permanentStateController.text = _stateController.text;
              _permanentCountryController.text = _countryController.text;
              _permanentPincodeController.text = _pincodeController.text;
            } else {
              // Clear permanent address
              _permanentAddressController.clear();
              _permanentCityController.clear();
            _permanentStateController.clear();
            _permanentCountryController.clear();
              _permanentPincodeController.clear();
            }
          });
        },
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: _isPermanentSameAsCurrent 
                    ? const Color(0xFFFF5F6D)
                    : Colors.transparent,
                border: Border.all(
                  color: _isPermanentSameAsCurrent 
                      ? const Color(0xFFFF5F6D)
                      : Colors.grey.shade400,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              child: _isPermanentSameAsCurrent
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16,
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Permanent address is same as current address',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF1C1C1E),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }



  @override
  Widget build(BuildContext context) {

    final state = ref.watch(partnerRegVmProvider);


        ref.listen<UiState>(partnerRegVmProvider, (previous, next) {


  if (previous?.isLoading != next.isLoading) {
    
    if (next.isLoading) {
      AppUtils.showLoader(context);
    } else {
      AppUtils.hideLoader(context);
    }
  }

  /// ❌ HANDLE ERROR
  if (next.error != null && previous?.error != next.error) {
  //  AppUtils.showToast(context, next.error!);
  }
});

      Future<void> _openLocationPicker() async {
  final RegLocData? selectedLocation = await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const MapLocationPickerScreen(),
    ),
  );

  if (selectedLocation != null) {
    setState(() {
      _addressController.text = selectedLocation.address;
      _cityController.text = selectedLocation.city;
      _stateController.text = selectedLocation.state;
      _countryController.text = selectedLocation.country;
      _pincodeController.text = selectedLocation.pincode;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 12),
            Text('Location added successfully'),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        margin: const EdgeInsets.all(20),
      ),
    );
  }
}

     return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFF5F6D),
              Color(0xFFFFC371),
            ],
          ),
        ),

             child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),

                   Expanded(
                child: Container(
                  margin: const EdgeInsets.only(top: 20),
                  decoration: const BoxDecoration(
                    color: Color(0xFFF5F6FA),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 10),

                           AppTextField(
              controller: nameController,
              label: "Full Name",
              hint: "Enter your name",
              icon: Icons.person,
              fontStyle: "MavenPro",
              fontWeight: FontWeight.w400,
              backgroundColor: Colors.white,
            ),
             const SizedBox(height: 8),

             
                           AppTextField(
              controller: emailController,
              label: "Email",
              hint: "Enter your email",
              icon: Icons.email,
              fontStyle: "MavenPro",
              fontWeight: FontWeight.w400,
              backgroundColor: Colors.white,
            ),
             const SizedBox(height: 8),


              /// PHONE FIELD
               IntlPhoneField(
               focusNode: phoneFocusNode,
              initialCountryCode: 'IN',
              dropdownTextStyle: const TextStyle(color: Colors.black),
              style: const TextStyle(color: Colors.black),
              decoration: InputDecoration(
                  counterText: "",
                hintText: 'Enter your phone number',
                hintStyle: const TextStyle(color: Colors.black, fontFamily: "MavenPro", fontWeight: FontWeight.w400),
                filled: true,
                fillColor:  Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
       onChanged: (phone) {
    phoneNumber = phone.number;          // only number
    countryCode = phone.countryCode;     // +91
  },
    
            ),

             


            const SizedBox(height: 15),

// Location Picker Button
Container(
  width: double.infinity,
  padding: const EdgeInsets.all(15),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(15),
    border: Border.all(
      color: const Color(0xFFFF5F6D).withOpacity(0.3),
      width: 2,
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.grey.shade200,
        blurRadius: 10,
        offset: const Offset(0, 5),
      ),
    ],
  ),
  child: InkWell(
    onTap: _openLocationPicker,
    borderRadius: BorderRadius.circular(12),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFFF5F6D).withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.map,
            color: Color(0xFFFF5F6D),
            size: 24,
          ),
        ),
        const SizedBox(width: 15),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pick Location on Map',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1C1C1E),
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Auto-fill address, city & pincode',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6B7280),
                ),
              ),
            ],
          ),
        ),
        const Icon(
          Icons.arrow_forward_ios,
          color: Color(0xFFFF5F6D),
          size: 18,
        ),
      ],
    ),
  ),
),

  AppTextField(
              controller: _addressController,
              label: "Address",
              hint: "Enter your address",
              icon: Icons.home,
              fontStyle: "MavenPro",
              fontWeight: FontWeight.w400,
              backgroundColor: Colors.white,
            ),

            Row(
              children: [       
                   Expanded(
                 flex: 2,
              child:     AppTextField(
                controller: _cityController,
                label: "City",
                hint: "Enter your city",
                icon: Icons.location_city,
                fontStyle: "MavenPro",
                fontWeight: FontWeight.w400,
                backgroundColor: Colors.white,
              ),),
                  const SizedBox(height: 15),
              Expanded(
                 flex: 1,
              
             child: AppTextField(
                controller: _stateController,
                label: "State",
                hint: "Enter your state",
                icon: Icons.location_city,
                fontStyle: "MavenPro",
                fontWeight: FontWeight.w400,
                backgroundColor: Colors.white,
              ),
                         ),   
                         ]),

              Row(
                children: [ 
                  Expanded(
                    flex:2 ,
              child:      AppTextField(
              controller: _pincodeController,
              label: "Pincode",
              hint: "Enter your pincode",
              icon: Icons.location_on,
                keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(6),
        ],
              fontStyle: "MavenPro",
              fontWeight: FontWeight.w400,
              backgroundColor: Colors.white,
            ),),

                const SizedBox(height: 15),

                  Expanded(flex: 2,
                    child: AppTextField(
                controller: _countryController,
                label: "Country",
                hint: "Enter your country",
                icon: Icons.location_on,
                fontStyle: "MavenPro",
                fontWeight: FontWeight.w400,
                backgroundColor: Colors.white,
              ),
                                   
           )              
           ]),
  


            Center(
             child: Text("Permanent Address", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1C1C1E)),),
            ),

             _buildSameAsCurrentCheckbox(),

                  const SizedBox(height: 15),
                          
                          
                          if (!_isPermanentSameAsCurrent) ...[
                            _buildLocationPickerButton(isPermanent: true),
                            const SizedBox(height: 15),
                            AppTextField(
                              controller: _permanentAddressController,
                              label: "Permanent Address",
                              hint: "Enter permanent address",
                              icon: Icons.home,
                              maxLines: 3,
                              fontStyle: "MavenPro",
                              fontWeight: FontWeight.w400,
                              backgroundColor: Colors.white,
                              validator: (value) {
                                if (!_isPermanentSameAsCurrent && 
                                    (value == null || value.isEmpty)) {
                                  return 'Please enter permanent address';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 15),
                            Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: AppTextField(
                                    controller: _permanentCityController,
                                    label: "City",
                                    hint: "Enter city",
                                    icon: Icons.location_city,
                                    fontStyle: "MavenPro",
                                    fontWeight: FontWeight.w400,
                                    backgroundColor: Colors.white,
                                    validator: (value) {
                                      if (!_isPermanentSameAsCurrent && 
                                          (value == null || value.isEmpty)) {
                                        return 'Enter city';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                const SizedBox(width: 15),
                                Expanded(
                                   flex: 2,
                                  child: AppTextField(
                                    controller: _permanentPincodeController,
                                    label: "Pincode",
                                    hint: "Pincode",
                                    icon: Icons.pin_drop,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                      LengthLimitingTextInputFormatter(6),
                                    ],
                                    fontStyle: "MavenPro",
                                    fontWeight: FontWeight.w400,
                                    backgroundColor: Colors.white,
                                    validator: (value) {
                                      if (!_isPermanentSameAsCurrent) {
                                        if (value == null || value.isEmpty) {
                                          return 'Enter PIN';
                                        }
                                        if (value.length != 6) {
                                          return '6 digits';
                                        }
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],

                          Buttonfield(
                            text: "Continue",
                            onPressed: state.isLoading
    ? null
    : () {
     //   if (_formKey.currentState!.validate()) {
          FocusManager.instance.primaryFocus?.unfocus();

          final vm = ref.read(partnerRegVmProvider.notifier);

          vm.partnerReg(
            context: context,
            name: nameController.text.trim(),
            contryCode:countryCode,
              phone: phoneNumber,
              email: emailController.text.trim(),

           location: PartnerLoc(
              type: "Point",
              coordinates: [0.0, 0.0], // Placeholder, replace with actual lat/lng
            ),

            address: PartnerAddress(
              current: AddressDetails(
                line1: _addressController.text.trim(),
                line2: "xyz",
                city: _cityController.text.trim(),
                state: _stateController.text.trim(),
                country: _countryController.text.trim(),
                pincode: _pincodeController.text.trim(),
              ),
              permanent: AddressDetails(
                line1: _permanentAddressController.text.trim(),
                line2: "xyz",
                city: _permanentCityController.text.trim(),
                state: _permanentStateController.text.trim(),
                country: _permanentCountryController.text.trim(),
                pincode: _permanentPincodeController.text.trim(),
              ),
            ),
    
            onSuccess: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const OtpScreen(screen: "partnerReg"),         
                  ),
                );

            },
          );
        
      },
                            backgroundColor: const Color(0xFFFF5F6D),
                            fontStyle: "MavenPro",
                            fontWeight: FontWeight.w500,
                          )

                        ]
                      )
                  )

                  
                )
                   )
            
            ]
          )
             )
        
      )
                                
     );
  }

 Widget _buildLocationPickerButton({required bool isPermanent}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFFF5F6D).withOpacity(0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => _openLocationPicker(isPermanent: isPermanent),
        borderRadius: BorderRadius.circular(12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFF5F6D).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.map,
                color: Color(0xFFFF5F6D),
                size: 24,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isPermanent 
                        ? 'Pick Permanent Location on Map'
                        : 'Pick Location on Map',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1C1C1E),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Auto-fill address, city & pincode',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Color(0xFFFF5F6D),
              size: 18,
            ),
          ],
        ),
      ),
    );
  }

  


    Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          const SizedBox(width: 15),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Partner Registration',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Complete your partner details',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}