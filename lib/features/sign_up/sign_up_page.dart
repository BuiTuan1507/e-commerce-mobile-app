import 'package:e_commerce_app/features/sign_up/sign_up_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/routers/routers_name.dart';
import '../../shared/styles/app_colors.dart';
import '../../shared/styles/app_size.dart';
import '../../shared/widget/c_button.dart';
import '../../shared/widget/c_password_field.dart';
import '../../shared/widget/c_text_field.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _showEmailSignup = false;
  bool _agreedToTerms = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleEmailSignup() {
    if (_formKey.currentState!.validate()) {
      if (!_agreedToTerms) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please agree to Terms & Conditions'),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      final provider = context.read<SignupProvider>();
      provider.signupWithEmail(
        username: _usernameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
        confirmPassword: _confirmPasswordController.text,
        agreedToTerms: _agreedToTerms,
      ).then((_) {
        if (provider.state == SignupState.success) {
          // Navigate to home or show success
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Account created successfully!'),
              backgroundColor: AppColors.success,
            ),
          );
          // TODO: Navigate to home
        } else if (provider.state == SignupState.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(provider.errorMessage ?? 'Signup failed'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      });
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
                'Signup to ShopZen',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: AppSizes.spaceXL * 2),

              if (!_showEmailSignup) ...[
                // Social Signup Buttons
                _buildSocialButton(
                  text: 'Signup with Google',
                  iconPath: 'assets/icons/ic_google.png',
                  onPressed: () {
                    context.read<SignupProvider>().signupWithGoogle();
                  },
                ),

                const SizedBox(height: AppSizes.spaceM),

                _buildSocialButton(
                  text: 'Signup with Apple',
                  iconPath: 'assets/icons/ic_apple.png',
                  onPressed: () {
                    context.read<SignupProvider>().signupWithApple();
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

                // Email Signup Button
                CButton(
                  text: 'Signup with Email',
                  onPressed: () {
                    setState(() {
                      _showEmailSignup = true;
                    });
                  },
                ),
              ] else ...[
                // Email Signup Form
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      CTextField(
                        controller: _usernameController,
                        labelText: 'Username',
                        hintText: 'Enter your username',
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your username';
                          }
                          if (value.trim().length < 3) {
                            return 'Username must be at least 3 characters';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: AppSizes.spaceL),

                      CTextField(
                        controller: _emailController,
                        labelText: 'Email',
                        hintText: 'Enter your email',
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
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
                        textInputAction: TextInputAction.next,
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

                      const SizedBox(height: AppSizes.spaceL),

                      CPasswordField(
                        controller: _confirmPasswordController,
                        labelText: 'Confirm Password',
                        hintText: 'Enter your password',
                        textInputAction: TextInputAction.done,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please confirm your password';
                          }
                          if (value != _passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: AppSizes.spaceL),

                      // Terms & Conditions Checkbox
                      Row(
                        children: [
                          SizedBox(
                            height: 24,
                            width: 24,
                            child: Checkbox(
                              value: _agreedToTerms,
                              onChanged: (value) {
                                setState(() {
                                  _agreedToTerms = value ?? false;
                                });
                              },
                              activeColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSizes.spaceS),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _agreedToTerms = !_agreedToTerms;
                                });
                              },
                              child: RichText(
                                text: TextSpan(
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: AppColors.textPrimary,
                                  ),
                                  children: [
                                    const TextSpan(text: 'Agree with '),
                                    TextSpan(
                                      text: 'Terms & Condition',
                                      style: const TextStyle(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w600,
                                        decoration: TextDecoration.underline,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: AppSizes.spaceXL),

                      // Signup Button
                      Consumer<SignupProvider>(
                        builder: (context, provider, child) {
                          return CButton(
                            text: 'Signup',
                            onPressed: _handleEmailSignup,
                            isLoading: provider.isLoading,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: AppSizes.spaceXL),

              // Login Link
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
                      context.go(RouteNames.login);
                    },
                    child: const Text(
                      'Login',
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
    return Consumer<SignupProvider>(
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