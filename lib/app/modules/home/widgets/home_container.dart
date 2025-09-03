import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../res/colors/colors.dart';
import '../../../../res/fonts/apptextstyle.dart';


class IconWithBadge extends StatelessWidget {
  final Widget childImage;
  final String label;
  final int badgeCount;
  final String backgroundImage;

  const IconWithBadge({
    super.key,
    required this.childImage,
    required this.label,
    this.badgeCount = 0,
    this.backgroundImage = "assets/images/img_1.png", // default background
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            // Background container
            Container(
              padding: EdgeInsets.all(25.w),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(backgroundImage),
                  fit: BoxFit.contain,
                ),
              ),
              child: childImage,
            ),

            // Notification badge (only if > 0)
            if (badgeCount > 0)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 20.w,

                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColor.lightPurplePink,
                        AppColor.deepPurple,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      width: 2,
                      color: AppColor.white.withOpacity(0.2),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "$badgeCount",
                      style: AppTextStyles.interBold.copyWith(
                        color: AppColor.white,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: 5.h),
        Text(
          label,
          style: AppTextStyles.interBold.copyWith(
            fontSize: 14.sp,
            color: AppColor.darkSlateBlue,
          ),
        ),
      ],
    );
  }
}
