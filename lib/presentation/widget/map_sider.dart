import 'package:aaj_express_app/core/themes/app_pallete.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_location_marker/flutter_map_location_marker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';

class MapSider extends StatefulWidget {
  const MapSider({super.key});

  @override
  State<MapSider> createState() => _MapSiderState();
}

class _MapSiderState extends State<MapSider> {
  final MapController _mapController = MapController();
  final Location _location = Location();
  bool _permissionReady = false;

  @override
  void initState() {
    super.initState();
    _handleLocationPermission();
  }

  // Request location permission from the user
  Future<void> _handleLocationPermission() async {
    bool serviceEnabled = await _location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _location.requestService();
      if (!serviceEnabled) {
        return; // Location services are not enabled.
      }
    }

    PermissionStatus permissionGranted = await _location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await _location.requestPermission();
    }

    // If permission is granted, rebuild the widget to show the location layer.
    if (mounted && permissionGranted == PermissionStatus.granted) {
      setState(() {
        _permissionReady = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170.w,
      height: 173.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(20.r),
          bottomRight: Radius.circular(20.r),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(20.r),
          bottomRight: Radius.circular(20.r),
        ),
        child: FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: LatLng(6.5431, 3.3703), // Default center
            minZoom: 13.0,
            maxZoom: 50.0,
            initialZoom: 16.5, // Default zoom level
          ),
          children: [
            ColorFiltered(
              colorFilter: const ColorFilter.matrix([
                // Grayscale and invert the colors for a dark mode effect.
                -0.2126, -0.7152, -0.0722, 0, 255,
                -0.2126, -0.7152, -0.0722, 0, 255,
                -0.2126, -0.7152, -0.0722, 0, 255,
                0, 0, 0, 1, 0,
              ]),
              child: TileLayer(
                urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                subdomains: const ['a', 'b', 'c', 'd'],
                userAgentPackageName: 'aaj_express_app',
              ),
            ),
            if (_permissionReady)
              //this is for showing current user location
              // CurrentLocationLayer(
              //   style: LocationMarkerStyle(
              //     marker: DefaultLocationMarker(
              //       child: Icon(
              //         Icons.location_on,
              //         color: AppPallete.primaryOrangeAccent,
              //       ),
              //     ),
              //     markerSize: Size(30.w, 30.h),
              //     markerDirection: MarkerDirection.heading,
              //   ),
              // ),
              MarkerLayer(markers: [
                Marker(
                  point: LatLng(6.5431, 3.3703),
                  child: SvgPicture.asset(
                    "assets/images/truck round bg.svg",
                  ),
                ),
              ])
          ],
        ),
      ),
    );
  }
}
