import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';

import 'package:intl/intl.dart';
import 'package:nikait_customer/auth/partner_reg/OnboardingVM.dart';
import 'package:nikait_customer/auth/partner_reg/onboarding2.dart';
import 'package:nikait_customer/data/model/onboardingReqResp.dart';
import 'package:nikait_customer/helper/buttonField.dart';
import 'package:nikait_customer/helper/textField.dart';
import 'package:nikait_customer/ui/home/home_page.dart';
import 'package:nikait_customer/utils/UiState.dart';
import 'package:nikait_customer/utils/Utility.dart';


class Onboarding1 extends ConsumerStatefulWidget {
  const Onboarding1({Key? key}) : super(key: key);

  @override
  ConsumerState<Onboarding1> createState() => _Onboarding1State();
}

class _Onboarding1State extends ConsumerState<Onboarding1> {
  // Personal Info Controllers
  String _selectedGender = 'male';
  DateTime? _selectedDate;
  final _nationalityController = TextEditingController();
  File? _profilePhoto;

  // Identification Controllers
  String _selectedIdType = 'aadhaar';
  final _idNumberController = TextEditingController();
  File? _idDocument;

  // Emergency Contact Controllers
  final _emergencyNameController = TextEditingController();
  final _emergencyPhoneController = TextEditingController();

  final ImagePicker _picker = ImagePicker();

  @override
  void dispose() {
    _nationalityController.dispose();
    _idNumberController.dispose();
    _emergencyNameController.dispose();
    _emergencyPhoneController.dispose();
    super.dispose();
  }

  // Pick profile photo
  Future<void> _pickProfilePhoto() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (image != null) {
        setState(() {
          _profilePhoto = File(image.path);
        });
      }
    } catch (e) {
      _showSnackBar('Error picking photo: $e', isError: true);
    }
  }

  // Take photo with camera
  Future<void> _takePhoto() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );

      if (image != null) {
        setState(() {
          _profilePhoto = File(image.path);
        });
      }
    } catch (e) {
      _showSnackBar('Error taking photo: $e', isError: true);
    }
  }

  // Show photo options
  void _showPhotoOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Choose Photo',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _photoOptionButton(
                  icon: Icons.photo_library,
                  label: 'Gallery',
                  onTap: () {
                    Navigator.pop(context);
                    _pickProfilePhoto();
                  },
                ),
                _photoOptionButton(
                  icon: Icons.camera_alt,
                  label: 'Camera',
                  onTap: () {
                    Navigator.pop(context);
                    _takePhoto();
                  },
                ),
                if (_profilePhoto != null)
                  _photoOptionButton(
                    icon: Icons.delete,
                    label: 'Remove',
                    color: Colors.red,
                    onTap: () {
                      Navigator.pop(context);
                      setState(() => _profilePhoto = null);
                    },
                  ),
              ],
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _photoOptionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? color,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: (color ?? const Color(0xFFFF5F6D)).withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: color ?? const Color(0xFFFF5F6D),
              size: 30,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: color ?? const Color(0xFFFF5F6D),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Pick ID document
  Future<void> _pickIdDocument() async {
    try {
        FilePickerResult? result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
      );


      if (result != null) {
        setState(() {
          _idDocument = File(result.files.single.path!);
        });
        _showSnackBar('Document uploaded successfully', isError: false);
      }
    } catch (e) {
      _showSnackBar('Error picking document: $e', isError: true);
    }
  }

  // Show date picker
  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime(1995, 1, 1),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFFFF5F6D),
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Color(0xFF1C1C1E),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _showSnackBar(String message, {required bool isError}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError ? Icons.error : Icons.check_circle,
              color: Colors.white,
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        margin: const EdgeInsets.all(20),
      ),
    );
  }

  bool _validateFields() {
    if (_profilePhoto == null) {
      _showSnackBar('Please upload profile photo', isError: true);
      return false;
    }
    if (_selectedDate == null) {
      _showSnackBar('Please select date of birth', isError: true);
      return false;
    }
    if (_nationalityController.text.isEmpty) {
      _showSnackBar('Please enter nationality', isError: true);
      return false;
    }
    if (_idNumberController.text.isEmpty) {
      _showSnackBar('Please enter ID number', isError: true);
      return false;
    }
    if (_idDocument == null) {
      _showSnackBar('Please upload ID document', isError: true);
      return false;
    }
    if (_emergencyNameController.text.isEmpty) {
      _showSnackBar('Please enter emergency contact name', isError: true);
      return false;
    }
    if (_emergencyPhoneController.text.isEmpty) {
      _showSnackBar('Please enter emergency contact phone', isError: true);
      return false;
    }
    if (_emergencyPhoneController.text.length < 10) {
      _showSnackBar('Emergency phone must be 10 digits', isError: true);
      return false;
    }
    return true;
  }

  void _submitForm() {
     final state = ref.watch(onboardingVmProvider);
    if (!_validateFields()) return;

  //  final personalData = {

//  'personal': {
//         'gender': _selectedGender,
//         'dateOfBirth': _selectedDate != null
//             ? DateFormat('yyyy-MM-dd').format(_selectedDate!)
//             : '',
//         'nationality': _nationalityController.text,
//         'profilePhoto': _profilePhoto?.path,
//       },
//       'identification': {
//         'type': _selectedIdType,
//         'idNumber': _idNumberController.text,
//         'documentUrl': _idDocument?.path,
//       },
//       'emergencyContact': {
//         'name': _emergencyNameController.text,
//         'phone': _emergencyPhoneController.text,
//       },

     state.isLoading
    ? null
    : () {
     //   if (_formKey.currentState!.validate()) {
          FocusManager.instance.primaryFocus?.unfocus();

          final vm = ref.read(onboardingVmProvider.notifier);

          vm.onBoarding1(
            context: context,
            data: OnboardingData(
              personal: Personal(
                gender: _selectedGender,
                dateOfBirth: _selectedDate != null
                    ? DateFormat('yyyy-MM-dd').format(_selectedDate!)
                    : null,
                nationality: _nationalityController.text,
                profilePhoto: _profilePhoto?.path,    
              ),
              identification: Identification(
                type: _selectedIdType,
                idNumber: _idNumberController.text,
                documentUrl: _idDocument?.path,
              ),
              emergencyContact: EmergencyContact(
                name: _emergencyNameController.text,
                phone: _emergencyPhoneController.text,
              ),
              
            ),
    
            onSuccess: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Onboarding2(),         
                  ),
                );

            },
          );
        
      };
   // };

   // print('Personal Data: $personalData');
   // _showSnackBar('Personal details saved successfully!', isError: false);

    // TODO: Upload to server
  }

  @override
  Widget build(BuildContext context) {
      final state = ref.watch(onboardingVmProvider);

          ref.listen<UiState>(onboardingVmProvider, (previous, next) {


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

                        // Profile Photo Section
                        _buildProfilePhotoSection(),

                        const SizedBox(height: 25),

                        // Personal Information Section
                        _buildSectionTitle('Personal Information', Icons.person),
                        const SizedBox(height: 15),

                        // Gender Selection
                        _buildGenderSelection(),
                        const SizedBox(height: 15),

                        // Date of Birth
                        _buildDateOfBirth(),
                        const SizedBox(height: 15),

                        // Nationality
                        AppTextField(
                          controller: _nationalityController,
                          label: "Nationality",
                          hint: "Enter your nationality",
                          icon: Icons.flag,
                          fontStyle: "MavenPro",
                          fontWeight: FontWeight.w400,
                          backgroundColor: Colors.white,
                        ),

                        const SizedBox(height: 25),

                        // Identification Section
                        _buildSectionTitle('Identification', Icons.badge),
                        const SizedBox(height: 15),

                        // ID Type Selection
                        _buildIdTypeSelection(),
                        const SizedBox(height: 15),

                        // ID Number
                        _buildIdNumberField(),
                        const SizedBox(height: 15),

                        // ID Document Upload
                        _buildIdDocumentUpload(),

                        const SizedBox(height: 25),

                        // Emergency Contact Section
                        _buildSectionTitle('Emergency Contact', Icons.contact_phone),
                        const SizedBox(height: 15),

                        AppTextField(
                          controller: _emergencyNameController,
                          label: "Contact Name",
                          hint: "Enter emergency contact name",
                          icon: Icons.person_outline,
                          fontStyle: "MavenPro",
                          fontWeight: FontWeight.w400,
                          backgroundColor: Colors.white,
                        ),
                        const SizedBox(height: 15),

                        AppTextField(
                          controller: _emergencyPhoneController,
                          label: "Contact Phone",
                          hint: "Enter emergency contact phone",
                          icon: Icons.phone,
                          keyboardType: TextInputType.phone,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(10),
                          ],
                          fontStyle: "MavenPro",
                          fontWeight: FontWeight.w400,
                          backgroundColor: Colors.white,
                        ),

                        const SizedBox(height: 30),

                             Buttonfield(
                            text: "Continue",
                            onPressed: state.isLoading
    ? null
    : () {
       if (!_validateFields()) return;
     //   if (_formKey.currentState!.validate()) {
          FocusManager.instance.primaryFocus?.unfocus();

          final vm = ref.read(onboardingVmProvider.notifier);

          vm.onBoarding1(
            context: context,
            data: OnboardingData(
              personal: Personal(
                gender: _selectedGender,
                dateOfBirth: _selectedDate != null
                    ? DateFormat('yyyy-MM-dd').format(_selectedDate!)
                    : null,
                nationality: _nationalityController.text,
                profilePhoto: _profilePhoto?.path,    
              ),
              identification: Identification(
                type: _selectedIdType,
                idNumber: _idNumberController.text,
                documentUrl: _idDocument?.path,
              ),
              emergencyContact: EmergencyContact(
                name: _emergencyNameController.text,
                phone: _emergencyPhoneController.text,
              ),
              
            ),
    
            onSuccess: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HomePage(),         
                  ),
                );

            },
          );
        
      },
                            backgroundColor: const Color(0xFFFF5F6D),
                            fontStyle: "MavenPro",
                            fontWeight: FontWeight.w500,
                          ),



                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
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
                  'Personal Details',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Complete your personal information',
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

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFF5F6D), Color(0xFFFF9966)],
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1C1C1E),
          ),
        ),
      ],
    );
  }

  Widget _buildProfilePhotoSection() {
    return Center(
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF5F6D), Color(0xFFFF9966)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF5F6D).withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(4),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: _profilePhoto != null
                      ? ClipOval(
                          child: Image.file(
                            _profilePhoto!,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        )
                      : const Icon(
                          Icons.person,
                          size: 60,
                          color: Color(0xFFFF5F6D),
                        ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: InkWell(
                  onTap: _showPhotoOptions,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFF5F6D), Color(0xFFFF9966)],
                      ),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          const Text(
            'Upload Profile Photo',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1C1C1E),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _profilePhoto != null ? 'Photo uploaded' : 'Tap camera icon to add photo',
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGenderSelection() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF5F6D).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.wc,
                  color: Color(0xFFFF5F6D),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Gender',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1C1C1E),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: _genderOption('Male', 'male', Icons.male),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _genderOption('Female', 'female', Icons.female),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _genderOption('Other', 'other', Icons.transgender),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _genderOption(String label, String value, IconData icon) {
    final isSelected = _selectedGender == value;
    return InkWell(
      onTap: () => setState(() => _selectedGender = value),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFFF5F6D).withOpacity(0.1)
              : Colors.grey.shade100,
          border: Border.all(
            color: isSelected ? const Color(0xFFFF5F6D) : Colors.transparent,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFFFF5F6D) : Colors.grey.shade600,
              size: 28,
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isSelected ? const Color(0xFFFF5F6D) : Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateOfBirth() {
    return InkWell(
      onTap: _selectDate,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFF5F6D).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.calendar_today,
                color: Color(0xFFFF5F6D),
                size: 20,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Date of Birth',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _selectedDate != null
                        ? DateFormat('dd MMM yyyy').format(_selectedDate!)
                        : 'Select your date of birth',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: _selectedDate != null
                          ? const Color(0xFF1C1C1E)
                          : Colors.grey.shade400,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Color(0xFFFF5F6D),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIdTypeSelection() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF5F6D).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.credit_card,
                  color: Color(0xFFFF5F6D),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'ID Type',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1C1C1E),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _idTypeChip('Aadhaar', 'aadhaar'),
              _idTypeChip('PAN Card', 'pan'),
              _idTypeChip('Passport', 'passport'),
              _idTypeChip('Driving License', 'driving_license'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _idTypeChip(String label, String value) {
    final isSelected = _selectedIdType == value;
    return InkWell(
      onTap: () => setState(() => _selectedIdType = value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFFF5F6D)
              : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : Colors.grey.shade700,
          ),
        ),
      ),
    );
  }

  Widget _buildIdNumberField() {
    String hint = 'Enter ID number';
    String mask = '';
    
    switch (_selectedIdType) {
      case 'aadhaar':
        hint = 'Enter Aadhaar number (12 digits)';
        mask = 'XXXX XXXX XXXX';
        break;
      case 'pan':
        hint = 'Enter PAN number (ABCDE1234F)';
        break;
      case 'passport':
        hint = 'Enter Passport number';
        break;
      case 'driving_license':
        hint = 'Enter Driving License number';
        break;
    }

    return AppTextField(
      controller: _idNumberController,
      label: "${_selectedIdType.toUpperCase()} Number",
      hint: hint, 
      icon: Icons.numbers,
      textCapitalization: TextCapitalization.characters,
      keyboardType: _selectedIdType == 'aadhaar' 
          ? TextInputType.number 
          : TextInputType.text,
      inputFormatters: _selectedIdType == 'aadhaar'
          ? [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(12),
            ]
          : null,
      fontStyle: "MavenPro",
      fontWeight: FontWeight.w400,
      backgroundColor: Colors.white,
    );
  }

  Widget _buildIdDocumentUpload() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFF5F6D).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.upload_file,
              color: Color(0xFFFF5F6D),
              size: 24,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ID Document',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1C1C1E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _idDocument != null
                      ? _idDocument!.path.split('/').last
                      : 'Upload ID document (PDF/Image)',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          if (_idDocument != null)
            IconButton(
              onPressed: () => setState(() => _idDocument = null),
              icon: const Icon(Icons.delete, color: Colors.red, size: 20),
              tooltip: 'Remove',
            ),
          ElevatedButton.icon(
            onPressed: _pickIdDocument,
            icon: Icon(
              _idDocument != null ? Icons.refresh : Icons.upload,
              size: 18,
            ),
            label: Text(_idDocument != null ? 'Change' : 'Upload'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF5F6D),
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 10,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }


}



