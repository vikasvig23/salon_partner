import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Profilescreen extends ConsumerStatefulWidget {
  const Profilescreen({Key? key}) : super(key: key);

  @override
  ConsumerState<Profilescreen> createState() => _ProfilescreenState();
}

class _ProfilescreenState extends ConsumerState<Profilescreen> {
  // Colors
  static const Color primary = Color(0xFFCB202D);
  static const Color bg = Color(0xFFF5F6FA);
  static const Color textDark = Color(0xFF1C1C1E);
  static const Color textMid = Color(0xFF6B7280);

  // Dummy data - Replace with actual data from provider
  final String salonName = 'Glamour Studio';
  final String ownerName = 'Priya Sharma';
  final String email = 'glamour@studio.com';
  final String phone = '+91 9876543210';
  final String address = '123 Park Street, Manhattan, NY 10001';
  final String profileImage = 'https://i.pravatar.cc/150?img=25';

@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: bg,

    body: SingleChildScrollView(
      child: Column(
        children: [

          /// HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 50, 16, 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFFF5F6D),
                  Color(0xFFFF9966),
                ],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),

            child: Column(
              children: [

                /// PROFILE IMAGE
                CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 42,
                    backgroundImage:
                        AssetImage("assets/salon_banner.jpg"),
                  ),
                ),

                const SizedBox(height: 10),

                /// SALON NAME
                Text(
                  salonName,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 5),

                /// OWNER NAME
                Text(
                  'Owner: $ownerName',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          /// MENU SECTION
          _buildMenuSection(),

          const SizedBox(height: 80),
        ],
      ),
    ),
  );
}

  // ─── SLIVER APP BAR ──────────────────────────────────────────────────────
  // Widget _buildSliverAppBar() {
  //   return SliverAppBar(
  //     expandedHeight: 200,
  //     pinned: true,
  //     elevation: 0,
  //     backgroundColor: Colors.white,
  //     flexibleSpace: FlexibleSpaceBar(
  //       background: Container(
  //          width: double.infinity,
  //             padding: const EdgeInsets.fromLTRB(16, 50, 16, 20),
  //             decoration: const BoxDecoration(
  //               gradient: LinearGradient(
  //                 colors: [Color(0xFFFF5F6D), Color(0xFFFF9966)],
  //               ),
  //               borderRadius: BorderRadius.only(
  //                 bottomLeft: Radius.circular(30),
  //                 bottomRight: Radius.circular(30),
  //               ),
  //             ),

  //              child: Column(
  //               children: [

  //                 /// PROFILE IMAGE
  //                 CircleAvatar(
  //                   radius: 45,
  //                   backgroundColor: Colors.white,
  //                   child: CircleAvatar(
  //                     radius: 42,
  //                     backgroundImage:
  //                         AssetImage("assets/salon_banner.jpg"),
  //                   ),
  //                 ),

  //                 const SizedBox(height: 10),

  //                 /// NAME
  //               Text(
  //             salonName,
  //             style: const TextStyle(
  //               fontSize: 24,
  //               fontWeight: FontWeight.w900,
  //               color: Colors.white,
  //             ),
  //           ),

  //                 const SizedBox(height: 5),

  //                  Text(
  //             'Owner: $ownerName',
  //             style: TextStyle(
  //               fontSize: 14,
  //               color: Colors.white,
  //             ),
  //           ),
  //               ],
  //             ),
         
  //       ),
  //     ),
      
  //   );
  // }

  // ─── PROFILE INFO ────────────────────────────────────────────────────────
  // Widget _buildProfileInfo() {
  //   return Transform.translate(
  //     offset: const Offset(0, -50),
  //     child: Container(
  //       margin: const EdgeInsets.symmetric(horizontal: 16),
  //       padding: const EdgeInsets.all(20),
  //       decoration: BoxDecoration(
  //         color: Colors.white,
  //         borderRadius: BorderRadius.circular(20),
  //         boxShadow: [
  //           BoxShadow(
  //             color: Colors.grey.shade300,
  //             blurRadius: 20,
  //             offset: const Offset(0, 10),
  //           ),
  //         ],
  //       ),
  //       child: Column(
  //         children: [
  //           // Profile Picture
  //           Stack(
  //             children: [
  //               Container(
  //                 padding: const EdgeInsets.all(4),
  //                 decoration: BoxDecoration(
  //                   shape: BoxShape.circle,
  //                   gradient: const LinearGradient(
  //                     colors: [Color(0xFFCB202D), Color(0xFFFF8C42)],
  //                   ),
  //                 ),
  //                 child: CircleAvatar(
  //                   radius: 50,
  //                   backgroundColor: Colors.white,
  //                   child: CircleAvatar(
  //                     radius: 46,
  //                     backgroundImage: NetworkImage(profileImage),
  //                   ),
  //                 ),
  //               ),
  //               Positioned(
  //                 bottom: 0,
  //                 right: 0,
  //                 child: Container(
  //                   padding: const EdgeInsets.all(8),
  //                   decoration: BoxDecoration(
  //                     gradient: const LinearGradient(
  //                       colors: [Color(0xFFCB202D), Color(0xFFFF8C42)],
  //                     ),
  //                     shape: BoxShape.circle,
  //                     border: Border.all(color: Colors.white, width: 3),
  //                   ),
  //                   child: const Icon(
  //                     Icons.camera_alt,
  //                     color: Colors.white,
  //                     size: 16,
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //           const SizedBox(height: 16),

  //           // Salon Name
  //           Text(
  //             salonName,
  //             style: const TextStyle(
  //               fontSize: 24,
  //               fontWeight: FontWeight.w900,
  //               color: textDark,
  //             ),
  //           ),
  //           const SizedBox(height: 4),

  //           // Owner Name
  //           Text(
  //             'Owner: $ownerName',
  //             style: TextStyle(
  //               fontSize: 14,
  //               color: Colors.grey.shade600,
  //             ),
  //           ),
  //           const SizedBox(height: 16),

  //           // Contact Info
  //           _buildInfoRow(Icons.email, email),
  //           const SizedBox(height: 8),
  //           _buildInfoRow(Icons.phone, phone),
  //           const SizedBox(height: 8),
  //           _buildInfoRow(Icons.location_on, address),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 16, color: primary),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              color: textMid,
            ),
          ),
        ),
      ],
    );
  }

  // ─── MENU SECTION ────────────────────────────────────────────────────────
  Widget _buildMenuSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // Business Settings
          _buildSectionTitle('Business Settings'),
          const SizedBox(height: 12),
          _buildMenuCard([
            _buildMenuItem(
              icon: Icons.account_balance,
              title: 'Bank Details',
              subtitle: 'Manage your bank account',
              color: const Color(0xFF6C63FF),
              onTap: () => _navigateToBankDetails(),
            ),
            _buildDivider(),
            _buildMenuItem(
              icon: Icons.access_time,
              title: 'Working Hours',
              subtitle: 'Set your salon timings',
              color: const Color(0xFF10B981),
              onTap: () => _navigateToWorkingHours(),
            ),
            _buildDivider(),
            _buildMenuItem(
              icon: Icons.local_offer,
              title: 'Offers & Discounts',
              subtitle: 'Manage promotional offers',
              color: const Color(0xFFF59E0B),
              onTap: () => _navigateToOffers(),
            ),
            _buildDivider(),
            _buildMenuItem(
              icon: Icons.photo_library,
              title: 'Salon Gallery',
              subtitle: 'Upload salon photos',
              color: const Color(0xFFE91E8C),
              onTap: () => _navigateToGallery(),
            ),
          ]),

          const SizedBox(height: 20),

          // Account Settings
          _buildSectionTitle('Account'),
          const SizedBox(height: 12),
          _buildMenuCard([
            _buildMenuItem(
              icon: Icons.settings,
              title: 'Settings',
              subtitle: 'App preferences',
              color: const Color(0xFF3B82F6),
              onTap: () {},
            ),
            _buildDivider(),
            _buildMenuItem(
              icon: Icons.help_outline,
              title: 'Help & Support',
              subtitle: 'Get help',
              color: const Color(0xFF8B5CF6),
              onTap: () {},
            ),
            _buildDivider(),
            _buildMenuItem(
              icon: Icons.info_outline,
              title: 'About',
              subtitle: 'App version & info',
              color: const Color(0xFF06B6D4),
              onTap: () {},
            ),
          ]),

          const SizedBox(height: 20),

          // Logout Button
          _buildLogoutButton(),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: textDark,
        ),
      ),
    );
  }

  Widget _buildMenuCard(List<Widget> children) {
    return Container(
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
      child: Column(children: children),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Divider(height: 1, color: Colors.grey.shade200),
    );
  }

  Widget _buildLogoutButton() {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.red.shade400,
            Colors.red.shade600,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.red.shade200,
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: _showLogoutDialog,
        icon: const Icon(Icons.logout, color: Colors.white),
        label: const Text(
          'Logout',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  // ─── NAVIGATION METHODS ──────────────────────────────────────────────────
  void _navigateToBankDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const BankDetailsScreen(),
      ),
    );
  }

  void _navigateToWorkingHours() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const WorkingHoursScreen(),
      ),
    );
  }

  void _navigateToOffers() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const OffersScreen(),
      ),
    );
  }

  void _navigateToGallery() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SalonGalleryScreen(),
      ),
    );
  }

  // ─── LOGOUT DIALOG ───────────────────────────────────────────────────────
  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.logout,
                  size: 40,
                  color: Colors.red.shade400,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Logout',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: textDark,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Are you sure you want to logout?',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.grey.shade300),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: textDark,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context); // Close dialog
                        _performLogout();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade400,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Yes, Logout',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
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

  void _performLogout() {
    // Perform logout logic here
    // Clear user data, tokens, etc.
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 12),
            Text('Logged out successfully'),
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

    // Navigate to login screen
    // Navigator.pushReplacementNamed(context, '/login');
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// PLACEHOLDER SCREENS
// ═══════════════════════════════════════════════════════════════════════════

class BankDetailsScreen extends StatelessWidget {
  const BankDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bank Details'),
        backgroundColor: const Color(0xFFCB202D),
      ),
      body: const Center(
        child: Text('Bank Details Screen'),
      ),
    );
  }
}

class WorkingHoursScreen extends StatelessWidget {
  const WorkingHoursScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Working Hours'),
        backgroundColor: const Color(0xFFCB202D),
      ),
      body: const Center(
        child: Text('Working Hours Screen'),
      ),
    );
  }
}

class OffersScreen extends StatelessWidget {
  const OffersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Offers & Discounts'),
        backgroundColor: const Color(0xFFCB202D),
      ),
      body: const Center(
        child: Text('Offers Screen'),
      ),
    );
  }
}

class SalonGalleryScreen extends StatelessWidget {
  const SalonGalleryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Salon Gallery'),
        backgroundColor: const Color(0xFFCB202D),
      ),
      body: const Center(
        child: Text('Gallery Screen'),
      ),
    );
  }
}