import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nikait_customer/auth/partner_reg/OnboardingVM.dart';
import 'package:nikait_customer/data/model/onboardingReqResp.dart';
import 'package:nikait_customer/helper/buttonField.dart';
import 'package:nikait_customer/ui/home/home_page.dart';
import 'package:nikait_customer/utils/UiState.dart';
import 'package:nikait_customer/utils/Utility.dart';

class Onboarding2 extends ConsumerStatefulWidget {
  const Onboarding2({Key? key}) : super(key: key);

  @override
  ConsumerState<Onboarding2> createState() => _Onboarding2State();
}

class _Onboarding2State extends ConsumerState<Onboarding2> {
  
  int _experienceYears = 0;

 
  final List<Map<String, dynamic>> _availableExpertise = [
    {'name': 'Haircut & Styling', 'icon': Icons.content_cut},
    {'name': 'Hair Coloring', 'icon': Icons.palette},
    {'name': 'Facial Treatment', 'icon': Icons.face_retouching_natural},
    {'name': 'Bridal Makeup', 'icon': Icons.auto_awesome},
    {'name': 'Party Makeup', 'icon': Icons.celebration},
    {'name': 'Nail Art', 'icon': Icons.brush},
    {'name': 'Manicure', 'icon': Icons.pan_tool},
    {'name': 'Pedicure', 'icon': Icons.airline_seat_legroom_normal},
    {'name': 'Hair Spa', 'icon': Icons.spa},
    {'name': 'Body Massage', 'icon': Icons.self_improvement},
    {'name': 'Waxing', 'icon': Icons.wb_sunny},
    {'name': 'Threading', 'icon': Icons.face},
    {'name': 'Bleaching', 'icon': Icons.light_mode},
    {'name': 'Hair Straightening', 'icon': Icons.straighten},
    {'name': 'Hair Smoothing', 'icon': Icons.waves},
    {'name': 'Keratin Treatment', 'icon': Icons.local_fire_department},
  ];

  final List<String> _selectedExpertise = [];

  // Languages
  final List<Map<String, dynamic>> _availableLanguages = [
    {'name': 'Hindi', 'icon': '🇮🇳'},
    {'name': 'English', 'icon': '🇬🇧'},
    {'name': 'Punjabi', 'icon': '🇮🇳'},
    {'name': 'Bengali', 'icon': '🇮🇳'},
    {'name': 'Tamil', 'icon': '🇮🇳'},
    {'name': 'Telugu', 'icon': '🇮🇳'},
    {'name': 'Marathi', 'icon': '🇮🇳'},
    {'name': 'Gujarati', 'icon': '🇮🇳'},
    {'name': 'Kannada', 'icon': '🇮🇳'},
    {'name': 'Malayalam', 'icon': '🇮🇳'},
    {'name': 'Urdu', 'icon': '🇮🇳'},
    {'name': 'French', 'icon': '🇫🇷'},
  ];

  final List<String> _selectedLanguages = [];

  // Custom Expertise
  final _customExpertiseController = TextEditingController();

  @override
  void dispose() {
    _customExpertiseController.dispose();
    super.dispose();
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

  void _showAddCustomExpertise() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Add Custom Expertise',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _customExpertiseController,
                decoration: InputDecoration(
                  hintText: 'Enter expertise area',
                  prefixIcon: const Icon(Icons.add_circle_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        _customExpertiseController.clear();
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_customExpertiseController.text.isNotEmpty) {
                          setState(() {
                            _selectedExpertise.add(_customExpertiseController.text);
                          });
                          _customExpertiseController.clear();
                          Navigator.pop(context);
                          _showSnackBar('Custom expertise added', isError: false);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF5F6D),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Add',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _validateFields() {
    if (_experienceYears == 0) {
      _showSnackBar('Please select years of experience', isError: true);
      return false;
    }
    if (_selectedExpertise.isEmpty) {
      _showSnackBar('Please select at least one expertise area', isError: true);
      return false;
    }
    if (_selectedLanguages.isEmpty) {
      _showSnackBar('Please select at least one language', isError: true);
      return false;
    }
    return true;
  }

  void _submitForm() {
    if (!_validateFields()) return;

    final professionalData = {
      'professional': {
        'experienceYears': _experienceYears,
        'expertiseAreas': _selectedExpertise,
        'languages': _selectedLanguages,
      },
    };

    print('Professional Data: $professionalData');
    _showSnackBar('Professional details saved successfully!', isError: false);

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

                        // Experience Section
                        _buildSectionTitle('Experience', Icons.work_history),
                        const SizedBox(height: 15),
                        _buildExperienceSelector(),

                        const SizedBox(height: 25),

                        // Expertise Areas Section
                        _buildSectionTitle('Expertise Areas', Icons.star),
                        const SizedBox(height: 10),
                        Text(
                          'Select all services you can provide',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 15),
                        _buildExpertiseSelection(),

                        const SizedBox(height: 25),

                        // Languages Section
                        _buildSectionTitle('Languages', Icons.language),
                        const SizedBox(height: 10),
                        Text(
                          'Select languages you can speak',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 15),
                        _buildLanguageSelection(),

                        const SizedBox(height: 30),

                        // Submit Button
                           Buttonfield(
                            text: "Continue",
                            onPressed: state.isLoading
    ? null
    : () {
       if (!_validateFields()) return;
     //   if (_formKey.currentState!.validate()) {
          FocusManager.instance.primaryFocus?.unfocus();

          final vm = ref.read(onboardingVmProvider.notifier);

          vm.onBoarding3(
            context: context,
            data: OnboardingData(
           professional: Professional(
              experienceYears: _experienceYears,
              expertiseAreas: _selectedExpertise,
              languages: _selectedLanguages,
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
                  'Professional Details',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Tell us about your expertise',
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

  Widget _buildExperienceSelector() {
    return Container(
      padding: const EdgeInsets.all(20),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Years of Experience',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1C1C1E),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _experienceYears == 0
                        ? 'Select your experience'
                        : _experienceYears == 1
                            ? '1 Year'
                            : '$_experienceYears Years',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF5F6D), Color(0xFFFF9966)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _experienceYears == 0 ? '0' : '$_experienceYears',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              IconButton(
                onPressed: _experienceYears > 0
                    ? () => setState(() => _experienceYears--)
                    : null,
                icon: const Icon(Icons.remove_circle),
                color: const Color(0xFFFF5F6D),
                iconSize: 36,
              ),
              Expanded(
                child: SliderTheme(
                  data: SliderThemeData(
                    activeTrackColor: const Color(0xFFFF5F6D),
                    inactiveTrackColor: Colors.grey.shade300,
                    thumbColor: const Color(0xFFFF5F6D),
                    overlayColor: const Color(0xFFFF5F6D).withOpacity(0.2),
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 12,
                    ),
                  ),
                  child: Slider(
                    value: _experienceYears.toDouble(),
                    min: 0,
                    max: 30,
                    divisions: 30,
                    onChanged: (value) {
                      setState(() => _experienceYears = value.toInt());
                    },
                  ),
                ),
              ),
              IconButton(
                onPressed: _experienceYears < 30
                    ? () => setState(() => _experienceYears++)
                    : null,
                icon: const Icon(Icons.add_circle),
                color: const Color(0xFFFF5F6D),
                iconSize: 36,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Fresher',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade600,
                ),
              ),
              Text(
                'Expert (30+)',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExpertiseSelection() {
    return Column(
      children: [
        Container(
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
              if (_selectedExpertise.isNotEmpty) ...[
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF5F6D).withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_circle,
                        color: Color(0xFFFF5F6D),
                        size: 16,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Selected: ${_selectedExpertise.length}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFFF5F6D),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _selectedExpertise.map((expertise) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF5F6D), Color(0xFFFF9966)],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            expertise,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 6),
                          InkWell(
                            onTap: () {
                              setState(() {
                                _selectedExpertise.remove(expertise);
                              });
                            },
                            child: const Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 15),
                const Divider(),
                const SizedBox(height: 15),
              ],
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _availableExpertise.map((expertise) {
                  final isSelected = _selectedExpertise.contains(expertise['name']);
                  return InkWell(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          _selectedExpertise.remove(expertise['name']);
                        } else {
                          _selectedExpertise.add(expertise['name']);
                        }
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFFF5F6D).withOpacity(0.1)
                            : Colors.grey.shade100,
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFFFF5F6D)
                              : Colors.transparent,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            expertise['icon'],
                            size: 16,
                            color: isSelected
                                ? const Color(0xFFFF5F6D)
                                : Colors.grey.shade600,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            expertise['name'],
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? const Color(0xFFFF5F6D)
                                  : Colors.grey.shade700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 15),
        
        InkWell(
          onTap: _showAddCustomExpertise,
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: const Color(0xFFFF5F6D).withOpacity(0.3),
                width: 2,
                style: BorderStyle.solid,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade200,
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF5F6D).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.add,
                    color: Color(0xFFFF5F6D),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'Add Custom Expertise',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFFF5F6D),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLanguageSelection() {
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
          if (_selectedLanguages.isNotEmpty) ...[
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF5F6D).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_circle,
                    color: Color(0xFFFF5F6D),
                    size: 16,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Selected: ${_selectedLanguages.length}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFFF5F6D),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _selectedLanguages.map((language) {
                final langData = _availableLanguages.firstWhere(
                  (l) => l['name'] == language,
                );
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF5F6D), Color(0xFFFF9966)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        langData['icon'],
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        language,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 6),
                      InkWell(
                        onTap: () {
                          setState(() {
                            _selectedLanguages.remove(language);
                          });
                        },
                        child: const Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 15),
            const Divider(),
            const SizedBox(height: 15),
          ],
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _availableLanguages.map((language) {
              final isSelected = _selectedLanguages.contains(language['name']);
              return InkWell(
                onTap: () {
                  setState(() {
                    if (isSelected) {
                      _selectedLanguages.remove(language['name']);
                    } else {
                      _selectedLanguages.add(language['name']);
                    }
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFFFF5F6D).withOpacity(0.1)
                        : Colors.grey.shade100,
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFFFF5F6D)
                          : Colors.transparent,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        language['icon'],
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        language['name'],
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? const Color(0xFFFF5F6D)
                              : Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  
}