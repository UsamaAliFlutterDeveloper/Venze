import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:venuze/app/routes/app_routes.dart';
import 'package:venuze/app/utils/constants/app_colors.dart';
import 'package:venuze/app/utils/constants/app_images.dart';
import 'package:venuze/app/utils/constants/app_strings.dart';
import 'package:venuze/app/utils/constants/app_text_styles.dart';
import 'package:venuze/app/widgets/app_button.dart';
import 'package:venuze/app/widgets/app_divider.dart';
import 'package:venuze/app/widgets/app_text.dart';
import 'package:venuze/app/widgets/app_text_field.dart';
import 'package:venuze/app/widgets/app_text_span.dart';
import 'package:venuze/app/widgets/social_button.dart';
import '../controllers/login_controller.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return SafeArea(
      top: false,
      bottom: false,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 35.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                30.verticalSpace,
                Image.asset(AppImages.logo, height: 48.h),
                20.verticalSpace,
                AppText(
                  text: AppStrings.login,
                  style: AppTextStyles.semiBold(26.sp),
                ),
                5.verticalSpace,
                TextSpanWidget(
                  children: [
                    TSpan(
                      text: AppStrings.doNotHaveAccount,
                      fontSize: 14.sp,
                      color: AppColors.black,
                      fontWeight: FontWeight.w400,
                    ),
                    TSpan(
                      text: AppStrings.signUp,
                      color: AppColors.orange,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
                15.verticalSpace,
                AppTextFormField(
                  hintText: AppStrings.email,
                  controller: controller.emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                10.verticalSpace,
                AppTextFormField(
                  hintText: AppStrings.password,
                  controller: controller.passwordController,

                ),

                10.verticalSpace,
                Align(
                  alignment: Alignment.centerRight,
                  child: AppText(
                    text: AppStrings.forgotPassword,
                    style: AppTextStyles.medium(12.sp, color: AppColors.orange),
                  ),
                ),
                10.verticalSpace,
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.grey),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Obx(
                      () => Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Checkbox(
                            value: controller.isChecked.value,
                            onChanged: (val) =>
                                controller.setChecked(val ?? false),
                            side: const BorderSide(
                              color: AppColors.black,
                              width: 1.5,
                            ),
                            activeColor: AppColors.green,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          ),

                          AppText(
                            text: AppStrings.iRobot,
                            style: AppTextStyles.regular(
                              11.sp,
                              color: AppColors.black,
                            ),
                          ),
                          const Spacer(),
                          SvgPicture.asset(AppImages.captcha),
                          8.horizontalSpace,
                        ],
                      ),
                    ),
                  ),
                ),
                42.verticalSpace,
                Center(child: const OrDivider()),
                28.verticalSpace,
                Obx(() {
                  return AppButton(
                    title: controller.isLoading.value ? 'Please wait...' : AppStrings.login,
                    color: AppColors.orange,
                    onPressed: controller.isLoading.value ? null : () => controller.login(),
                  );
                }),
                24.verticalSpace,
                SocialButton(
                  title: AppStrings.loginWithFacebook,
                  icon: SvgPicture.asset(AppImages.facebook),
                  bgColor: AppColors.transparent,
                  onTap: () {},
                ),
                10.verticalSpace,
                SocialButton(
                  title: AppStrings.loginWithGoogle,
                  icon: SvgPicture.asset(AppImages.google),
                  bgColor: AppColors.transparent,
                  onTap: () {},
                ),
                10.verticalSpace,
                SocialButton(
                  title: AppStrings.loginWithApple,
                  icon: SvgPicture.asset(AppImages.apple),
                  bgColor: AppColors.transparent,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
