import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vetcare/core/di/dependency_injection.dart';
import 'package:vetcare/core/helpers/spacing.dart';
import 'package:vetcare/core/utils/router/app_routes.dart';
import 'package:vetcare/core/utils/themes/text_styles.dart';
import 'package:vetcare/core/views/widgets/main_button.dart';

class LastTextAndButton extends StatelessWidget {
  const LastTextAndButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Discover trusted veterinary clinics and connect with the right care team for your best friend.',
          style: AppTextStyles.font14LightGrayRegular,
        ),
        verticalSpace(50.h),
        MainButton(
          buttonText: 'Get Started',
          textStyle: AppTextStyles.font20WhiteSemiBold,
          onPressed: () => finishOnboarding(context),
        ),
      ],
    );
  }
}

Future<void> finishOnboarding(BuildContext context) async {
  final saved = await getIt<SharedPreferences>().setBool(
    'onboarding_completed',
    true,
  );

  if (!context.mounted) return;

  if (!saved) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Could not save your progress. Please try again.'),
      ),
    );
    return;
  }

  Navigator.of(context)
      .pushNamedAndRemoveUntil(AppRoutes.onBoardingPage, (route) => false);
}
