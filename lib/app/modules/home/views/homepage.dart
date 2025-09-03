import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:parent/res/fonts/apptextstyle.dart';

import '../../../../res/assets/imageassets.dart';
import '../../../../res/colors/colors.dart';
import '../widgets/circularfabmenu.dart';
import '../widgets/dashboard_container.dart';
import '../widgets/home_container.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    // Use same value for width and height
                    Container(
                      width: 50.w,
                      height: 50.w, // Use same value as width for perfect circle
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage(ImageAssets.personn),
                          fit: BoxFit.cover,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5), // Shadow color
                            blurRadius: 6.r,
                            offset: Offset(0.w, 2.h),
                          ),
                        ],
                      ),
                    ),
            
                    SizedBox(width: 20.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Good Day!", // Translated
                          style: AppTextStyles.interBold.copyWith(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColor.darkSlateBlue,
                            letterSpacing: 1,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          "Connected with Samantha", // Translated
                          style: AppTextStyles.latoRegular.copyWith(
                            fontSize: 14.sp,
                            color: AppColor.mediumPurple,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 15.h),
                DashboardStats(
                  messagesToday: '12',
                  eventsThisWeek: '3',
                  pendingExpenses: '\$45',
                ),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconWithBadge(
                      childImage: Image.asset(
                        ImageAssets.img_3,
                        height: 50.h,
                        width: 50.w,
                        fit: BoxFit.contain,
                      ),
                      label: "Message",
                      badgeCount: 3,
                    ),
                    IconWithBadge(
                      childImage: Image.asset(
                        ImageAssets.img_4,
                        height: 50.h,
                        width: 50.w,
                        fit: BoxFit.contain,
                      ),
                      label: "Calls",
                      badgeCount: 3,
                    ),
                    IconWithBadge(
                      childImage: Image.asset(
                        ImageAssets.img_5,
                        height: 50.h,
                        width: 50.w,
                        fit: BoxFit.contain,
                      ),
                      label: "Documents",
                      badgeCount: 3,
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconWithBadge(
                      childImage: Image.asset(
                        ImageAssets.img_8,
                        height: 50.h,
                        width: 50.w,
                        fit: BoxFit.contain,
                      ),
                      label: "Calender",
                      badgeCount: 3,
                    ),
                    IconWithBadge(
                      childImage: Image.asset(
                        ImageAssets.img_6,
                        height: 50.h,
                        width: 50.w,
                        fit: BoxFit.contain,
                      ),
                      label: "Expenses",
                      badgeCount: 3,
                    ),
                    IconWithBadge(
                      childImage: Image.asset(
                        ImageAssets.img_7,
                        height: 50.h,
                        width: 50.w,
                        fit: BoxFit.contain,
                      ),
                      label: "Support",
                      badgeCount: 3,
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Align(
                  alignment: AlignmentGeometry.topLeft,
                  child: IconWithBadge(
                    childImage: Image.asset(
                      ImageAssets.img_9,
                      height: 50.h,
                      width: 50.w,
                      fit: BoxFit.contain,
                    ),
                    label: "Legit Records",
                    badgeCount: 3,
                  ),
                ),
            

              ],
            ),
          ),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(top: 20.0.h),
        child: CircularMenu(
          fabMargin: EdgeInsets.only(top: 1.h),
          ringGradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColor.customSkyBlue, // Light Blue
              Color(0xFF9AA0FF), // Middle blend
              AppColor.customDeepPurple, // Light Purple
            ],
            stops: [0.0, 0.3, 1.0],
          ),
          alignment: Alignment.bottomCenter,
          ringDiameter: 285.r,
          ringWidth: 90.w,
          fabSize: 70.w,
          fabOpenIcon: Icon(Icons.add, color: AppColor.white, size: 40.sp),
          fabCloseIcon: Icon(Icons.close, color: AppColor.white, size: 35.sp),
          fabOpenGradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColor.customSkyBlue2, // Light Blue
              Color(0xFF9AA0FF), // Middle blend
              AppColor.customDeepPurple, // Light Purple
            ],
            stops: [0.0, 0.3, 1.0],
          ),
          fabGradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColor.customSkyBlue2, // Light Blue
              Color(0xFF9AA0FF), // Middle blend
              AppColor.customDeepPurple, // Light Purple
            ],
            stops: [0.0, 0.3, 1.0],
          ),
          fabCloseGradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColor.customSkyBlue2, // Light Blue
              Color(0xFF9AA0FF), // Middle blend
              AppColor.customDeepPurple, // Light Purple
            ],
            stops: [0.0, 0.3, 1.0],
          ),
          children: <Widget>[
            _buildMenuIcon(
              svg: ImageAssets.home,
              onPressed: () {},
              ishome: true,
            ),
            _buildMenuIcon(svg: ImageAssets.chat, onPressed: () {}),
            _buildMenuIcon(svg: ImageAssets.schedule, onPressed: () {}),
            _buildMenuIcon(svg: ImageAssets.form, onPressed: () {}),
            _buildMenuIcon(svg: ImageAssets.settings, onPressed: () {}),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuIcon({
    bool ishome = false,
    required String svg,
    required VoidCallback onPressed,
  }) {
    return RawMaterialButton(
      onPressed: onPressed,
      shape: const CircleBorder(),
      fillColor: Colors.transparent, // Make button itself transparent
      elevation: 4,
      constraints: BoxConstraints.tightFor(width: 70.w, height: 60.h),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            width: 2.w,
            color: ishome ? AppColor.white : Colors.transparent,
          ),
          gradient: ishome
              ? const LinearGradient(
                  colors: [
                    Color(0xFFA14CDD), // Deep Purple
                    Color(0xFF52B6E4), // Sky Blue
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : LinearGradient(
                  colors: [
                    AppColor.white,
                    AppColor.white, // Sky Blue
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
        ),
        child: Center(
          child: SvgPicture.asset(svg, height: 25.h, width: 25.w),
        ),
      ),
    );
  }
}
