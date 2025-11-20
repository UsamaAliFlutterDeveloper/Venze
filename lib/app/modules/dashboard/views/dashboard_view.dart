import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:venuze/app/utils/constants/app_colors.dart';
import 'package:venuze/app/utils/constants/app_images.dart';
import 'package:venuze/app/utils/constants/app_strings.dart';
import 'package:venuze/app/utils/constants/app_text_styles.dart';
import 'package:venuze/app/widgets/app_button.dart';
import 'package:venuze/app/widgets/app_text.dart';
import '../controllers/dashboard_controller.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DashBoardController());
    return SafeArea(
      top: false,
      bottom: false,
      child: Scaffold(
        appBar: AppBar(
          elevation: 2,
          backgroundColor: AppColors.white,
          surfaceTintColor: AppColors.white,
          automaticallyImplyLeading: false,
          leading: Padding(
            padding: const EdgeInsets.only(left: 10.0),
            child: Image.asset(AppImages.logo),
          ),
          actions: [
            Container(
              height: 44.h,
              width: 44.w,
              decoration: BoxDecoration(
                color: AppColors.orange,
                shape: BoxShape.circle,
              ),
              child: Center(child: SvgPicture.asset(AppImages.notification)),
            ),
            10.horizontalSpace,
          ],
        ),
        body: Obx(() => controller.pages[controller.currentIndex.value]),
        bottomNavigationBar: Obx(() => BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.white,
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeIndex,
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                AppImages.category,
                color: controller.currentIndex.value == 0 ? AppColors.orange : null,
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                AppImages.explore,
                color: controller.currentIndex.value == 1 ? AppColors.orange : null,
              ),
              label: 'Explore',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                AppImages.calender,
                color: controller.currentIndex.value == 2 ? AppColors.orange : null,
              ),
              label: 'Bookings',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                AppImages.profile,
                color: controller.currentIndex.value == 3 ? AppColors.orange : null,
              ),
              label: 'Profile',
            ),
          ],
        )),
      ),
    );
  }
}