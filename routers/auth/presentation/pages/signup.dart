
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/core/constants/app_snackBar.dart';
import 'package:restro/core/routes/app_routes.dart';
import 'package:restro/core/widgets/label.dart';
import 'package:restro/core/widgets/textFiled.dart';
import 'package:restro/features/auth/presentation/bloc/signUp/auth_bloc.dart';
import 'package:restro/features/auth/presentation/bloc/signUp/auth_event.dart';
import 'package:restro/features/auth/presentation/bloc/signUp/auth_state.dart';
import 'package:restro/features/auth/presentation/widgets/elevatedButton.dart';


class SignScreen extends StatefulWidget {
  const SignScreen({super.key});

  @override
  State<SignScreen> createState() => _SignScreenState();
}

class _SignScreenState extends State<SignScreen> {
  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isHidden = true;
  final bool _isLoading = false;

  @override
  void dispose() {
    _userNameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
  Future<void> _handleSignup() async {
    FocusScope.of(context).unfocus();

    final userName = _userNameController.text.trim();
    final password = _passwordController.text.trim();

    if (userName.isEmpty || password.isEmpty) {
      AppSnackBar.error('Please enter your email/phone and password');
      return;
    }

    if (password.length < 6) {
      AppSnackBar.warning('Password must be at least 6 characters');
      return;
    }
    try {
      
        context.read<SignUpBloc>().add(
          SignUserEvent(userName: userName, password: password),
        );   
    } catch (e) {
      if (!mounted) return;
      AppSnackBar.error(
        'Username "$userName" is already taken. Please choose another one.',);
    }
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

                      // Signup card
                      signupCard(),
                      const SizedBox(height: 25),

                      // Login navigation
                      Center(
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(fontSize: 14),
                            children: [
                              const TextSpan(
                                text: 'Already have an account? ',
                                style: TextStyle(color: AppColors.textGrey),
                              ),
                              TextSpan(
                                text: 'Login',
                                style: const TextStyle(
                                  color: AppColors.orange,
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () => Get.toNamed(Routes.signin)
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

  Widget appTitle(){
    return  Center(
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

  Widget signupCard(){
    return  Container(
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
                              'Create Account',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark,
                              ),
                            ),

                            const SizedBox(height: 7),

                            const Text(
                              'Join Restro and start ordering today.',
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
                              hintText: 'Create a strong password',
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

                            const SizedBox(height: 26),

                            BlocConsumer<SignUpBloc,SignUpState>(
                              listener:(context,state){
                                if (state is SignUpSuccess) {
                                  AppSnackBar.success('SignUp Successfully');
                                  Get.toNamed(Routes.signin);
                                }else if(state is SignUpFailuer){
                                   AppSnackBar.error(state.message);
                                }
                              },
                              builder:(context,state){
                                final loading = state is SignUpLoading;
                                return  ElevatorButton(
                                  isLoading:loading,
                                  text:'SignUp',
                                  onPressed:loading ? null :_handleSignup,
                                );
                              }
                            )

                            // Signup button
                           
                          ],
                        ),
                      );

  }
}