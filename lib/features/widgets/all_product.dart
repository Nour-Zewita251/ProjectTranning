import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import '../../core/helpers/App_assets.dart';
import '../../core/helpers/App_colors.dart';
import '../../core/helpers/app_text_styles.dart';
import '../home.nav/controller/cart_cubit/cart_cubit.dart';
import '../home.nav/controller/product_cubit/product_cubit.dart';

class AllProductHomePage extends StatelessWidget {
  const AllProductHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductStates>(
      builder: (context, state) {
        if (state is ProductLoading) {
          return Center(
            child: Lottie.asset(
              AppAssets.loadingJson,
              width: 150,
              height: 150,
              fit: BoxFit.contain,
            ),
          );
        }
        if (state is ProductFailure) {
          return Center(
              child: Text(
                "No data",
                style: AppTextStyles.textStyle32Black,
              ));
        }

        if (state is ProductSuccess) {
          return Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(25),
              itemCount: state.model.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.9,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 12),
              itemBuilder: (context, index) => GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => BlocProvider.value(
                            value: CartCubit(),
                            child: allproduct(
                                model: state.model[index]),
                          )));
                },
                child: Container(
                  color: AppColors.scaffoldBackGroundColor,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                          child: Image.network(state.model[index].image ?? "")),
                      Text(
                        state.model[index].title ?? "Fit Polo T Shirt",
                        style: AppTextStyles.kTextStyle14MediumWhite,
                        maxLines: 1,
                      ),
                      Text(
                        r"$" + state.model[index].price.toString(),
                        style: AppTextStyles.kTextStyle14MediumWhite,
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        }
        return Container();
      },
    );
  }
}