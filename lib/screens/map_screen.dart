import 'dart:async';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class MapScreen extends StatefulWidget {
  final List<String> filterGroups; // e.g., ['A+', 'B-']
  const MapScreen({super.key, required this.filterGroups});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final Completer<GoogleMapController> _controller = Completer();
  LatLng? _currentPosition;
  final Set<Marker> _markers = {};

  late BitmapDescriptor bloodIcon;

  @override
  void initState() {
    super.initState();

    _loadCustomMarker();
    _checkPermissionsAndLoadMap();
  }

  Future<void> _loadCustomMarker() async {
    bloodIcon = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(48, 48)),
      'assets/images/blood-drop.jpg',
    );
  }

  Future<void> _checkPermissionsAndLoadMap() async {
    final locationStatus = await Permission.location.request();

    if (locationStatus.isGranted) {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        _currentPosition = LatLng(position.latitude, position.longitude);
      });

      _loadDonors(); // mock or Firebase
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Location permission is required")),
      );
    }
  }

  void _loadDonors() async {
    final dbRef = FirebaseDatabase.instance.ref().child('users');
    final snapshot = await dbRef.get();

    _markers.clear();


    if (snapshot.exists) {
      final data = Map<String, dynamic>.from(snapshot.value as Map);

      for (var entry in data.entries) {
        final donor = Map<String, dynamic>.from(entry.value);

        print('Filter group :${widget.filterGroups}');
        print('Checking donor :${donor['name']}-Blood Group :${donor['bloodGroup']}');

        final donorBloodGroup = donor['bloodGroup']?.toString().trim().toUpperCase().replaceAll('−','-').replaceAll('+', '+');
        final filters =widget.filterGroups.map((e) => e.trim().toUpperCase().replaceAll('−','-').replaceAll('+', '+')).toList();
        if (donorBloodGroup != null && filters.contains(donorBloodGroup)) {
          _markers.add(
            Marker(
              markerId: MarkerId(donor['name']),
              position: LatLng(donor['latitude'], donor['longitude']),
              infoWindow: InfoWindow(
                title: donor['name'],
                snippet: 'Blood Group:${donor['bloodGroup']}',
              ),
              icon: bloodIcon,
            ),
          );
        }
      }
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nearby Donors'),
        backgroundColor: Colors.redAccent,
      ),
      body:
          _currentPosition == null
              ? const Center(child: CircularProgressIndicator())
              : GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: _currentPosition!,
                  zoom: 13,
                ),
                myLocationEnabled: true,
                myLocationButtonEnabled: true,
                markers: _markers,
                onMapCreated: (GoogleMapController controller) {
                  _controller.complete(controller);
                },
              ),
    );
  }
}
