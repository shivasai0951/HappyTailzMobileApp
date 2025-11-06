/*
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geocoding/geocoding.dart';
import 'package:latlong2/latlong.dart';
import '../../models/hospital_model.dart';

//com.pro.happy_tailz
class HospitalMapScreen extends StatefulWidget {
  final List<HospitalModel> hospitals;

  const HospitalMapScreen({super.key, required this.hospitals});

  @override
  State<HospitalMapScreen> createState() => _HospitalMapScreenState();
}

class _HospitalMapScreenState extends State<HospitalMapScreen> {
  final MapController _mapController = MapController();
  final List<Marker> _markers = [];
  bool _isLoading = true;
  LatLng? _firstMarkerPosition;

  @override
  void initState() {
    super.initState();
    _loadHospitalMarkers();
  }

  Future<void> _loadHospitalMarkers() async {
    List<Marker> newMarkers = [];

    for (var hospital in widget.hospitals) {
      try {
        if (hospital.address.isNotEmpty) {
          // Convert full address to coordinates
          List<Location> locations = await locationFromAddress(hospital.address);

          if (locations.isNotEmpty) {
            final latLng = LatLng(
              locations.first.latitude,
              locations.first.longitude,
            );

            newMarkers.add(
              Marker(
                point: latLng,
                width: 60,
                height: 60,
                child: Tooltip(
                  message: hospital.name,
                  child: const Icon(
                    Icons.location_pin,
                    color: Colors.red,
                    size: 38,
                  ),
                ),
              ),
            );

            // Save the first marker for map centering
            _firstMarkerPosition ??= latLng;
          }
        }
      } catch (e) {
        debugPrint('❌ Could not locate "${hospital.name}": $e');
      }
    }

    if (mounted) {
      setState(() {
        _markers.addAll(newMarkers);
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nearby Hospitals"),
        backgroundColor: Colors.blue,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _markers.isEmpty
          ? const Center(child: Text("No valid locations found"))
          : FlutterMap(
        mapController: _mapController,
        options: MapOptions(
          initialCenter: _firstMarkerPosition ??
              const LatLng(17.3850, 78.4867), // fallback: Hyderabad
          initialZoom: 13,
        ),
        children: [
          TileLayer(
            urlTemplate:
            "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
            userAgentPackageName: 'com.pro.happy_tailz',
          ),
          MarkerLayer(markers: _markers),
        ],
      ),
    );
  }
}*/
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geocoding/geocoding.dart';
import 'package:latlong2/latlong.dart';
import '../../models/hospital_model.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../utilities/app_colors.dart';
import '../../utilities/widgets/custom_appbar.dart';
import '../../utilities/widgets/custom_loader.dart';

class HospitalMapScreen extends StatefulWidget {
  final List<HospitalModel> hospitals;

  const HospitalMapScreen({super.key, required this.hospitals});

  @override
  State<HospitalMapScreen> createState() => _HospitalMapScreenState();
}

class _HospitalMapScreenState extends State<HospitalMapScreen> {
  final MapController _mapController = MapController();
  final List<Marker> _markers = [];
  bool _isLoading = true;
  LatLng? _firstMarkerPosition;

  @override
  void initState() {
    super.initState();
    _loadHospitalMarkers();
  }

  Future<void> _loadHospitalMarkers() async {
    List<Marker> newMarkers = [];

    for (var hospital in widget.hospitals) {
      try {
        if (hospital.address!.isNotEmpty) {
          List<Location> locations =
          await locationFromAddress(hospital!.address.toString());

          if (locations.isNotEmpty) {
            final latLng = LatLng(
              locations.first.latitude,
              locations.first.longitude,
            );

            newMarkers.add(
              Marker(
                point: latLng,
                width: 60,
                height: 60,
                child: GestureDetector(
                  onTap: () => _showHospitalPopup(context, hospital),
                  child: const Icon(
                    Icons.location_pin,
                    color: Colors.red,
                    size: 38,
                  ),
                ),
              ),
            );

            _firstMarkerPosition ??= latLng;
          }
        }
      } catch (e) {
        debugPrint('❌ Could not locate "${hospital.name}": $e');
      }
    }

    if (mounted) {
      setState(() {
        _markers.addAll(newMarkers);
        _isLoading = false;
      });
    }
  }

  // 📍 Show Popup Card
  void _showHospitalPopup(BuildContext context, HospitalModel hospital) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding:  EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (hospital!.img?.data != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.memory(
                      base64Decode(hospital!.img!.data!),
                      height: 160,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.image_not_supported,
                        size: 60,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                const SizedBox(height: 12),
                Text(
                  hospital.name.toString(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  hospital.address.toString(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 12),
                if (hospital.services!.isNotEmpty)
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: hospital.services!
                        .map((s) => Chip(
                      label: Text(s),
                      backgroundColor: AppColors.orange,
                    ))
                        .toList(),
                  ),
                const SizedBox(height: 20),
               SizedBox(
                 width: MediaQuery.of(context).size.width-100,
                 child:  ElevatedButton.icon(
                   onPressed: () => _callHospital(hospital.phone.toString()),
                   icon: const Icon(Icons.call,color: Colors.white,),
                   label: const Text("Call",style: TextStyle(color: Colors.white),),
                   style: ElevatedButton.styleFrom(
                     backgroundColor: AppColors.buttonColor,
                     shape: RoundedRectangleBorder(
                         borderRadius: BorderRadius.circular(10)),
                   ),
                 ),
               ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        );
      },
    );
  }

  // 📞 Call Hospital
  Future<void> _callHospital(String phone) async {
    if (phone.isEmpty) return;
    final uri = Uri.parse("tel:$phone");
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  // 🗺️ Open in Google Maps
  Future<void> _openInMaps(String address) async {
    final url =
    Uri.encodeFull("https://www.google.com/maps/search/?api=1&query=$address");
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: 'Map view',
        onPressed: () { Navigator.pop(context); },
        backgroundColor: Colors.white,
        textColor: Colors.black,
      ),
      body: _isLoading
          ?   const GifLoader()
          : _markers.isEmpty
          ? const Center(child: Text("No valid hospital locations found"))
          : FlutterMap(
        mapController: _mapController,
        options: MapOptions(
          initialCenter: _firstMarkerPosition ??
              const LatLng(17.3850, 78.4867), // Hyderabad fallback
          initialZoom: 13,
        ),
        children: [
          TileLayer(
            urlTemplate:
            "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
            userAgentPackageName: 'com.happytailz.app',
          ),
          MarkerLayer(markers: _markers),
        ],
      ),
    );
  }
}
