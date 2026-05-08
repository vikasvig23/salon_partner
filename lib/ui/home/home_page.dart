import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';


// ─── Booking Request Model ─────────────────────────────────────────────────
class BookingRequest {
  final String id;
  final String customerName;
  final String customerImage;
  final String serviceName;
  final String serviceType; // 'home' or 'salon'
  final DateTime dateTime;
  final double price;
  final String status; // 'new', 'ongoing', 'completed', 'cancelled'
  final String customerAddress;
  final String customerPhone;
  final int duration; // in minutes

  const BookingRequest({
    required this.id,
    required this.customerName,
    required this.customerImage,
    required this.serviceName,
    required this.serviceType,
    required this.dateTime,
    required this.price,
    required this.status,
    required this.customerAddress,
    required this.customerPhone,
    required this.duration,
  });
}

// ─── Home Screen ───────────────────────────────────────────────────────────
class HomePage extends ConsumerStatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage>
    with SingleTickerProviderStateMixin {

        int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  late TabController _tabController;

  // Colors
  static const Color primary = Color(0xFFCB202D);
  static const Color bg = Color(0xFFF5F6FA);
  static const Color textDark = Color(0xFF1C1C1E);
  static const Color textMid = Color(0xFF6B7280);
  static const Color gold = Color(0xFFF59E0B);
  static const Color green = Color(0xFF10B981);

  // Dummy data
  final List<BookingRequest> _newRequests = [
    BookingRequest(
      id: '1',
      customerName: 'Priya Sharma',
      customerImage: 'https://i.pravatar.cc/150?img=1',
      serviceName: 'Bridal Makeup',
      serviceType: 'home',
      dateTime: DateTime.now().add(const Duration(hours: 2)),
      price: 2499,
      status: 'new',
      customerAddress: '123 Park Street, Manhattan, NY 10001',
      customerPhone: '+919876543210',
      duration: 120,
    ),
    BookingRequest(
      id: '2',
      customerName: 'Rahul Kumar',
      customerImage: 'https://i.pravatar.cc/150?img=12',
      serviceName: 'Haircut & Styling',
      serviceType: 'salon',
      dateTime: DateTime.now().add(const Duration(hours: 4)),
      price: 599,
      status: 'new',
      customerAddress: 'In-Salon Service',
      customerPhone: '+919876543211',
      duration: 45,
    ),
    BookingRequest(
      id: '3',
      customerName: 'Anjali Verma',
      customerImage: 'https://i.pravatar.cc/150?img=5',
      serviceName: 'Full Body Massage',
      serviceType: 'home',
      dateTime: DateTime.now().add(const Duration(days: 1)),
      price: 1299,
      status: 'new',
      customerAddress: '456 Oak Avenue, Brooklyn, NY 11201',
      customerPhone: '+919876543212',
      duration: 90,
    ),
  ];

  final List<BookingRequest> _ongoingRequests = [
    BookingRequest(
      id: '4',
      customerName: 'Sneha Reddy',
      customerImage: 'https://i.pravatar.cc/150?img=9',
      serviceName: 'Hair Color & Highlights',
      serviceType: 'salon',
      dateTime: DateTime.now().subtract(const Duration(minutes: 30)),
      price: 1499,
      status: 'ongoing',
      customerAddress: 'In-Salon Service',
      customerPhone: '+919876543213',
      duration: 90,
    ),
    BookingRequest(
      id: '5',
      customerName: 'Vikram Singh',
      customerImage: 'https://i.pravatar.cc/150?img=13',
      serviceName: 'Spa & Facial',
      serviceType: 'home',
      dateTime: DateTime.now().subtract(const Duration(hours: 1)),
      price: 1899,
      status: 'ongoing',
      customerAddress: '789 Elm Road, Queens, NY 11354',
      customerPhone: '+919876543214',
      duration: 60,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildStatsCards(),
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildNewRequestsList(),
                  _buildOngoingRequestsList(),
                ],
              ),
            ),
          ],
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _getGreeting(),
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Glamour Studio',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
              Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: CircleAvatar(
                      radius: 24,
                      backgroundImage: NetworkImage(
                        'https://i.pravatar.cc/150?img=25',
                      ),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: green,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── STATS CARDS ─────────────────────────────────────────────────────────
  Widget _buildStatsCards() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: _buildStatCard(
              icon: Icons.pending_actions,
              label: 'New Requests',
              value: '${_newRequests.length}',
              color: const Color(0xFFFF6B6B),
              gradientEnd: const Color(0xFFFF8E53),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatCard(
              icon: Icons.schedule,
              label: 'Ongoing',
              value: '${_ongoingRequests.length}',
              color: const Color(0xFF6C63FF),
              gradientEnd: const Color(0xFF9B59B6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    required Color gradientEnd,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, gradientEnd],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ─── TAB BAR ─────────────────────────────────────────────────────────────
  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(4),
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
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFCB202D), Color(0xFFFF6B35)],
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        labelColor: Colors.white,
        unselectedLabelColor: textMid,
        labelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
        tabs: [
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.fiber_new, size: 18),
                const SizedBox(width: 6),
                Text('New (${_newRequests.length})'),
              ],
            ),
          ),
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.access_time, size: 18),
                const SizedBox(width: 6),
                Text('Ongoing (${_ongoingRequests.length})'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── NEW REQUESTS LIST ───────────────────────────────────────────────────
  Widget _buildNewRequestsList() {
    if (_newRequests.isEmpty) {
      return _buildEmptyState(
        icon: Icons.inbox,
        title: 'No New Requests',
        subtitle: 'New booking requests will appear here',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _newRequests.length,
      itemBuilder: (context, index) {
        return _buildRequestCard(_newRequests[index], isNew: true);
      },
    );
  }

  // ─── ONGOING REQUESTS LIST ───────────────────────────────────────────────
  Widget _buildOngoingRequestsList() {
    if (_ongoingRequests.isEmpty) {
      return _buildEmptyState(
        icon: Icons.check_circle_outline,
        title: 'No Ongoing Services',
        subtitle: 'Accepted bookings will appear here',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _ongoingRequests.length,
      itemBuilder: (context, index) {
        return _buildRequestCard(_ongoingRequests[index], isNew: false);
      },
    );
  }

  // ─── REQUEST CARD ────────────────────────────────────────────────────────
  Widget _buildRequestCard(BookingRequest request, {required bool isNew}) {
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
          // Header with customer info
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundImage: NetworkImage(request.customerImage),
                    ),
                    if (!isNew)
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            color: green,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        request.customerName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        request.serviceName,
                        style: const TextStyle(
                          fontSize: 13,
                          color: textMid,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: request.serviceType == 'home'
                        ? const Color(0xFF10B981).withOpacity(0.1)
                        : const Color(0xFF6C63FF).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        request.serviceType == 'home'
                            ? Icons.home
                            : Icons.store,
                        size: 14,
                        color: request.serviceType == 'home'
                            ? const Color(0xFF10B981)
                            : const Color(0xFF6C63FF),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        request.serviceType == 'home' ? 'Home' : 'Salon',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: request.serviceType == 'home'
                              ? const Color(0xFF10B981)
                              : const Color(0xFF6C63FF),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Divider
          Divider(height: 1, color: Colors.grey.shade200),

          // Details
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildDetailItem(
                        icon: Icons.calendar_today,
                        label: DateFormat('MMM dd, yyyy').format(request.dateTime),
                      ),
                    ),
                    Expanded(
                      child: _buildDetailItem(
                        icon: Icons.access_time,
                        label: DateFormat('hh:mm a').format(request.dateTime),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildDetailItem(
                        icon: Icons.timer,
                        label: '${request.duration} mins',
                      ),
                    ),
                    Expanded(
                      child: _buildDetailItem(
                        icon: Icons.currency_rupee,
                        label: '₹${request.price.toStringAsFixed(0)}',
                        isPrice: true,
                      ),
                    ),
                  ],
                ),
                if (request.serviceType == 'home') ...[
                  const SizedBox(height: 12),
                  _buildDetailItem(
                    icon: Icons.location_on,
                    label: request.customerAddress,
                    fullWidth: true,
                  ),
                ],
              ],
            ),
          ),

          // Action Buttons
          if (isNew) ...[
            Divider(height: 1, color: Colors.grey.shade200),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _showRejectDialog(request),
                      icon: const Icon(Icons.close, size: 18),
                      label: const Text('Reject'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: () => _acceptRequest(request),
                      icon: const Icon(Icons.check, size: 18),
                      label: const Text('Accept'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ] else ...[
            Divider(height: 1, color: Colors.grey.shade200),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _callCustomer(request),
                      icon: const Icon(Icons.phone, size: 18),
                      label: const Text('Call'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: primary,
                        side: const BorderSide(color: primary),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: () => _completeService(request),
                      icon: const Icon(Icons.check_circle, size: 18),
                      label: const Text('Mark Complete'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String label,
    bool isPrice = false,
    bool fullWidth = false,
  }) {
    return Row(
      mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(icon, size: 14, color: primary),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isPrice ? FontWeight.w700 : FontWeight.w500,
              color: isPrice ? primary : textDark,
            ),
            maxLines: fullWidth ? 2 : 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  // ─── EMPTY STATE ─────────────────────────────────────────────────────────
  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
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
            child: Icon(icon, size: 64, color: Colors.grey.shade400),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: textDark,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 14,
              color: textMid,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ─── ACTIONS ─────────────────────────────────────────────────────────────
  void _acceptRequest(BookingRequest request) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 12),
            Text('Accepted booking for ${request.customerName}'),
          ],
        ),
        backgroundColor: green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(20),
      ),
    );
  }

  void _showRejectDialog(BookingRequest request) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Reject Booking?'),
        content: Text(
            'Are you sure you want to reject this booking from ${request.customerName}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Booking rejected')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Reject'),
          ),
        ],
      ),
    );
  }

  void _callCustomer(BookingRequest request) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Calling ${request.customerName}...'),
      ),
    );
  }

  void _completeService(BookingRequest request) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 12),
            const Text('Service marked as complete'),
          ],
        ),
        backgroundColor: green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(20),
      ),
    );
  }
}