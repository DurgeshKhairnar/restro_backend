import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/core/constants/app_snackBar.dart';
import 'package:restro/core/routes/app_routes.dart';
import 'package:restro/core/widgets/label.dart';
import 'package:restro/core/widgets/textFiled.dart';
import 'package:restro/features/auth/presentation/bloc/forgetPassword/fp_bloc.dart';
import 'package:restro/features/auth/presentation/bloc/forgetPassword/fp_event.dart';
import 'package:restro/features/auth/presentation/bloc/forgetPassword/fp_state.dart';
import 'package:restro/features/auth/presentation/widgets/elevatedButton.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _isPasswordHidden = true;
  bool _isConfirmHidden = true;

  @override
  void dispose() {
    _userNameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleReset() async{
    FocusScope.of(context).unfocus();

    final userName = _userNameController.text.trim();
    final password = _passwordController.text.trim();
    final confirmPassword = _confirmPasswordController.text.trim();

    if (userName.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      AppSnackBar.error('Please fill in all fields');
      return;
    }

    if (password.length < 6) {
      AppSnackBar.warning('Password must be at least 6 characters');
      return;
    }

    if (password != confirmPassword) {
      AppSnackBar.error('Passwords do not match');
      return;
    }

    context.read<ForgetPasswordBloc>().add(
          ForgetAddEvent(userName: userName, password: password,confrimPassword:confirmPassword),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 20,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Logo
                      Center(
                        child: Container(
                          height: 110,
                          width: 110,
                          decoration: BoxDecoration(
                            color: AppColors.orangeLight,
                            borderRadius: BorderRadius.circular(32),
                          ),
                          child: const Icon(
                            Icons.lock_reset_rounded,
                            size: 56,
                            color: AppColors.orange,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // App title
                      appTitle(),
                      const SizedBox(height: 8),

                      const Text(
                        'Great food, fresh flavors, delivered with love.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textGrey,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Reset password card
                      forgotPasswordCard(),
                      const SizedBox(height: 25),

                      // Login navigation
                      Center(
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(fontSize: 14),
                            children: [
                              const TextSpan(
                                text: 'Remember your password? ',
                                style: TextStyle(color: AppColors.textGrey),
                              ),
                              TextSpan(
                                text: 'Login',
                                style: const TextStyle(
                                  color: AppColors.orange,
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () => Get.toNamed(Routes.signin),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      const Center(
                        child: Text(
                          'Taste the joy. Order with Restro.',
                          style: TextStyle(
                            color: AppColors.hint,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget appTitle() {
    return Center(
      child: RichText(
        text: const TextSpan(
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.8,
          ),
          children: [
            TextSpan(
              text: 'Rest',
              style: TextStyle(color: AppColors.textDark),
            ),
            TextSpan(
              text: 'ro',
              style: TextStyle(color: AppColors.orange),
            ),
          ],
        ),
      ),
    );
  }

  Widget passwordToggle({
    required bool isHidden,
    required VoidCallback onPressed,
  }) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(
        isHidden ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        color: AppColors.textGrey,
        size: 21,
      ),
    );
  }

  Widget forgotPasswordCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.cardBorder),
        boxShadow: [
          BoxShadow(
            color: AppColors.orange.withValues(alpha: 0.08),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Reset Password',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),

          const SizedBox(height: 7),

          const Text(
            'Enter your username and choose a new password.',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textGrey,
            ),
          ),

          const SizedBox(height: 25),

          customTextLable(text: 'Username'),
          const SizedBox(height: 9),
          customTextField(
            controller: _userNameController,
            hintText: 'Enter your username',
            prefixIcon: Icons.person_outline_rounded,
            keyboardType: TextInputType.emailAddress,
          ),

          const SizedBox(height: 20),

          customTextLable(text: 'Password'),
          const SizedBox(height: 9),
          customTextField(
            controller: _passwordController,
            hintText: 'Enter new password',
            prefixIcon: Icons.lock_outline_rounded,
            obscureText: _isPasswordHidden,
            suffixIcon: passwordToggle(
              isHidden: _isPasswordHidden,
              onPressed: () =>
                  setState(() => _isPasswordHidden = !_isPasswordHidden),
            ),
          ),

          const SizedBox(height: 20),

          customTextLable(text: 'Confirm Password'),
          const SizedBox(height: 9),
          customTextField(
            controller: _confirmPasswordController,
            hintText: 'Re-enter new password',
            prefixIcon: Icons.lock_outline_rounded,
            obscureText: _isConfirmHidden,
            suffixIcon: passwordToggle(
              isHidden: _isConfirmHidden,
              onPressed: () =>
                  setState(() => _isConfirmHidden = !_isConfirmHidden),
            ),
          ),

          const SizedBox(height: 26),
         

          // // Reset button
          BlocConsumer<ForgetPasswordBloc, ForgetPasswordState>(
            listener: (context, state) {
              if (state is ForgetSuccessState) {
                AppSnackBar.success('Password updated successfully');
                Get.offNamed(Routes.signin);
              } else if (state is ForgetFailuerState) {
                AppSnackBar.error(state.message);
              }
            },
            builder: (context, state) {
              final loading = state is ForgetLoadingState;
              return ElevatorButton(
                isLoading: loading,
                text: 'Reset Password',
                onPressed: loading ? null : _handleReset,
              );
            },
          ),
        ],
      ),
    );
  }
}