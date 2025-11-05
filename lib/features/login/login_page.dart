import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/routers/routers_name.dart';
import '../../shared/styles/app_colors.dart';
import '../../shared/styles/app_size.dart';
import '../../shared/widget/c_button.dart';
import '../../shared/widget/c_password_field.dart';
import '../../shared/widget/c_text_field.dart';
import 'login_view_model.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _showEmailLogin = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleEmailLogin() {
    if (_formKey.currentState!.validate()) {
      final provider = context.read<LoginProvider>();
      provider.loginWithEmail(
        _emailController.text,
        _passwordController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.paddingL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSizes.spaceXL),

              // Title
              const Text(
                'Login to ShopZen',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: AppSizes.spaceXL * 2),

              if (!_showEmailLogin) ...[
                // Social Login Buttons
                _buildSocialButton(
                  text: 'Login with Google',
                  iconPath: 'assets/icons/ic_google.png',
                  onPressed: () {
                    context.read<LoginProvider>().loginWithGoogle();
                  },
                ),

                const SizedBox(height: AppSizes.spaceM),

                _buildSocialButton(
                  text: 'Login with Apple',
                  iconPath: 'assets/icons/ic_apple.png',
                  onPressed: () {
                    context.read<LoginProvider>().loginWithApple();
                  },
                  hasBorder: true,
                ),

                const SizedBox(height: AppSizes.spaceXL),

                // Divider with "Or"
                Row(
                  children: [
                    Expanded(child: Divider(color: AppColors.border)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingM),
                      child: Text(
                        'Or',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: AppColors.border)),
                  ],
                ),

                const SizedBox(height: AppSizes.spaceXL),

                // Email Login Button
                CButton(
                  text: 'Login with Email',
                  onPressed: () {
                    setState(() {
                      _showEmailLogin = true;
                    });
                  },
                ),
              ] else ...[
                // Email Login Form
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      CTextField(
                        controller: _emailController,
                        labelText: 'Email',
                        hintText: 'Enter your email',
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          if (!value.contains('@')) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: AppSizes.spaceL),

                      CPasswordField(
                        controller: _passwordController,
                        labelText: 'Password',
                        hintText: 'Enter your password',
                        textInputAction: TextInputAction.done,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: AppSizes.spaceM),

                      // Forgot Password
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            // TODO: Navigate to forgot password
                          },
                          child: const Text(
                            'Forgot Password',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: AppSizes.spaceL),

                      // Login Button
                      Consumer<LoginProvider>(
                        builder: (context, provider, child) {
                          return CButton(
                            text: 'Login',
                            onPressed: _handleEmailLogin,
                            isLoading: provider.isLoading,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: AppSizes.spaceXL),

              // Sign Up Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Don\'t have any account yet? ',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      context.go(RouteNames.register);
                    },
                    child: const Text(
                      'Signup',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton({
    required String text,
    required String iconPath,
    required VoidCallback onPressed,
    bool hasBorder = false,
  }) {
    return Consumer<LoginProvider>(
      builder: (context, provider, child) {
        return Container(
          height: AppSizes.buttonHeightM,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppSizes.radiusM),
            border: hasBorder
                ? Border.all(color: AppColors.primary, width: 1.5)
                : Border.all(color: AppColors.border, width: 1),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: provider.isLoading ? null : onPressed,
              borderRadius: BorderRadius.circular(AppSizes.radiusM),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingM),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      iconPath,
                      width: 24,
                      height: 24,
                    ),
                    const SizedBox(width: AppSizes.spaceM),
                    Text(
                      text,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: hasBorder ? AppColors.primary : AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}