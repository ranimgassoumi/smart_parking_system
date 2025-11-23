import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  GoogleMapController? _mapController;
  LatLng _initialPosition = const LatLng(36.8065, 10.1815); // Tunis par défaut
  Location location = Location();

  @override
  void initState() {
    super.initState();
    _getUserLocation();
  }

  Future<void> _getUserLocation() async {
    bool _serviceEnabled;
    PermissionStatus _permissionGranted;
    LocationData _locationData;

    _serviceEnabled = await location.serviceEnabled();
    if (!_serviceEnabled) {
      _serviceEnabled = await location.requestService();
      if (!_serviceEnabled) return;
    }

    _permissionGranted = await location.hasPermission();
    if (_permissionGranted == PermissionStatus.denied) {
      _permissionGranted = await location.requestPermission();
      if (_permissionGranted != PermissionStatus.granted) return;
    }

    _locationData = await location.getLocation();
    setState(() {
      _initialPosition = LatLng(_locationData.latitude!, _locationData.longitude!);
    });

    _mapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: _initialPosition, zoom: 16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  backgroundColor: const Color(0xFF02074A),
  appBar: AppBar(
    automaticallyImplyLeading: false,
    title: const Text("Map"),
    backgroundColor: const Color(0xFF02074A),
  ),
  body: GoogleMap(
    initialCameraPosition: CameraPosition(target: _initialPosition, zoom: 14),
    onMapCreated: (controller) => _mapController = controller,
    myLocationEnabled: true,
    myLocationButtonEnabled: true,
    markers: {
      Marker(
        markerId: const MarkerId("user_location"),
        position: _initialPosition,
        infoWindow: const InfoWindow(title: "You are here"),
      ),
    },
  ),
);
}
}