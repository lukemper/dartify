import 'package:dartify/common/widgets/appbar/app_bar.dart';
import 'package:dartify/common/widgets/icons/circular_icon.dart';
import 'package:dartify/common/widgets/layout/grid_layout.dart';
import 'package:dartify/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:dartify/features/home/screens/home.dart';
import 'package:dartify/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(
        title: Text('Wishlist', style: Theme.of(context).textTheme.headlineMedium),
        actions: [
          TCircularIcon(icon: Iconsax.add, onPressed: (){}),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              TGridLayout(itemCount: 4, itemBuilder: (_, index) => const TProductCardVertical())
            ],
          )
        )
      )
    );
  }
}
