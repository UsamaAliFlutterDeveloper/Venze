import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venuze/app/utils/constants/app_colors.dart';
import 'package:venuze/app/utils/constants/app_images.dart';
import 'package:venuze/app/utils/constants/app_text_styles.dart';
import 'package:venuze/app/widgets/app_button.dart';
import 'package:venuze/app/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DashBoardController extends GetxController {
  final RxInt currentIndex = 0.obs;

  void changeIndex(int index) => currentIndex.value = index;

  List<Widget> get pages => [
    Center(child: AppText(text: 'Coming Soon', style: AppTextStyles.semiBold(20.sp))),
    Center(child: AppText(text: 'Coming Soon', style: AppTextStyles.semiBold(20.sp))),
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(child: SvgPicture.asset(AppImages.diary)),
        16.verticalSpace,
        AppText(text: 'Manage bookings & diary', style: AppTextStyles.semiBold(18.sp)),
        8.verticalSpace,
        AppText(text: 'View or create diary entries here', style: AppTextStyles.regular(12.sp)),
        20.verticalSpace,
        AppButton(title: 'Manage Diary', color: AppColors.orange, width: 160.w, onPressed: (){})
      ],
    ),
    Center(child: AppText(text: 'Coming Soon', style: AppTextStyles.semiBold(20.sp))),
  ];
}