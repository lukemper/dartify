import 'package:dartify/common/widgets/layout/grid_layout.dart';
import 'package:dartify/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';

import '../../../common/widgets/custom_shapes/containers/primary_header_container.dart';
import '../../../common/widgets/custom_shapes/containers/search_container.dart';
import '../../../common/widgets/products/product_cards/product_card_vertical.dart';
import '../../../common/widgets/texts/section_heading.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/home_friends.dart';
import 'widgets/promo_slider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const TPrimaryHeaderContainer(
              child: Column(
                children: [
                  /* AppBar */
                  THomeAppBar(),
                  SizedBox(height: TSizes.spaceBtwSections),

                  /* Searchbar */
                  TSearchContainer(text: 'Search in Store'),
                  SizedBox(height: TSizes.spaceBtwSections),

                  /* Friends */
                  Padding(
                      padding: EdgeInsets.only(left: TSizes.defaultSpace),
                      child: Column(
                        children: [
                          /* Heading */
                          TSectionHeading(
                            title: 'Your friends',
                            showActionButton: false,
                            textColor: TColors.white,
                          ),
                          SizedBox(height: TSizes.spaceBtwItems),

                          /* Friends */
                          THomeFriends(),
                        ],
                      )),
                  SizedBox(height: TSizes.spaceBtwSections),
                ],
              ),
            ),

            /* Body */
            Padding(
              padding: const EdgeInsets.all(TSizes.defaultSpace),
              child: Column(
                children: [
                  /* Promo Slider */
                  const TPromoSlider(banners: [
                    TImages.promoBanner1,
                    TImages.promoBanner2,
                    TImages.promoBanner3
                  ]),
                  const SizedBox(height: TSizes.spaceBtwSections),

                  /* Heading */
                  const TSectionHeading(title: 'Popular Products', showActionButton: false),
                  const SizedBox(height: TSizes.spaceBtwItems),

                  /* Popular Products */
                  TGridLayout(itemCount: 4, itemBuilder: (_, index) => const TProductCardVertical()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
