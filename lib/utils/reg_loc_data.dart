import 'package:flutter_riverpod/flutter_riverpod.dart';

class RegLocData {
  final double latitude;
  final double longitude;
  final String address;
  final String city;
  final String state;
  final String country;
  final String pincode;

  RegLocData({
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.city,
    this.state = '',
    this.country = '',  
    this.pincode = '',
  });
}

class LocationNotifier extends StateNotifier<RegLocData> {
  LocationNotifier()
      : super(RegLocData(
          latitude: 40.7128,
          longitude: -74.0060,
          address: "Manhattan, NY 10001",
          city: "New York",
          state: "NY",
          country: "USA",
          pincode: "10001",
        ));

  void updateLocation(RegLocData newLocation) {
    state = newLocation;
  }
}

final reglocationProvider = StateNotifierProvider<LocationNotifier, RegLocData>(
  (ref) => LocationNotifier(),
);