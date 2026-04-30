import 'package:flutter/material.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {

    final List<Map<String, dynamic>> gridItems = [
      {'icon': Icons.content_cut, 'label': 'Haircut'},
      {'icon': Icons.face_retouching_natural, 'label': 'Facial'},
      {'icon': Icons.spa, 'label': 'Spa Therapy'},
      {'icon': Icons.brush, 'label': 'Makeup'},
      {'icon': Icons.pan_tool, 'label': 'Nail Art'},
      {'icon': Icons.color_lens, 'label': 'Hair Coloring'},
      {'icon': Icons.wc, 'label': 'Grooming'},
      {'icon': Icons.star, 'label': 'Special Packages'},
    ];
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.2,
        ),
        itemCount: gridItems.length,
        itemBuilder: (context, index) {
          final item = gridItems[index];
          return Card(
            color: Theme.of(context).primaryColor,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {},
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(item['icon'], size: 48, color: Colors.white),
                  const SizedBox(height: 12),
                  Text(item['label'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
class AppointmentTab extends StatelessWidget {
  const AppointmentTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Appointment Page'));
  }
}

class ServicesTab extends StatelessWidget {
  const ServicesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Services Page'));
  }
}

class EventTab extends StatelessWidget {
  const EventTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Event Page'));
  }
}

class OffersTab extends StatelessWidget {
  const OffersTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Offers Page'));
  }
}

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Profile Page'));
  }
}

class MoreTab extends StatelessWidget {
  const MoreTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('More Page'));
  }
}
