import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:nikait_customer/auth/otpVerify/otp_screen.dart';
import 'package:nikait_customer/auth/partner_reg/onboarding1.dart';
import 'package:nikait_customer/auth/register/regisVm.dart';
import 'package:nikait_customer/data/model/registerReqResp.dart';
import 'package:nikait_customer/ui/home/home_page.dart';
import 'package:nikait_customer/utils/UiState.dart';
import 'package:nikait_customer/utils/Utility.dart';
import 'dart:io';


import '../../utils/reg_loc_data.dart';
import '../../utils/reg_map_loc_pick.dart';

class SalonRegistrationScreen extends ConsumerStatefulWidget {
  const SalonRegistrationScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<SalonRegistrationScreen> createState() => _SalonRegistrationScreenState();
}

class _SalonRegistrationScreenState extends ConsumerState<SalonRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  

  final _nameController = TextEditingController();
  final _ownerNameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _gstNumberController = TextEditingController();
  final _licenseNumberController = TextEditingController();
  final _phoneController = TextEditingController();
  final _whatsappController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _pincodeController = TextEditingController();


  List<File> _salonImages = [];
  File? _gstCertificate;
  File? _licenseCertificate;
  File? _ownerIdProof;

  final ImagePicker _picker = ImagePicker();

  @override
  void dispose() {
    _nameController.dispose();
    _ownerNameController.dispose();
    _descriptionController.dispose();
    _gstNumberController.dispose();
    _licenseNumberController.dispose();
    _phoneController.dispose();
    _whatsappController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _pincodeController.dispose();
    super.dispose();
  }

  Future<void> _pickSalonImages() async {
    try {
      final List<XFile> images = await _picker.pickMultiImage(
        imageQuality: 80,
      );
      
      if (images.isNotEmpty) {
        setState(() {
          _salonImages.addAll(images.map((image) => File(image.path)).toList());
          if (_salonImages.length > 10) {
            _salonImages = _salonImages.sublist(0, 10);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Maximum 10 images allowed')),
            );
          }
        });
      }
    } catch (e) {
      print('Error picking images: $e');
    }
  }


  Future<void> _pickDocument(String documentType) async {
    try {
      FilePickerResult? result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
      );

      if (result != null) {
        File file = File(result.files.single.path!);
        setState(() {
          switch (documentType) {
            case 'gst':
              _gstCertificate = file;
              break;
            case 'license':
              _licenseCertificate = file;
              break;
            case 'id':
              _ownerIdProof = file;
              break;
          }
        });
      }
    } catch (e) {
      print('Error picking document: $e');
    }
  }

  void _removeSalonImage(int index) {
    setState(() {
      _salonImages.removeAt(index);
    });
  }


  void _removeDocument(String documentType) {
    setState(() {
      switch (documentType) {
        case 'gst':
          _gstCertificate = null;
          break;
        case 'license':
          _licenseCertificate = null;
          break;
        case 'id':
          _ownerIdProof = null;
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {

        ref.listen<UiState>(registerViewModelProvider, (previous, next) {

  ///  ONLY trigger when loading state changes
  if (previous?.isLoading != next.isLoading) {
    
    if (next.isLoading) {
      AppUtils.showLoader(context);
    } else {
      AppUtils.hideLoader(context);
    }
  }

  ///  HANDLE ERROR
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
              // Header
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
                  child: Form(
                    key: _formKey,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 10),
                          
                          _buildSectionTitle('Salon Information', Icons.store),
                          const SizedBox(height: 15),
                          _buildTextField(
                            controller: _nameController,
                            label: 'Salon Name',
                            hint: 'Enter salon name',
                            icon: Icons.business,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter salon name';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 15),
                          _buildTextField(
                            controller: _ownerNameController,
                            label: 'Owner Name',
                            hint: 'Enter owner name',
                            icon: Icons.person,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter owner name';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 15),
                          _buildTextField(
                            controller: _descriptionController,
                            label: 'Description',
                            hint: 'Tell us about your salon',
                            icon: Icons.description,
                            maxLines: 4,
                          ),
                          
                          const SizedBox(height: 25),
                          
                          // License & GST Section
                          _buildSectionTitle('License & GST', Icons.verified_user),
                          const SizedBox(height: 15),
                          _buildTextField(
                            controller: _gstNumberController,
                            label: 'GST Number',
                            hint: 'Enter GST number',
                            icon: Icons.receipt_long,
                            textCapitalization: TextCapitalization.characters,
                          ),
                          const SizedBox(height: 15),
                          _buildTextField(
                            controller: _licenseNumberController,
                            label: 'License Number',
                            hint: 'Enter license number',
                            icon: Icons.badge,
                            textCapitalization: TextCapitalization.characters,
                          ),
                          
                          const SizedBox(height: 25),
                          
                          
                          _buildSectionTitle('Contact Information', Icons.contact_phone),
                          const SizedBox(height: 15),
                          _buildTextField(
                            controller: _phoneController,
                            label: 'Phone Number',
                            hint: 'Enter phone number',
                            icon: Icons.phone,
                            keyboardType: TextInputType.phone,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                            ],
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter phone number';
                              }
                              if (value.length < 10) {
                                return 'Phone number must be 10 digits';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 15),
                          _buildTextField(
                            controller: _whatsappController,
                            label: 'WhatsApp Number',
                            hint: 'Enter WhatsApp number',
                            icon: Icons.message,
                            keyboardType: TextInputType.phone,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                            ],
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.content_copy, size: 20),
                              onPressed: () {
                                _whatsappController.text = _phoneController.text;
                              },
                              tooltip: 'Copy from phone',
                            ),
                          ),
                          const SizedBox(height: 15),
                          _buildTextField(
                            controller: _emailController,
                            label: 'Email Address',
                            hint: 'Enter email address',
                            icon: Icons.email,
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter email';
                              }
                              if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                                  .hasMatch(value)) {
                                return 'Please enter a valid email';
                              }
                              return null;
                            },
                          ),
                          
                          const SizedBox(height: 25),
                          
                 
                          _buildSectionTitle('Address Details', Icons.location_on),
const SizedBox(height: 10),
Text(
  'Select location on map or enter manually',
  style: TextStyle(
    fontSize: 13,
    color: Colors.grey.shade600,
  ),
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

const SizedBox(height: 15),

_buildTextField(
  controller: _addressController,
  label: 'Full Address',
  hint: 'Enter complete address',
  icon: Icons.home,
  maxLines: 3,
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Please enter address or pick from map';
    }
    return null;
  },
),
const SizedBox(height: 15),
Row(
  children: [
    Expanded(
      flex: 2,
      child: _buildTextField(
        controller: _cityController,
        label: 'City',
        hint: 'Enter city',
        icon: Icons.location_city,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Enter city';
          }
          return null;
        },
      ),
    ),
    const SizedBox(width: 15),
    Expanded(
      child: _buildTextField(
        controller: _pincodeController,
        label: 'Pincode',
        hint: 'Pincode',
        icon: Icons.pin_drop,
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(6),
        ],
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Enter PIN';
          }
          if (value.length != 6) {
            return '6 digits';
          }
          return null;
        },
      ),
    ),

    
  ],
),

                          
                          const SizedBox(height: 25),

         

 _buildSubmitButton()
                         //  _submitForm();
                          
                     
                          // _buildSectionTitle('Salon Images', Icons.photo_library),
                          // const SizedBox(height: 10),
                          // Text(
                          //   'Add up to 10 images of your salon',
                          //   style: TextStyle(
                          //     fontSize: 13,
                          //     color: Colors.grey.shade600,
                          //   ),
                          // ),
                          // const SizedBox(height: 15),
                          // _buildSalonImagesSection(),
                          
                          // const SizedBox(height: 25),
              
                          // _buildSectionTitle('Documents & Certificates', Icons.folder),
                          // const SizedBox(height: 10),
                          // Text(
                          //   'Upload required documents (PDF or Image)',
                          //   style: TextStyle(
                          //     fontSize: 13,
                          //     color: Colors.grey.shade600,
                          //   ),
                          // ),
                          // const SizedBox(height: 15),
                          // _buildDocumentUpload(
                          //   'GST Certificate',
                          //   Icons.receipt,
                          //   'gst',
                          //   _gstCertificate,
                          // ),
                          // const SizedBox(height: 15),
                          // _buildDocumentUpload(
                          //   'License Certificate',
                          //   Icons.badge,
                          //   'license',
                          //   _licenseCertificate,
                          // ),
                          // const SizedBox(height: 15),
                          // _buildDocumentUpload(
                          //   'Owner ID Proof',
                          //   Icons.credit_card,
                          //   'id',
                          //   _ownerIdProof,
                          // ),
                          
                          // const SizedBox(height: 30),
                          
                          // // Submit Button
                          // _buildSubmitButton(),
                          
                          // const SizedBox(height: 20),
                        ],
                      ),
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
                  'Salon Registration',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Complete your salon details',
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
    int maxLines = 1,
    TextCapitalization textCapitalization = TextCapitalization.none,
    Widget? suffixIcon,
  }) {
    return Container(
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
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        validator: validator,
        maxLines: maxLines,
        textCapitalization: textCapitalization,
        style: const TextStyle(
          fontSize: 15,
          color: Color(0xFF1C1C1E),
        ),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFFF5F6D).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: const Color(0xFFFF5F6D),
              size: 20,
            ),
          ),
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              color: Color(0xFFFF5F6D),
              width: 2,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Colors.red, width: 1),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
          labelStyle: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 14,
          ),
          hintStyle: TextStyle(
            color: Colors.grey.shade400,
            fontSize: 14,
          ),
          errorStyle: const TextStyle(fontSize: 12),
        ),
      ),
    );
  }

  Widget _buildSalonImagesSection() {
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
        children: [
       
          InkWell(
            onTap: _pickSalonImages,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color(0xFFFF5F6D).withOpacity(0.3),
                  width: 2,
                  style: BorderStyle.solid,
                ),
                borderRadius: BorderRadius.circular(12),
                color: const Color(0xFFFF5F6D).withOpacity(0.05),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF5F6D).withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.add_photo_alternate,
                      color: Color(0xFFFF5F6D),
                      size: 30,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Add Salon Images',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFFF5F6D),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${_salonImages.length}/10 images added',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          

          if (_salonImages.isNotEmpty) ...[
            const SizedBox(height: 15),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: _salonImages.length,
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.grey.shade300,
                          width: 1,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.file(
                          _salonImages[index],
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 5,
                      right: 5,
                      child: InkWell(
                        onTap: () => _removeSalonImage(index),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDocumentUpload(
    String title,
    IconData icon,
    String documentType,
    File? file,
  ) {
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
            child: Icon(
              icon,
              color: const Color(0xFFFF5F6D),
              size: 24,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1C1C1E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  file != null
                      ? file.path.split('/').last
                      : 'No file selected',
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
          if (file != null)
            IconButton(
              onPressed: () => _removeDocument(documentType),
              icon: const Icon(Icons.delete, color: Colors.red, size: 20),
              tooltip: 'Remove',
            ),
          ElevatedButton.icon(
            onPressed: () => _pickDocument(documentType),
            icon: Icon(
              file != null ? Icons.refresh : Icons.upload_file,
              size: 18,
            ),
            label: Text(file != null ? 'Change' : 'Upload'),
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

  Widget _buildSubmitButton() {
    final state = ref.watch(registerViewModelProvider);
    List<double>? selectedCoordinates;
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF5F6D), Color(0xFFFF9966)],
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF5F6D).withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ElevatedButton(
       onPressed: state.isLoading
    ? null
    : () {
        if (_formKey.currentState!.validate()) {
          FocusManager.instance.primaryFocus?.unfocus();

          final vm = ref.read(registerViewModelProvider.notifier);

          vm.register(
            context: context,
            name: _nameController.text.trim(),
            ownerName: _ownerNameController.text.trim(),
            description: _descriptionController.text.trim(),
            gstNumber: _gstNumberController.text.trim(),
            licenseNumber: _licenseNumberController.text.trim(),

            contact: Contact(
              countryCode: "+91",
              phone: _phoneController.text.trim(),
              whatsapp: _whatsappController.text.trim(),
              email: _emailController.text.trim(),
            ),

            address: Address(
              street: _addressController.text.trim(),
              city: _cityController.text.trim(),
              pincode: _pincodeController.text.trim(),
              location: Location(
                type: "Point",
                coordinates: selectedCoordinates ?? [0.0, 0.0], // from map
              ),
            ),

            onSuccess: () {
              Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const OtpScreen(screen: "Register"),         
    ),
  );

            },
          );
        }
      },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Register Salon',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(width: 10),
            Icon(Icons.arrow_forward, color: Colors.white),
          ],
        ),
      ),
    );
  }

  void _submitForm() {
   
    final salonData = {
      'name': _nameController.text,
      'ownerName': _ownerNameController.text,
      'description': _descriptionController.text,
      'gstNumber': _gstNumberController.text,
      'licenseNumber': _licenseNumberController.text,
      'contact': {
        'phone': _phoneController.text,
        'whatsapp': _whatsappController.text,
        'email': _emailController.text,
      },
      'address': _addressController.text,
      'city': _cityController.text,
      'pincode': _pincodeController.text,
      'salonImages': _salonImages.map((file) => file.path).toList(),
      'documents': {
        'gstCertificate': _gstCertificate?.path,
        'licenseCertificate': _licenseCertificate?.path,
        'ownerIdProof': _ownerIdProof?.path,
      },
    };

    print('Salon Data: $salonData');

   
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 12),
            Text('Salon registered successfully!'),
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
Navigator.pushReplacementNamed(context, "/bottomNav");
 
  }
}

// Navigator.pushReplacementNamed(context, "/bottomNav");