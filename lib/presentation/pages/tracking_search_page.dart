import 'package:aaj_express_app/core/themes/app_pallete.dart';
import 'package:aaj_express_app/core/themes/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class TrackingSearchPage extends StatefulWidget {
  const TrackingSearchPage({super.key});

  @override
  State<TrackingSearchPage> createState() => _TrackingSearchPageState();
}

class _TrackingSearchPageState extends State<TrackingSearchPage> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  String? _searchedId;

  // Mock tracking data
  final Map<String, Map<String, String>> _mockTrackingData = {
    'WE6K-78RFE4': {
      'status': 'En Route',
      'location': 'Victoria Island, Lagos',
      'eta': '2 hours',
    },
    'AA12-34BCD5': {
      'status': 'Delivered',
      'location': 'Gbagada, Lagos',
      'eta': 'Completed',
    },
    'XY99-88ZZZ1': {
      'status': 'Processing',
      'location': 'Warehouse, Ikeja',
      'eta': '1 day',
    },
  };

  void _searchTracking() {
    setState(() {
      _isSearching = true;
    });

    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _isSearching = false;
        _searchedId = _searchController.text.toUpperCase();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final trackingInfo =
        _searchedId != null ? _mockTrackingData[_searchedId] : null;

    return Scaffold(
      backgroundColor: AppPallete.mediumDarkGrey,
      appBar: AppBar(
        backgroundColor: AppPallete.darkBackground,
        leading: IconButton(
          icon: Icon(
            PhosphorIconsRegular.arrowLeft,
            color: AppPallete.white,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Track Shipment',
          style: AppTypography.headline2,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search instruction
              Text(
                'Enter Tracking ID',
                style: AppTypography.title.copyWith(
                  fontSize: 16.sp,
                  color: AppPallete.white,
                ),
              ),
              Gap(8.h),
              Text(
                'Enter your tracking number to check your shipment status',
                style: AppTypography.label.copyWith(
                  color: AppPallete.lightGreyText.withOpacity(0.7),
                ),
              ),
              Gap(24.h),

              // Search input
              Container(
                decoration: BoxDecoration(
                  color: AppPallete.darkBackground,
                  borderRadius: BorderRadius.circular(12.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _searchController,
                  style: TextStyle(
                    color: AppPallete.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    hintText: 'e.g. WE6K-78RFE4',
                    hintStyle: TextStyle(
                      color: AppPallete.lightGreyText.withOpacity(0.4),
                      fontSize: 14.sp,
                    ),
                    prefixIcon: Icon(
                      PhosphorIconsRegular.magnifyingGlass,
                      color: AppPallete.primaryOrangeAccent,
                      size: 24.sp,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                  ),
                  textCapitalization: TextCapitalization.characters,
                  onSubmitted: (_) => _searchTracking(),
                ),
              ),
              Gap(16.h),

              // Search button
              SizedBox(
                width: double.infinity,
                height: 50.h,
                child: ElevatedButton(
                  onPressed: _isSearching ? null : _searchTracking,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppPallete.primaryOrangeAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: _isSearching
                      ? SizedBox(
                          height: 20.h,
                          width: 20.w,
                          child: CircularProgressIndicator(
                            color: AppPallete.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          'Track Shipment',
                          style: AppTypography.button.copyWith(
                            color: AppPallete.white,
                          ),
                        ),
                ),
              ),
              Gap(32.h),

              // Results section
              if (_searchedId != null) ...[
                Text(
                  'Tracking Results',
                  style: AppTypography.title.copyWith(
                    fontSize: 16.sp,
                    color: AppPallete.white,
                  ),
                ),
                Gap(16.h),
                if (trackingInfo != null)
                  // Found tracking info
                  Container(
                    padding: EdgeInsets.all(20.w),
                    decoration: BoxDecoration(
                      color: AppPallete.darkBackground,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: AppPallete.primaryOrangeAccent.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _searchedId!,
                              style: TextStyle(
                                color: AppPallete.white,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 6.h,
                              ),
                              decoration: BoxDecoration(
                                color: trackingInfo['status'] == 'Delivered'
                                    ? AppPallete.successGreen.withOpacity(0.2)
                                    : AppPallete.primaryOrangeAccent
                                        .withOpacity(0.2),
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              child: Text(
                                trackingInfo['status']!,
                                style: TextStyle(
                                  color: trackingInfo['status'] == 'Delivered'
                                      ? AppPallete.successGreen
                                      : AppPallete.primaryOrangeAccent,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Gap(20.h),
                        _buildInfoRow(
                          PhosphorIconsRegular.mapPin,
                          'Current Location',
                          trackingInfo['location']!,
                        ),
                        Gap(12.h),
                        _buildInfoRow(
                          PhosphorIconsRegular.clock,
                          'Estimated Time',
                          trackingInfo['eta']!,
                        ),
                        Gap(20.h),
                        SizedBox(
                          width: double.infinity,
                          height: 45.h,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushNamed(context, '/track');
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppPallete.primaryOrangeAccent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                            ),
                            child: Text(
                              'View Live Tracking',
                              style: AppTypography.button.copyWith(
                                color: AppPallete.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  // Not found
                  Container(
                    padding: EdgeInsets.all(24.w),
                    decoration: BoxDecoration(
                      color: AppPallete.darkBackground,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          PhosphorIconsRegular.package,
                          color: AppPallete.lightGreyText.withOpacity(0.5),
                          size: 48.sp,
                        ),
                        Gap(16.h),
                        Text(
                          'Tracking ID Not Found',
                          style: AppTypography.title.copyWith(
                            color: AppPallete.white,
                            fontSize: 16.sp,
                          ),
                        ),
                        Gap(8.h),
                        Text(
                          'Please check your tracking number and try again',
                          textAlign: TextAlign.center,
                          style: AppTypography.label.copyWith(
                            color: AppPallete.lightGreyText.withOpacity(0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],

              Gap(24.h),

              // Sample IDs
              if (_searchedId == null) ...[
                Text(
                  'Try These Sample IDs',
                  style: AppTypography.label.copyWith(
                    color: AppPallete.lightGreyText.withOpacity(0.7),
                  ),
                ),
                Gap(12.h),
                ..._mockTrackingData.keys.map((id) => Padding(
                      padding: EdgeInsets.only(bottom: 8.h),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _searchController.text = id;
                          });
                          _searchTracking();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 12.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppPallete.darkBackground.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(
                              color: AppPallete.mutedGrey.withOpacity(0.3),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                PhosphorIconsRegular.code,
                                color: AppPallete.primaryOrangeAccent,
                                size: 16.sp,
                              ),
                              Gap(8.w),
                              Text(
                                id,
                                style: TextStyle(
                                  color: AppPallete.white,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: AppPallete.primaryOrangeAccent.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(
            icon,
            color: AppPallete.primaryOrangeAccent,
            size: 20.sp,
          ),
        ),
        Gap(12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: AppPallete.lightGreyText.withOpacity(0.7),
                  fontSize: 11.sp,
                ),
              ),
              Gap(2.h),
              Text(
                value,
                style: TextStyle(
                  color: AppPallete.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
