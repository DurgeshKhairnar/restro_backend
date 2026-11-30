
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/core/constants/app_snackBar.dart';
import 'package:restro/core/routes/app_routes.dart';
import 'package:restro/core/widgets/label.dart';
import 'package:restro/core/widgets/textFiled.dart';
import 'package:restro/features/auth/presentation/bloc/signIn/signIn_bloc.dart';
import 'package:restro/features/auth/presentation/bloc/signIn/signIn_event.dart';
import 'package:restro/features/auth/presentation/bloc/signIn/signIn_state.dart';
import 'package:restro/features/auth/presentation/widgets/elevatedButton.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isHidden = true;

  @override
  void dispose() {
    _userNameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }


  Future<void> _handleLogin() async {
    FocusScope.of(context).unfocus();

    final userName = _userNameController.text.trim();
    final password = _passwordController.text.trim();

    if (userName.isEmpty || password.isEmpty) {
      AppSnackBar.error('Please enter your email/phone and password');
      return;
    }

    context.read<SignInBloc>().add(
    SignInAddUser(
      userName: _userNameController.text.trim(),
      password: _passwordController.text.trim(),
    ),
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
                            Icons.restaurant_rounded,
                            size: 56,
                            color: AppColors.orange,
                          ),
                        ),
                      ),

                      const SizedBox(height: 22),

                      // App title
                     _appTitle(),
                      const SizedBox(height: 10),

                      const Text(
                        'Great food, fresh flavors, delivered with love.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textGrey,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 32),
                      _loginCard(),
                      const SizedBox(height: 26),

                      Center(
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(fontSize: 14),
                            children: [
                              const TextSpan(
                                text: "Don't have an account? ",
                                style: TextStyle(color: AppColors.textGrey),
                              ),
                              TextSpan(
                                text: 'Sign Up',
                                style: const TextStyle(
                                  color: AppColors.orange,
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () => Get.toNamed(Routes.signup),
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
                            color: Color(0xFFB8AB9F),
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

  Widget _appTitle(){
    return  Center(
                        child: RichText(
                          text: const TextSpan(
                            style: TextStyle(
                              fontSize: 31,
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

  Widget _loginCard(){
    return          // Login card
                      Container(
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: const Color(0xFFF8EADB)),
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
                              'Welcome Back!',
                              style: TextStyle(
                                fontSize: 23,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark,
                              ),
                            ),

                            const SizedBox(height: 7),

                            const Text(
                              'Sign in to order your favorite meals.',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.textGrey,
                              ),
                            ),

                            const SizedBox(height: 25),

                            customTextLable(text:'Email or Phone Number'),
                            const SizedBox(height: 9),
                            customTextField(
                              controller: _userNameController,
                              hintText: 'Enter email or phone number',
                              prefixIcon: Icons.person_outline_rounded,
                              keyboardType: TextInputType.emailAddress,
                            ),

                            const SizedBox(height: 20),

                            customTextLable(text:'Password'),
                            const SizedBox(height: 9),
                            customTextField(
                              controller: _passwordController,
                              hintText: 'Enter your password',
                              prefixIcon: Icons.lock_outline_rounded,
                              obscureText: _isHidden,
                              suffixIcon: IconButton(
                                onPressed: () =>
                                    setState(() => _isHidden = !_isHidden),
                                icon: Icon(
                                  _isHidden
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  color: AppColors.textGrey,
                                  size: 21,
                                ),
                              ),
                            ),

                            const SizedBox(height: 8),

                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () => Get.toNamed(Routes.forgetPassword),
                                style: TextButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 6,
                                  ),
                                  foregroundColor: AppColors.orange,
                                ),
                                child: const Text(
                                  'Forgot Password?',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 14),

                            // Login button
                            BlocConsumer<SignInBloc, SignInAuthState>(
                              // 1. Handle side effects
                              listener: (context, state) {
                                if (state is SignInSuccess) {
                                  AppSnackBar.success('Login Successfully');
                                }else if(state is SignInFailuer){
                                   AppSnackBar.error(state.message);
                                }
                              },
                              // 2. Update UI
                              builder: (context, state) {
                                final loading = state is SignInLoading;
                                return ElevatorButton(
                                  text:'SignIn',
                                  isLoading :loading ,
                                  onPressed:loading ? null : _handleLogin,
                                );
                              },
                            ),
                          ],
                        ),
                      );

  }
}
