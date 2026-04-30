import 'package:flutter/material.dart';
import 'package:nikait_customer/auth/phone_login/login.dart';
import 'package:nikait_customer/utils/secure_storage.dart';
import '../theme/dracula_theme.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: draculaTheme,
      child: Scaffold(
        backgroundColor: const Color(0xFF282A36),
        body: IndexedStack(
          index: _selectedIndex,
          children: [
            _buildHomeTab(),
            _buildOrdersTab(),
            _buildProfileTab(),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: const Color(0xFFBD93F9),
          unselectedItemColor: const Color(0xFF6272A4),
          backgroundColor: const Color(0xFF282A36),
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Orders'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }

  // 🔹 Home Tab
  Widget _buildHomeTab() {
    final List<Map<String, dynamic>> categories = [
      {'icon': Icons.store, 'label': 'Salon'},
      {'icon': Icons.cloud, 'label': 'Cloud Partner'},
    ];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Categories",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                physics: const BouncingScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                  childAspectRatio: 1.2,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFBD93F9), Color(0xFF6272A4)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black45,
                          offset: Offset(2, 4),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(category['icon'], size: 50, color: Colors.white),
                        const SizedBox(height: 16),
                        Text(
                          category['label'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  } 

  // 🔹 Orders Tab
  Widget _buildOrdersTab() {
    final List<Map<String, String>> orders = [
      {'name': 'Alice Johnson', 'service': 'Haircut', 'time': '10:00 AM', 'status': 'Pending'},
      {'name': 'Sophia Lee', 'service': 'Facial', 'time': '11:30 AM', 'status': 'Accepted'},
      {'name': 'Michael Brown', 'service': 'Spa', 'time': '2:00 PM', 'status': 'Pending'},
    ];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Orders",
              style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: orders.length,
                itemBuilder: (context, index) {
                  final order = orders[index];
                  return Card(
                    color: const Color(0xFF44475A),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: ListTile(
                      title: Text(order['name']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      subtitle: Text("${order['service']} • ${order['time']}", style: const TextStyle(color: Colors.grey)),
                      trailing: order['status'] == 'Pending'
                          ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.check, color: Colors.green),
                            onPressed: () {},
                          ),
                          IconButton(
                            icon: const Icon(Icons.close, color: Colors.red),
                            onPressed: () {},
                          ),
                        ],
                      )
                          : const Icon(Icons.check_circle, color: Colors.green),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleLogout(BuildContext context) async {
  final storage = SecureStorageService();

  await storage.clearAll(); // ✅ REMOVE TOKENS

  // Optional: show message
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text("Logged out successfully")),
  );
Navigator.pushAndRemoveUntil(
  context,
  MaterialPageRoute(builder: (context) => const Login()),
  (route) => false, // 🔥 removes all previous screens
);
}

  // 🔹 Profile Tab
  Widget _buildProfileTab() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage("assets/salon_banner.jpg"),
            ),
            const SizedBox(height: 12),
            const Text(
              "John Doe",
              style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text("Salon Owner", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            Card(
              color: const Color(0xFF44475A),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: ListTile(
                leading: const Icon(Icons.email, color: Colors.white),
                title: const Text("john@example.com", style: TextStyle(color: Colors.white)),
              ),
            ),
            Card(
              color: const Color(0xFF44475A),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: ListTile(
                leading: const Icon(Icons.phone, color: Colors.white),
                title: const Text("+91 98765 43210", style: TextStyle(color: Colors.white)),
              ),
            ),
            
             Card(
              color: const Color(0xFF44475A),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: ListTile(
                leading: const Icon(Icons.logout, color: Colors.white),
                title: const Text("Logout", style: TextStyle(color: Colors.white)),
                   onTap: () async {
      await _handleLogout(context);
    },
              ),
            ),
          ],
        ),
      ),
    );
  }
}