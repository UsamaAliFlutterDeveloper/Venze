import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venuze/app/routes/app_routes.dart';
import 'package:venuze/app/utils/constants/app_images.dart';
import 'package:venuze/app/utils/constants/app_strings.dart';
import 'package:venuze/app/utils/constants/app_text_styles.dart';
import 'package:venuze/app/widgets/app_text.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 3), () {
      Get.offAllNamed(AppRoutes.login);
    });
    return SafeArea(
      top: false,
        bottom: false,
        child: Scaffold(

          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(child: Image.asset(AppImages.logo)),
              10.verticalSpace,
              AppText(
                text: AppStrings.appName,
                style: AppTextStyles.semiBold(28.sp),
              )
            ],
          ),
    ));
  }
}
