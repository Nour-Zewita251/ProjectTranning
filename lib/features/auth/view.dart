import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:men_store/core/helpers/app_buttom.dart';
import 'package:men_store/core/helpers/app_colors.dart';
import 'package:men_store/core/helpers/app_field.dart';
import 'package:men_store/core/helpers/app_text_styles.dart';
import 'package:men_store/core/helpers/snack_bar.dart';
import 'package:men_store/features/auth/cubit.dart';
import 'package:men_store/features/auth/state.dart';
import 'package:men_store/features/home.nav/view.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(),
      child: Scaffold(
        backgroundColor: AppColors.scaffoldBackGroundColor,
        body: BlocConsumer<LoginCubit, LoginStates>(
          listener: (context, state) {
            if (state is LoginFailure) {
              mySnackBar(msg: state.msg, type: AnimatedSnackBarType.error, context: context);
            }
            if (state is LoginSuccess) {
              mySnackBar(msg: "Login Success", type: AnimatedSnackBarType.success, context: context);
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeNavScreen()));
            }
          },
          builder: (context, state) {
            final cubit = context.read<LoginCubit>();
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0).copyWith(top: 70, bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text("loginToYourAccount", style: AppTextStyles.kHeadTextStyle32).tr(),
                  const SizedBox(height: 4),
                  Text("welcome", style: AppTextStyles.kTextStyle16Grey).tr(),
                  const SizedBox(height: 24),
                  _buildInputField("UserName", "yourName", cubit.nameController),
                  const SizedBox(height: 16),
                  _buildPasswordField(cubit),
                  const SizedBox(height: 55),
                  AppButtom(text: "login".tr(), onPressed: cubit.login),
                  if (state is LoginLoading) const LinearProgressIndicator(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildInputField(String title, String hint, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.kTextStyle16MediumBlack).tr(),
        const SizedBox(height: 4),
        AppField(hintText: hint.tr(), controller: controller),
      ],
    );
  }

  Widget _buildPasswordField(LoginCubit cubit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Password", style: AppTextStyles.kTextStyle16MediumBlack).tr(),
        const SizedBox(height: 4),
        AppField(
          showEyeIcon: true,
          obscureText: cubit.obscureText,
          eyeWidget: IconButton(
            onPressed: cubit.toggleEye,
            icon: Icon(cubit.obscureText ? Icons.visibility_off : Icons.visibility_outlined),
            color: Colors.grey,
          ),
          hintText: "yourPassword".tr(),
          controller: cubit.passwordController,
        ),
      ],
    );
  }
}