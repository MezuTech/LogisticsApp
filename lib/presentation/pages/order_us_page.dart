import 'package:aaj_express_app/core/themes/app_pallete.dart';
import 'package:aaj_express_app/core/themes/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class OrderUsPage extends StatefulWidget {
  const OrderUsPage({super.key});

  @override
  State<OrderUsPage> createState() => _OrderUsPageState();
}

class _OrderUsPageState extends State<OrderUsPage> {
  final TextEditingController _pickupController = TextEditingController();
  final TextEditingController _deliveryController = TextEditingController();
  final TextEditingController _packageDetailsController =
      TextEditingController();
  String _selectedCargoType = 'Standard';
  bool _isSubmitting = false;

  final List<Map<String, dynamic>> _cargoTypes = [
    {
      'name': 'Standard',
      'icon': PhosphorIconsRegular.package,
      'description': 'Regular packages',
      'price': 'NGN 2,500',
    },
    {
      'name': 'Express',
      'icon': PhosphorIconsRegular.lightning,
      'description': 'Fast delivery',
      'price': 'NGN 4,500',
    },
    {
      'name': 'Fragile',
      'icon': PhosphorIconsRegular.warning,
      'description': 'Handle with care',
      'price': 'NGN 3,500',
    },
    {
      'name': 'Heavy',
      'icon': PhosphorIconsRegular.barbell,
      'description': 'Bulky items',
      'price': 'NGN 5,000',
    },
  ];

  void _submitOrder() {
    if (_pickupController.text.isEmpty || _deliveryController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please fill in all required fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    // Simulate API call
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isSubmitting = false;
      });

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: AppPallete.darkBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                PhosphorIconsRegular.checkCircle,
                color: AppPallete.successGreen,
                size: 64.sp,
              ),
              Gap(16.h),
              Text(
                'Order Placed Successfully!',
                textAlign: TextAlign.center,
                style: AppTypography.title.copyWith(
                  color: AppPallete.white,
                  fontSize: 16.sp,
                ),
              ),
              Gap(8.h),
              Text(
                'Tracking ID: WE6K-NEW001',
                style: TextStyle(
                  color: AppPallete.primaryOrangeAccent,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Gap(16.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppPallete.primaryOrangeAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                  child: Text(
                    'Done',
                    style: AppTypography.button.copyWith(
                      color: AppPallete.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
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
          'Order Cargo',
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
              // Header
              Text(
                'Ship Your Package',
                style: AppTypography.title.copyWith(
                  fontSize: 18.sp,
                  color: AppPallete.white,
                ),
              ),
              Gap(8.h),
              Text(
                'Fill in the details below to place your order',
                style: AppTypography.label.copyWith(
                  color: AppPallete.lightGreyText.withOpacity(0.7),
                ),
              ),
              Gap(24.h),

              // Cargo Type Selection
              Text(
                'Select Cargo Type',
                style: AppTypography.title.copyWith(
                  fontSize: 14.sp,
                  color: AppPallete.white,
                ),
              ),
              Gap(12.h),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.25,
                  crossAxisSpacing: 12.w,
                  mainAxisSpacing: 12.h,
                ),
                itemCount: _cargoTypes.length,
                itemBuilder: (context, index) {
                  final cargo = _cargoTypes[index];
                  final isSelected = _selectedCargoType == cargo['name'];

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedCargoType = cargo['name'];
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppPallete.primaryOrangeAccent.withOpacity(0.1)
                            : AppPallete.darkBackground,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: isSelected
                              ? AppPallete.primaryOrangeAccent
                              : AppPallete.mutedGrey.withOpacity(0.3),
                          width: 2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            cargo['icon'],
                            color: isSelected
                                ? AppPallete.primaryOrangeAccent
                                : AppPallete.lightGreyText,
                            size: 32.sp,
                          ),
                          Gap(6.h),
                          Text(
                            cargo['name'],
                            style: TextStyle(
                              color: AppPallete.white,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Gap(2.h),
                          Text(
                            cargo['description'],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppPallete.lightGreyText.withOpacity(0.7),
                              fontSize: 10.sp,
                            ),
                          ),
                          Gap(2.h),
                          Text(
                            cargo['price'],
                            style: TextStyle(
                              color: AppPallete.primaryOrangeAccent,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              Gap(24.h),

              // Pickup Location
              Text(
                'Pickup Location',
                style: AppTypography.title.copyWith(
                  fontSize: 14.sp,
                  color: AppPallete.white,
                ),
              ),
              Gap(8.h),
              _buildTextField(
                controller: _pickupController,
                hintText: 'Enter pickup address',
                icon: PhosphorIconsRegular.mapPinLine,
              ),
              Gap(16.h),

              // Delivery Location
              Text(
                'Delivery Location',
                style: AppTypography.title.copyWith(
                  fontSize: 14.sp,
                  color: AppPallete.white,
                ),
              ),
              Gap(8.h),
              _buildTextField(
                controller: _deliveryController,
                hintText: 'Enter delivery address',
                icon: PhosphorIconsRegular.mapPin,
              ),
              Gap(16.h),

              // Package Details
              Text(
                'Package Details (Optional)',
                style: AppTypography.title.copyWith(
                  fontSize: 14.sp,
                  color: AppPallete.white,
                ),
              ),
              Gap(8.h),
              Container(
                decoration: BoxDecoration(
                  color: AppPallete.darkBackground,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: TextField(
                  controller: _packageDetailsController,
                  maxLines: 3,
                  style: TextStyle(
                    color: AppPallete.white,
                    fontSize: 14.sp,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Describe your package...',
                    hintStyle: TextStyle(
                      color: AppPallete.lightGreyText.withOpacity(0.4),
                      fontSize: 14.sp,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16.w),
                  ),
                ),
              ),
              Gap(32.h),

              // Price Estimate
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: AppPallete.darkBackground,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: AppPallete.primaryOrangeAccent.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Estimated Price',
                          style: TextStyle(
                            color: AppPallete.lightGreyText.withOpacity(0.7),
                            fontSize: 12.sp,
                          ),
                        ),
                        Gap(4.h),
                        Text(
                          _cargoTypes.firstWhere(
                            (c) => c['name'] == _selectedCargoType,
                          )['price'],
                          style: TextStyle(
                            color: AppPallete.white,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      PhosphorIconsRegular.receipt,
                      color: AppPallete.primaryOrangeAccent,
                      size: 32.sp,
                    ),
                  ],
                ),
              ),
              Gap(24.h),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 50.h,
                child: ElevatedButton(
                  onPressed: _isSubmitting ? null : _submitOrder,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppPallete.primaryOrangeAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: _isSubmitting
                      ? SizedBox(
                          height: 20.h,
                          width: 20.w,
                          child: CircularProgressIndicator(
                            color: AppPallete.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          'Place Order',
                          style: AppTypography.button.copyWith(
                            color: AppPallete.white,
                            fontSize: 16.sp,
                          ),
                        ),
                ),
              ),
              Gap(20.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppPallete.darkBackground,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: TextField(
        controller: controller,
        style: TextStyle(
          color: AppPallete.white,
          fontSize: 14.sp,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: AppPallete.lightGreyText.withOpacity(0.4),
            fontSize: 14.sp,
          ),
          prefixIcon: Icon(
            icon,
            color: AppPallete.primaryOrangeAccent,
            size: 20.sp,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pickupController.dispose();
    _deliveryController.dispose();
    _packageDetailsController.dispose();
    super.dispose();
  }
}
