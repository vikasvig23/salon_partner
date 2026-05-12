import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nikait_customer/data/model/createService.dart';
import 'package:nikait_customer/data/model/getCategories.dart';
import 'package:nikait_customer/data/model/getServiceResp.dart';
import 'package:nikait_customer/helper/getDummyImage.dart';
import 'package:nikait_customer/utils/UiState.dart';
import 'package:nikait_customer/utils/Utility.dart';
import 'package:nikait_customer/ui/services/serviceVM.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class Service {
  final String id;
  final String name;
  final String description;
  final double price;
  final int duration; // in minutes
  final String salonId;
  final String partnerId;
  final String providerType;
  final String category;
  final String categoryName;
  final List<AddOn> addOns;
  final bool isActive;

  Service({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
    this.salonId = '',
    required this.partnerId,
    this.providerType = 'partner',
    required this.category,
    required this.categoryName,
    this.addOns = const [],
    this.isActive = true,
  });
}


class ServiceCategory {
  final String id;
  final String name;
  final IconData icon;
  final Color color;
  final List<Service> services;

  ServiceCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.services,
  });
}

class ServiceScreen extends ConsumerStatefulWidget {
  const ServiceScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<ServiceScreen> createState() =>
      _ServiceScreenState();
}

class _ServiceScreenState
    extends ConsumerState<ServiceScreen> {
  // Colors
  static const Color primary = Color(0xFFCB202D);
  static const Color bg = Color(0xFFF5F6FA);
  static const Color textDark = Color(0xFF1C1C1E);
  static const Color textMid = Color(0xFF6B7280);

  // Expanded categories tracking
  final Set<String> _expandedCategories = {};

  // Color palette for categories
  final List<Color> _categoryColors = [
    const Color(0xFFFF6B6B),
    const Color(0xFF6C63FF),
    const Color(0xFFE91E8C),
    const Color(0xFF10B981),
    const Color(0xFFF59E0B),
    const Color(0xFF3B82F6),
  ];

  // Icon palette for categories
  final List<IconData> _categoryIcons = [
    Icons.content_cut,
    Icons.face_retouching_natural,
    Icons.auto_awesome,
    Icons.spa,
    Icons.colorize,
    Icons.brush,
  ];

  @override
  void initState() {
    super.initState();
    // Fetch services on screen load
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(serviceVMProvider.notifier).getServices(context: context);
    });
  }

  void _toggleCategory(String? categoryId) {
    if (categoryId == null) return;
    setState(() {
      if (_expandedCategories.contains(categoryId)) {
        _expandedCategories.remove(categoryId);
      } else {
        _expandedCategories.add(categoryId);
      }
    });
  }

  Color _getCategoryColor(int index) {
    return _categoryColors[index % _categoryColors.length];
  }

  IconData _getCategoryIcon(int index) {
    return _categoryIcons[index % _categoryIcons.length];
  }

  @override
  Widget build(BuildContext context) {


          ref.listen<UiState>(serviceVMProvider, (previous, next) {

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
    final uiState = ref.watch(serviceVMProvider);
    final vm = ref.read(serviceVMProvider.notifier);

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildStatsBar(vm.services),
            Expanded(
              child: uiState.isLoading
                  ? _buildLoadingState()
                  : uiState.error != null
                      ? _buildErrorState(uiState.error!)
                      : vm.services == null || vm.services!.isEmpty
                          ? _buildEmptyState()
                          : _buildCategoriesList(vm.services!),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddServiceDialog(null),
        backgroundColor: primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'Add Service',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  // ─── HEADER ──────────────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFCB202D), Color(0xFFFF8C42)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: primary.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Services Management',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Manage your service categories & offerings',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white, size: 24),
            onPressed: () {
              ref.read(serviceVMProvider.notifier).getServices(context: context);
            },
          ),
        ],
      ),
    );
  }

  // ─── STATS BAR ───────────────────────────────────────────────────────────
  Widget _buildStatsBar(List<CategoryData>? categories) {
    final totalServices = categories?.fold<int>(
            0, (sum, category) => sum + (category.services?.length ?? 0)) ??
        0;
    final activeServices = categories?.fold<int>(
            0,
            (sum, category) =>
                sum +
                (category.services
                        ?.where((service) => service.status == true)
                        .length ??
                    0)) ??
        0;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: _buildStatItem(
              icon: Icons.category,
              label: 'Categories',
              value: '${categories?.length ?? 0}',
              color: const Color(0xFF6C63FF),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatItem(
              icon: Icons.local_offer,
              label: 'Total Services',
              value: '$totalServices',
              color: const Color(0xFFFF6B6B),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatItem(
              icon: Icons.check_circle,
              label: 'Active',
              value: '$activeServices',
              color: const Color(0xFF10B981),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: textMid,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ─── LOADING STATE ───────────────────────────────────────────────────────
  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(primary),
          ),
          const SizedBox(height: 16),
          Text(
            'Loading services...',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  // ─── ERROR STATE ─────────────────────────────────────────────────────────
  Widget _buildErrorState(String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red.shade400,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Error Loading Services',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: textDark,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              error,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                ref.read(serviceVMProvider.notifier).getServices(context: context);
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
              style: ElevatedButton.styleFrom(
                backgroundColor: primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── EMPTY STATE ─────────────────────────────────────────────────────────
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.category_outlined,
              size: 64,
              color: Colors.grey.shade400,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'No Services Found',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: textDark,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Add your first service to get started',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  // ─── CATEGORIES LIST ─────────────────────────────────────────────────────
  Widget _buildCategoriesList(List<CategoryData> categories) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return _buildCategoryCard(categories[index], index);
      },
    );
  }

  Widget _buildCategoryCard(CategoryData category, int index) {
    final isExpanded = _expandedCategories.contains(category.id);
    final categoryColor = _getCategoryColor(index);
    final categoryIcon = _getCategoryIcon(index);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Category Header
          InkWell(
            onTap: () => _toggleCategory(category.id),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    categoryColor.withOpacity(0.1),
                    categoryColor.withOpacity(0.05),
                  ],
                ),
                borderRadius: BorderRadius.vertical(
                  top: const Radius.circular(16),
                  bottom: isExpanded ? Radius.zero : const Radius.circular(16),
                ),
              ),
              child: Row(
                children: [
                  // Category Image or Icon
                  category.imageUrl != null && category.imageUrl!.isNotEmpty
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            category.imageUrl!,
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 50,
                                height: 50,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: categoryColor.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  categoryIcon,
                                  color: categoryColor,
                                  size: 24,
                                ),
                              );
                            },
                          ),
                        )
                      : Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: categoryColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            categoryIcon,
                            color: categoryColor,
                            size: 24,
                          ),
                        ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          category.name ?? 'Unknown Category',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: textDark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${category.services?.length ?? 0} services',
                          style: const TextStyle(
                            fontSize: 12,
                            color: textMid,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle, color: primary, size: 22),
                    onPressed: () => _showAddServiceDialog(null),
                    tooltip: 'Add Service',
                  ),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: textMid,
                  ),
                ],
              ),
            ),
          ),

          // Services List (Expanded)
          if (isExpanded && category.services != null) ...[
            Divider(height: 1, color: Colors.grey.shade200),
            ...category.services!.map((service) {
              return _buildServiceTile(service, categoryColor);
            }).toList(),
          ],
        ],
      ),
    );
  }

    void _showAddServiceDialog(ServiceCategory? category, [Service? service]) {

       final state = ref.watch(serviceVMProvider);

    final vm = ref.read(serviceVMProvider.notifier);
    final nameController = TextEditingController(text: service?.name ?? '');
    final descriptionController =
        TextEditingController(text: service?.description ?? '');
    final priceController =
        TextEditingController(text: service?.price.toString() ?? '');

        ServiceData? selectedCategory;

    int selectedDuration = service?.duration ?? 60;

    // Add-ons list
    List<AddOnReq> addOns = service?.addOns.cast<AddOnReq>() ?? [];

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFCB202D), Color(0xFFFF6B35)],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  service == null ? Icons.add : Icons.edit,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                service == null ? 'Add New Service' : 'Edit Service',
                style: const TextStyle(fontSize: 18),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Service Name
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: 'Service Name *',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      prefixIcon: const Icon(Icons.local_offer),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Description
                  TextField(
                    controller: descriptionController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Description *',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      prefixIcon: const Icon(Icons.description),
                      alignLabelWithHint: true,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Price
                  TextField(
                    controller: priceController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: 'Price *',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      prefixIcon: const Icon(Icons.currency_rupee),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Category Dropdown
                  InkWell(
                    onTap: () async {

                    await vm.getCategories(context: context);

                    if (vm.categories.isNotEmpty) {

                     _showCategoryPicker(
                      context,
                      selectedCategory ?? vm.categories.first,
                      (category) {
                        setState(() {
                          selectedCategory = category;
                        });
                      },
                    );
                    }
                  },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Container(
                            // padding: const EdgeInsets.all(8),
                            // decoration: BoxDecoration(
                            //   color: selectedCategory!.color.withOpacity(0.1),
                            //   borderRadius: BorderRadius.circular(8),
                            // ),
                            // child: Icon(
                            //   selectedCategory!.icon,
                            //   color: selectedCategory!.color,
                            //   size: 20,
                            // ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Category *',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  selectedCategory?.name ?? "Select Category",
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: textDark,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.arrow_drop_down, color: textMid),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Duration Picker
                  InkWell(
                    onTap: () {
                      _showDurationPicker(
                        context,
                        selectedDuration,
                        (duration) {
                          setState(() {
                            selectedDuration = duration;
                          });
                        },
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.access_time,
                              color: primary,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Duration *',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '$selectedDuration minutes',
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: textDark,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.arrow_drop_down, color: textMid),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Add-ons Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Add-ons',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: textDark,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {
                          _showAddAddonDialog((addon) {
                            setState(() {
                              addOns.add(addon);
                            });
                          });
                        },
                        icon: const Icon(Icons.add_circle, size: 18),
                        label: const Text('Add'),
                        style: TextButton.styleFrom(
                          foregroundColor: primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Add-ons List
                  if (addOns.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.info_outline, color: Colors.grey.shade600),
                          const SizedBox(width: 8),
                          Text(
                            'No add-ons added',
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    )
                  else
                    ...addOns.asMap().entries.map((entry) {
                      final index = entry.key;
                      final addon = entry.value;
                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.orange.shade100,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Icon(
                                Icons.add_circle_outline,
                                size: 16,
                                color: Colors.orange.shade800,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    addon.name,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: textDark,
                                    ),
                                  ),
                                  Text(
                                    '₹${addon.price.toStringAsFixed(0)}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: primary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, size: 20),
                              color: Colors.red,
                              onPressed: () {
                                setState(() {
                                  addOns.removeAt(index);
                                });
                              },
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed:state.isLoading
    ? null
    : () async {
     //  _showAddServiceDialog(null),
     //   if (_formKey.currentState!.validate()) {
          FocusManager.instance.primaryFocus?.unfocus();

          final vm = ref.read(serviceVMProvider.notifier);

          final multipartImage = await getDummyImage();

              vm.postcreateService(
                context: context,
                name: nameController.text,
                description: descriptionController.text,
                price: int.parse(priceController.text),
                duration: selectedDuration,
                category: selectedCategory!.id,
                addOns: addOns,
                image: multipartImage,
                onSuccess: () {},
              );
        
      },
              
              // {
              //   if (nameController.text.isEmpty ||
              //       descriptionController.text.isEmpty ||
              //       priceController.text.isEmpty) {
              //     ScaffoldMessenger.of(context).showSnackBar(
              //       const SnackBar(
              //         content: Text('Please fill all required fields'),
              //         backgroundColor: Colors.red,
              //       ),
              //     );
              //     return;
              //   }

              //   final serviceData = {
              //     'name': nameController.text,
              //     'description': descriptionController.text,
              //     'price': double.parse(priceController.text),
              //     'duration': selectedDuration,
              //     'salon_id': '',
              //     'partner_id': _partnerId,
              //     'providerType': 'partner',
              //     'category': selectedCategory!.id,
              //     'addOns': addOns.map((addon) => addon.toJson()).toList(),
              //   };

              //   print('Service Data: $serviceData');

              //   Navigator.pop(context);
              //   _showSnackBar(service == null
              //       ? 'Service "${nameController.text}" added'
              //       : 'Service updated');
              // },
              style: ElevatedButton.styleFrom(
                backgroundColor: primary,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(service == null ? 'Add Service' : 'Save Changes'),
            ),
          ],
        ),
      ),
    );
  }
 void _showEditServiceDialog(Service service, ServiceCategory category) {
    _showAddServiceDialog(category, service);
  }


   void _showAddAddonDialog(Function(AddOnReq) onAdd) {

  final nameController = TextEditingController();
  final priceController = TextEditingController();

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      title: const Text('Add Add-on'),

      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          TextField(
            controller: nameController,
            decoration: InputDecoration(
              labelText: 'Add-on Name',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              prefixIcon: const Icon(Icons.add_circle_outline),
            ),
          ),

          const SizedBox(height: 12),

          TextField(
            controller: priceController,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            decoration: InputDecoration(
              labelText: 'Price',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              prefixIcon: const Icon(Icons.currency_rupee),
            ),
          ),
        ],
      ),

      actions: [

        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),

        ElevatedButton(
          onPressed: () {

            if (nameController.text.isNotEmpty &&
                priceController.text.isNotEmpty) {

              onAdd(
                AddOnReq(
                  name: nameController.text,
                  price: int.parse(priceController.text),
                ),
              );

              Navigator.pop(context);
            }
          },

          style: ElevatedButton.styleFrom(
            backgroundColor: primary,
            foregroundColor: Colors.white,
          ),

          child: const Text('Add'),
        ),
      ],
    ),
  );
}

    final List<int> _durationOptions = [
    15, 30, 45, 60, 75, 90, 105, 120, 150, 180, 210, 240
  ];


    void _showDurationPicker(
    BuildContext context,
    int selected,
    Function(int) onSelect,
  ) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle bar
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
              'Select Duration',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: textDark,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 300,
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: _durationOptions.length,
                itemBuilder: (context, index) {
                  final duration = _durationOptions[index];
                  final isSelected = duration == selected;
                  return InkWell(
                    onTap: () {
                      onSelect(duration);
                      Navigator.pop(context);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: isSelected
                            ? const LinearGradient(
                                colors: [Color(0xFFCB202D), Color(0xFFFF6B35)],
                              )
                            : null,
                        color: isSelected ? null : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected ? primary : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$duration',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: isSelected ? Colors.white : textDark,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'mins',
                            style: TextStyle(
                              fontSize: 11,
                              color: isSelected ? Colors.white70 : textMid,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }


  void _showCategoryPicker(
  BuildContext context,
  ServiceData? selectedCategory,
  Function(ServiceData) onSelect,
){ 
      final vm = ref.read(serviceVMProvider.notifier);
    showModalBottomSheet(
      
  context: context,
  isScrollControlled: true,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  ),
  builder: (context) => DraggableScrollableSheet(
    expand: false,
    initialChildSize: 0.6,
    minChildSize: 0.4,
    maxChildSize: 0.9,
    builder: (context, scrollController) {
      return Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle bar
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
              'Select Category',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: textDark,
              ),
            ),

            const SizedBox(height: 16),

      Expanded(
  child: ListView.builder(
    controller: scrollController,
    itemCount: vm.categories.length,
    itemBuilder: (context, index) {

      final category = vm.categories[index];

      final isSelected =
          category.id == category.id;

      return InkWell(
        onTap: () {
          onSelect(category);
          Navigator.pop(context);
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [

              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.pink.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.category,
                  color: Colors.pink,
                  size: 24,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  category.name,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: isSelected
                        ? FontWeight.w700
                        : FontWeight.w600,
                    color: textDark,
                  ),
                ),
              ),

              if (isSelected)
                const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                ),
            ],
          ),
        ),
      );
    },
  ),
)
          ],
        ),
      );
    },
  ),
);
  }

  Widget _buildServiceTile(ServiceItem service, Color categoryColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade100),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        service.name ?? 'Unnamed Service',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: textDark,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: service.status == true
                            ? const Color(0xFF10B981).withOpacity(0.1)
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        service.status == true ? 'Active' : 'Inactive',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: service.status == true
                              ? const Color(0xFF10B981)
                              : textMid,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  service.description ?? 'No description',
                  style: const TextStyle(
                    fontSize: 12,
                    color: textMid,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.currency_rupee, size: 14, color: categoryColor),
                    Text(
                      '${service.price ?? 0}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: categoryColor,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Icon(Icons.access_time, size: 14, color: textMid),
                    const SizedBox(width: 4),
                    Text(
                      '${service.duration ?? 0} mins',
                      style: const TextStyle(
                        fontSize: 12,
                        color: textMid,
                      ),
                    ),
                    if (service.addOns != null && service.addOns!.isNotEmpty) ...[
                      const SizedBox(width: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange.shade100,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '${service.addOns!.length} Add-ons',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: Colors.orange.shade800,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            children: [
              IconButton(
                icon: const Icon(Icons.edit_outlined, size: 20),
                color: categoryColor,
                onPressed: () {
                  // Edit service
                },
                tooltip: 'Edit',
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, size: 20),
                color: Colors.red,
                onPressed: () {
                  // Delete service
                },
                tooltip: 'Delete',
              ),
            ],
          ),
        ],
      ),
    );
  }
}