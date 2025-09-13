import 'package:flutter/material.dart';
import 'men_store_cis_training/core/helpers/app_asset.dart';
import 'men_store_cis_training/core/helpers/app_buttom.dart';
import 'men_store_cis_training/core/helpers/app_text_styles.dart';
class ProductDetailsScreen extends ConsumerWidget {
  const ProductDetailsScreen({super.key});

  @override
  widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          backgroundColor: Colors.white,
        centerTitle: true,
        leading: BackButton(),
          title: Text("Details",
          style: AppTextStyle.kTextStyle24MediumBlack,)
      )
        body: Padding(
    padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
        spacing: 12
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          sizedBox(
     height:368,
    Image.assets(t-shirt(1).png),
        text("Fit Polo T shirt", style: AppTextStyles.kTextStyle16UnderLineMediumBlack),
        Row( spacing: 4,
        children: [
        Icon(Icons.star, color: Colors.orange,)
        Text("4.0/5",
        style: AppTextStyles.kTextStyle16UnderLineMediumBlack
    ),
        Text("(45 reviews)",
        style: AppTextStyles.kTextStyle16UnderLineMediumBlack
        ),
    ],
       Text("Blue T Shirt . Good for All Men and Suits for All of Them.Blue T Shirt . Good for All Men and Suits for All of Them"),
        style: AppTextStyles.kTextStyle16MediumGrey
            ],
        ),

        bottomNavigationBar: SafeArea(
            child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                    children: [
                Expanded(child: Text(currency.format(product.price), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
        Expanded(
            flex: 2,
            child: FilledButton.icon(
                icon: const Icon(Icons.shopping_bag),
                onPressed: () {
                  ref.read(cartProvider.notifier).add(product);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to cart')));
                },
              label: const Text('Add to Cart'),
            ),
        ),
                    ],
                ),
            ),
        ),
    );
  }
}