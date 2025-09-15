import 'package:dartify/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:dartify/utils/constants/sizes.dart';
import 'package:dartify/utils/device/device_utility.dart';
import 'package:flutter/material.dart';

class OnboardingSkip extends StatelessWidget {
  const OnboardingSkip({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
        top: TDeviceUtils.getAppBarHeight(),
        right: TSizes.defaultSpace,
        child: TextButton(onPressed: () => OnboardingController.instance.skipPage(), child: const Text('Skip')));
  }
}
