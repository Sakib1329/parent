import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../res/colors/colors.dart';
import '../../../../res/fonts/apptextstyle.dart';


class DashboardStats extends StatelessWidget {
  final String messagesToday;
  final String eventsThisWeek;
  final String pendingExpenses;

  const DashboardStats({
    super.key,
    required this.messagesToday,
    required this.eventsThisWeek,
    required this.pendingExpenses,
  });

  @override
  Widget build(BuildContext context) {
    return Container(

      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/img.png"),
          fit: BoxFit.fill,
        ),
      ),
      child: Container(
        padding: EdgeInsets.all(10.w),
        child: Row(
          children: [
            // Left section - Messages Today
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    messagesToday,
                    style: AppTextStyles.interBold.copyWith(
                      fontSize: 20.sp,
                      color: AppColor.darkSlateBlue,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'Messages Today',
                    style: AppTextStyles.interBold.copyWith(
                      fontSize: 10.sp,
                      color: AppColor.darkSlateBlue,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 4.h),
            // First divider
            Container(
              width: 1.w,
              height: 60.h,
              color: AppColor.dividerPurple.withOpacity(0.6),
            ),
            SizedBox(width: 4.h),
            // Middle section - Events This Week
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 20.h),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      eventsThisWeek,
                      style: AppTextStyles.interBold.copyWith(
                        fontSize: 20.sp,
                        color: AppColor.darkSlateBlue,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Events This Week',
                      style: AppTextStyles.interBold.copyWith(
                        fontSize: 10.sp,
                        color: AppColor.darkSlateBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 4.h),
            // Second divider
            Container(
              width: 1.w,
              height: 60.h,
              color: AppColor.dividerPurple.withOpacity(0.6),
            ),
            SizedBox(width: 4.h),
            // Right section - Pending Expenses
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 20.h),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      pendingExpenses,
                      style: AppTextStyles.interBold.copyWith(
                        fontSize: 20.sp,
                        color: AppColor.darkSlateBlue,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Pending Expenses',
                      style: AppTextStyles.interBold.copyWith(
                        fontSize: 10.sp,
                        color: AppColor.darkSlateBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}