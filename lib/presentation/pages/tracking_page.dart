import 'package:aaj_express_app/core/themes/app_pallete.dart';
import 'package:aaj_express_app/presentation/widget/call_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:latlong2/latlong.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class TrackingPage extends StatefulWidget {
  const TrackingPage({super.key});

  @override
  State<TrackingPage> createState() => _TrackingPageState();
}

class _TrackingPageState extends State<TrackingPage> {
  final MapController _mapController = MapController();

  // Truck current location (starting point)
  final LatLng _truckLocation = LatLng(6.5431, 3.3703);

  // Delivery destination (not too far from truck)
  final LatLng _deliveryLocation = LatLng(6.5521, 3.3803);

  // Polyline points connecting truck to delivery location
  List<LatLng> _polylinePoints = [];
  bool _isLoadingRoute = true;

  @override
  void initState() {
    super.initState();
    _getPolylineRoute();
  }

  // Get actual route polyline using OSRM (Open Source Routing Machine)
  Future<void> _getPolylineRoute() async {
    try {
      // Using OSRM API (free routing service)
      final String url =
          'http://router.project-osrm.org/route/v1/driving/${_truckLocation.longitude},${_truckLocation.latitude};${_deliveryLocation.longitude},${_deliveryLocation.latitude}?overview=full&geometries=geojson';

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final coordinates = data['routes'][0]['geometry']['coordinates'];

        List<LatLng> points = [];
        for (var coord in coordinates) {
          points.add(LatLng(
              coord[1], coord[0])); // Note: lat/lng are swapped in GeoJSON
        }

        setState(() {
          _polylinePoints = points;
          _isLoadingRoute = false;
        });
      } else {
        // Fallback to curved path if API fails
        _polylinePoints =
            _createRealisticCurvedPath(_truckLocation, _deliveryLocation);
        setState(() {
          _isLoadingRoute = false;
        });
      }
    } catch (e) {
      print('Error getting route: $e');
      // Fallback to curved path
      _polylinePoints =
          _createRealisticCurvedPath(_truckLocation, _deliveryLocation);
      setState(() {
        _isLoadingRoute = false;
      });
    }
  }

  // Create a more realistic curved path between two points (simulates road routing)
  List<LatLng> _createRealisticCurvedPath(LatLng start, LatLng end) {
    List<LatLng> points = [];

    // Add start point
    points.add(start);

    // Calculate intermediate points for a curved path
    double latDiff = end.latitude - start.latitude;
    double lngDiff = end.longitude - start.longitude;

    // Create more intermediate points for smoother curves (15 points)
    for (int i = 1; i < 15; i++) {
      double ratio = i / 15;
      double lat = start.latitude + (latDiff * ratio);
      double lng = start.longitude + (lngDiff * ratio);

      // Add realistic curve offset that simulates road turns
      double curveOffset =
          0.0015 * (i % 3 == 0 ? 1 : -1) * (1 - (ratio - 0.5).abs() * 2);
      lng += curveOffset;

      // Add slight north-south variation
      lat += 0.0008 * (i % 2 == 0 ? 1 : -1) * (1 - (ratio - 0.5).abs() * 2);

      points.add(LatLng(lat, lng));
    }

    // Add end point
    points.add(end);

    return points;
  }

  // Show driver bottom sheet
  void _showDriverBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: AppPallete.darkBackground,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24.r),
            topRight: Radius.circular(24.r),
          ),
        ),
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppPallete.mutedGrey.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 24.h),

            // Driver Info
            Row(
              children: [
                // Driver Avatar
                Container(
                  width: 70.w,
                  height: 70.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppPallete.mediumDarkGrey,
                    border: Border.all(
                      color: AppPallete.primaryOrangeAccent,
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    PhosphorIconsRegular.user,
                    color: AppPallete.primaryOrangeAccent,
                    size: 32.sp,
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Adewale Johnson',
                        style: TextStyle(
                          color: AppPallete.white,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Row(
                        children: [
                          Icon(
                            PhosphorIconsRegular.star,
                            color: Colors.amber,
                            size: 16.sp,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            '4.8',
                            style: TextStyle(
                              color: AppPallete.white,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            '(245 trips)',
                            style: TextStyle(
                              color: AppPallete.lightGreyText.withOpacity(0.7),
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Row(
                        children: [
                          Icon(
                            PhosphorIconsRegular.truck,
                            color: AppPallete.primaryOrangeAccent,
                            size: 14.sp,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            'Toyota Hiace • LAG-456-XY',
                            style: TextStyle(
                              color: AppPallete.lightGreyText.withOpacity(0.7),
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.h),

            // Action Buttons
            Row(
              children: [
                // Call Button
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // In a real app, this would open the phone dialer
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Calling: +234 801 234 5678'),
                          backgroundColor: AppPallete.successGreen,
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppPallete.primaryOrangeAccent,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    icon: Icon(
                      PhosphorIconsRegular.phone,
                      color: AppPallete.white,
                      size: 20.sp,
                    ),
                    label: Text(
                      'Call',
                      style: TextStyle(
                        color: AppPallete.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                // Message Button
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // In a real app, this would open SMS app
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Opening messages...'),
                          backgroundColor: AppPallete.primaryOrangeAccent,
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppPallete.mediumDarkGrey,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        side: BorderSide(
                          color:
                              AppPallete.primaryOrangeAccent.withOpacity(0.3),
                        ),
                      ),
                    ),
                    icon: Icon(
                      PhosphorIconsRegular.chatCircleDots,
                      color: AppPallete.primaryOrangeAccent,
                      size: 20.sp,
                    ),
                    label: Text(
                      'Message',
                      style: TextStyle(
                        color: AppPallete.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),

            // Additional Info
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: AppPallete.mediumDarkGrey,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                children: [
                  _buildInfoRow(
                    icon: PhosphorIconsRegular.package,
                    label: 'Tracking ID',
                    value: 'WE6K-78RFE4',
                  ),
                  SizedBox(height: 12.h),
                  _buildInfoRow(
                    icon: PhosphorIconsRegular.clock,
                    label: 'ETA',
                    value: '15 mins',
                  ),
                  SizedBox(height: 12.h),
                  _buildInfoRow(
                    icon: PhosphorIconsRegular.mapPin,
                    label: 'Distance',
                    value: '2.5 km away',
                  ),
                ],
              ),
            ),
            SizedBox(height: MediaQuery.of(context).viewInsets.bottom + 16.h),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          color: AppPallete.primaryOrangeAccent.withOpacity(0.7),
          size: 18.sp,
        ),
        SizedBox(width: 12.w),
        Text(
          label,
          style: TextStyle(
            color: AppPallete.lightGreyText.withOpacity(0.7),
            fontSize: 13.sp,
          ),
        ),
        Spacer(),
        Text(
          value,
          style: TextStyle(
            color: AppPallete.white,
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Full-screen map
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _truckLocation,
              minZoom: 13.0,
              maxZoom: 18.0,
              initialZoom: 14.5,
            ),
            children: [
              // Dark mode map style
              ColorFiltered(
                colorFilter: const ColorFilter.matrix([
                  -0.2126,
                  -0.7152,
                  -0.0722,
                  0,
                  255,
                  -0.2126,
                  -0.7152,
                  -0.0722,
                  0,
                  255,
                  -0.2126,
                  -0.7152,
                  -0.0722,
                  0,
                  255,
                  0,
                  0,
                  0,
                  1,
                  0,
                ]),
                child: TileLayer(
                  urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                  subdomains: const ['a', 'b', 'c', 'd'],
                  userAgentPackageName: 'aaj_express_app',
                ),
              ),

              // Polyline from truck to delivery point
              if (!_isLoadingRoute && _polylinePoints.isNotEmpty)
                PolylineLayer(
                  polylines: [
                    // White border for better visibility
                    Polyline(
                      points: _polylinePoints,
                      strokeWidth: 8.0,
                      color: Colors.white.withOpacity(0.3),
                    ),
                    // Main orange polyline
                    Polyline(
                      points: _polylinePoints,
                      strokeWidth: 5.0,
                      color: AppPallete.primaryOrangeAccent.withOpacity(0.8),
                    ),
                  ],
                ),

              // Markers layer
              MarkerLayer(
                markers: [
                  // Truck marker (increased size)
                  Marker(
                    point: _truckLocation,
                    width: 25.w,
                    height: 25.h,
                    child: SvgPicture.asset(
                      "assets/images/truck round bg.svg",
                      width: 5.w,
                      height: 5.h,
                    ),
                  ),

                  // Delivery destination marker
                  Marker(
                    point: _deliveryLocation,
                    width: 25.w,
                    height: 25.h,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppPallete.successGreen,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppPallete.successGreen.withOpacity(0.4),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Icon(
                        PhosphorIconsRegular.mapPin,
                        color: Colors.white,
                        size: 15.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Loading indicator
          if (_isLoadingRoute)
            Center(
              child: Container(
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: AppPallete.darkBackground,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(
                      color: AppPallete.primaryOrangeAccent,
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      "Loading route...",
                      style: TextStyle(
                        color: AppPallete.white,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Location icon (center right)
          Positioned(
            right: 20.w,
            top: MediaQuery.of(context).size.height * 0.5 - 25.h,
            child: GestureDetector(
              onTap: () {
                // Center map on truck location
                _mapController.move(_truckLocation, 14.5);
              },
              child: Container(
                width: 50.w,
                height: 50.h,
                decoration: BoxDecoration(
                  color: AppPallete.darkBackground,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  PhosphorIconsRegular.navigationArrow,
                  color: AppPallete.primaryOrangeAccent,
                  size: 24.sp,
                ),
              ),
            ),
          ),

          // Bottom sheet with tracking info
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
                color: AppPallete.darkBackground,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tracking number and status
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "#WE6K-78RFE4",
                            style: TextStyle(
                              color: AppPallete.white,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            "March 15, 2025",
                            style: TextStyle(
                              color: AppPallete.lightGreyText,
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color:
                              AppPallete.primaryOrangeAccent.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text(
                          "En Route",
                          style: TextStyle(
                            color: AppPallete.primaryOrangeAccent,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.h),

                  // Timeline with pickup and delivery
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Timeline indicators
                      Column(
                        children: [
                          SizedBox(height: 12.h),
                          Container(
                            width: 12.w,
                            height: 12.h,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                          ),
                          Container(
                            width: 2.w,
                            height: 40.h,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.red,
                                  AppPallete.successGreen,
                                ],
                              ),
                            ),
                          ),
                          Container(
                            width: 12.w,
                            height: 12.h,
                            decoration: BoxDecoration(
                              color: AppPallete.successGreen,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(width: 12.w),

                      // Location details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Pickup location
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "PICKUP",
                                  style: TextStyle(
                                    color: AppPallete.lightGreyText
                                        .withOpacity(0.6),
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  "123 Warehouse St, Lagos",
                                  style: TextStyle(
                                    color: AppPallete.white,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 24.h),

                            // Delivery location
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "DELIVER TO",
                                  style: TextStyle(
                                    color: AppPallete.lightGreyText
                                        .withOpacity(0.6),
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  "456 Customer Ave, Victoria Island",
                                  style: TextStyle(
                                    color: AppPallete.white,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.h),

                  // Call driver button
                  CallButton(
                    text: "Call Driver",
                    onTap: () {
                      _showDriverBottomSheet(context);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
