import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../core/routers/routers_name.dart';
import '../../shared/styles/app_colors.dart';
import '../../shared/styles/app_size.dart';
import '../../shared/widget/c_button.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.paddingL),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              // Illustration
              SvgPicture.asset(
                'assets/images/img_on_board.svg',
                height: 300,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: AppSizes.spaceXL * 2),

              // Title
              const Text(
                'Welcome to ShopZen',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppSizes.spaceM),

              // Subtitle
              const Text(
                'Your one-stop destination for hassle-free online shopping',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),

              const Spacer(),

              // Get Started Button
              CButton(
                text: 'Get Started',
                onPressed: () {
                  context.go(RouteNames.login);
                },
              ),

              const SizedBox(height: AppSizes.spaceL),
            ],
          ),
        ),
      ),
    );
  }
}