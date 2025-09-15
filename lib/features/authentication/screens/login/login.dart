import 'package:dartify/common/styles/spacing_styles.dart';
import 'package:dartify/common/widgets/login_signup/form_divider.dart';
import 'package:dartify/common/widgets/login_signup/social_buttons.dart';
import 'package:dartify/utils/constants/sizes.dart';
import 'package:dartify/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'widgets/login_form.dart';
import 'widgets/login_header.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        body: SingleChildScrollView(
            child: Padding(
      padding: TSpacingStyle.paddingWithAppBarHeight,
      child: Column(
        children: [
          /* Logo, Title & Subtitle */
          const TLoginHeader(),

          /* Form */
          const TLoginForm(),

          /* Divider */
          TFormDivider(dividerText: TTexts.orSignInWith.capitalize!),
          const SizedBox(height: TSizes.spaceBtwItems),

          /* Footer */
          const TSocialButtons()
        ],
      ),
    )));
  }
}





