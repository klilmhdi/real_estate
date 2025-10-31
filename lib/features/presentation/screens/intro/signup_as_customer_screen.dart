import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:real_estate/core/extensions/screen_size_extension.dart';
import 'package:real_estate/core/extensions/validator_extension.dart';
import 'package:real_estate/core/services/image_services.dart';
import 'package:real_estate/core/utils/animations/opacity_widget_animation.dart';
import 'package:real_estate/core/utils/animations/route_transitions_animation.dart';
import 'package:real_estate/core/utils/assets/app_assets.dart';
import 'package:real_estate/core/utils/color/color.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';
import 'package:real_estate/features/presentation/manage/auth/signup_as_customer/signup_as_customer_cubit.dart';
import 'package:real_estate/features/presentation/screens/customer/layout.dart';
import 'package:real_estate/features/presentation/widgets/app_icon_widget/build_app_icon_widget.dart';
import 'package:real_estate/features/presentation/widgets/custom_button/custom_button.dart';
import 'package:real_estate/features/presentation/widgets/custom_form_field/build_phone_number_form_field.dart';
import 'package:real_estate/features/presentation/widgets/custom_form_field/build_selected_form_field_widget.dart';
import 'package:real_estate/features/presentation/widgets/custom_form_field/build_text_form_field_widget.dart';
import 'package:real_estate/features/presentation/widgets/custom_form_field/custom_gender_button_field.dart';

import '../../../../core/enum/gender_enum.dart';
import '../../../../core/enum/transition_type_enum.dart';

class SignupAsCustomerScreen extends StatefulWidget {
  const SignupAsCustomerScreen({super.key});

  @override
  State<SignupAsCustomerScreen> createState() => _SignupAsCustomerScreenState();
}

class _SignupAsCustomerScreenState extends State<SignupAsCustomerScreen> {
  final PageController _pageController = PageController();

  int _currentStep = 0;

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();

  final List<TextEditingController> _otpControllers = List.generate(4, (index) => TextEditingController());
  final List<FocusNode> _otpFocusNodes = List.generate(4, (index) => FocusNode());

  final GlobalKey<FormState> _basicInfoFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _otpFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _profileFormKey = GlobalKey<FormState>();

  String? _selectedCountry;
  String? _selectedCity;
  GenderEnum? _selectedGender;

  late Timer _timer;
  int _remainingSeconds = 30;

  @override
  void initState() {
    super.initState();
    _setupOtpFocusNodes();
    _startTimer();
  }

  void _startTimer() =>
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_remainingSeconds > 0) {
          setState(() => _remainingSeconds--);
        } else {
          _timer.cancel();
        }
      });

  void _resendOTP() {
    if (_remainingSeconds == 0) {
      setState(() => _remainingSeconds = 30);
      _startTimer();
      context.read<SignupAsCustomerCubit>().sendOTP();

      // تنظيف حقول الـOTP السابقة
      for (var controller in _otpControllers) {
        controller.clear();
      }
      // التركيز على أول حقل
      if (_otpFocusNodes.isNotEmpty) {
        _otpFocusNodes[0].requestFocus();
      }
    }
  }

  String _formatTime(int seconds) =>
      '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';

  void _setupOtpFocusNodes() {
    for (int i = 0; i < _otpFocusNodes.length; i++) {
      _otpFocusNodes[i].addListener(() {
        if (!_otpFocusNodes[i].hasFocus && _otpControllers[i].text.isEmpty) {
          if (i > 0) {
            _otpFocusNodes[i - 1].requestFocus();
          }
        }
      });
    }
  }

  void _nextStep() {
    debugPrint('🔄 _nextStep called');
    debugPrint('📍 Current step: $_currentStep');

    bool isValid = false;
    final cubit = context.read<SignupAsCustomerCubit>();

    switch (_currentStep) {
      case 0:
        isValid = _basicInfoFormKey.currentState?.validate() ?? false;
        debugPrint('📝 Basic info form valid: $isValid');
        if (isValid) {
          cubit.saveBasicInfo(
            email: _emailController.text,
            password: _passwordController.text,
            phone: _phoneController.text,
          );
          cubit.sendOTP();
        }
        break;
      case 1:
        isValid = _otpFormKey.currentState?.validate() ?? false;
        debugPrint('🔐 OTP form valid: $isValid');
        if (isValid) {
          final otpCode = _otpControllers.map((c) => c.text).join();
          debugPrint('🔢 OTP Code: $otpCode, length: ${otpCode.length}');
          if (otpCode.length == 4) {
            debugPrint('🚀 Calling verifyOTP...');
            cubit.verifyOTP(otpCode);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter complete OTP code')));
          }
        }
        break;
      case 2:
        isValid = _profileFormKey.currentState?.validate() ?? false;
        debugPrint('👤 Profile form valid: $isValid, gender selected: ${_selectedGender != null}');
        if (isValid && _selectedGender != null) {
          cubit.saveProfileInfo(
            fullName: _fullNameController.text,
            gender: _selectedGender!,
            country: _selectedCountry,
            city: _selectedCity,
            bio: _bioController.text,
          );
          cubit.completeSignup();
        } else if (_selectedGender == null) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select your gender')));
        }
        break;
    }
  }

  void _previousStep() {
    debugPrint('🔙 _previousStep called');
    debugPrint('📍 Current step: $_currentStep');

    if (_currentStep > 0) {
      final cubit = context.read<SignupAsCustomerCubit>();
      cubit.changeStep(_currentStep - 1);

      // تحديث المتغير المحلي مباشرة
      setState(() {
        _currentStep = _currentStep - 1;
      });

      _pageController.animateToPage(
        _currentStep - 1,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  void _showImagePickerOptions() => ImageService().showImagePickerOptions(
    context,
    onCameraImagePicked: () => context.read<SignupAsCustomerCubit>().pickImageFromCamera(context),
    onGalleryImagePicked: () => context.read<SignupAsCustomerCubit>().pickImageFromGallery(context),
  );

  File? _getProfileImage(BuildContext context) {
    final state = context.watch<SignupAsCustomerCubit>().state;
    return state is ImagePicked ? state.imageFile : null;
  }

  @override
  void dispose() {
    _pageController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    _fullNameController.dispose();
    _bioController.dispose();
    _timer.cancel();
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var focusNode in _otpFocusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignupAsCustomerCubit, SignupAsCustomerState>(
      listener: (context, state) {
        debugPrint('🎯 Listener received state: ${state.runtimeType}');

        if (state is SignupAsCustomerSuccess) {
          debugPrint('🎉 Success - Navigating to CustomerLayout');
          RouteTransitionAnimation.navAndFinishWithTransition(context, const CustomerLayout(), TransitionTypeEnum.fade);
        } else if (state is SignupAsCustomerError) {
          debugPrint('❌ Error: ${state.message}');
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Colors.red));
        } else if (state is StepChanged) {
          debugPrint('📈 StepChanged to: ${state.currentStep}');

          // ✅ تحديث المتغير المحلي عند تغيير الخطوة
          setState(() {
            _currentStep = state.currentStep;
          });

          WidgetsBinding.instance.addPostFrameCallback((_) {
            debugPrint('🔄 Animating to page: ${state.currentStep}');
            _pageController.animateToPage(
              state.currentStep,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
            );
          });
        } else if (state is OTPVerified) {
          debugPrint('✅ OTPVerified - Showing snackbar');
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('OTP verified successfully')));
        } else if (state is OTPSent) {
          debugPrint('📨 OTPSent - Showing snackbar');
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('OTP sent successfully')));
        } else if (state is ImageError) {
          debugPrint('🖼️ ImageError: ${state.message}');
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Colors.red));
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              appIconPicture(100),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [_buildBasicInfoStep(), _buildOtpStep(), _buildCompleteProfileStep()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBasicInfoStep() => SingleChildScrollView(
    padding: EdgeInsets.all(20.sp),
    child: Form(
      key: _basicInfoFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DelayedWidget(
            delay: const Duration(milliseconds: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    text: "Create your ",
                    style: TextStyle(
                      fontSize: FontSize.font25size,
                      fontWeight: FontWeight.w500,
                      color: AppColor.primaryBlack,
                    ),
                    children: [
                      TextSpan(
                        text: "account",
                        style: TextStyle(
                          fontSize: FontSize.font25size,
                          fontWeight: FontWeight.bold,
                          color: AppColor.darkGray,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  'quis nostrud exercitation ullamco.',
                  style: TextStyle(
                    fontSize: FontSize.font16size,
                    fontWeight: FontWeight.w500,
                    color: AppColor.lightBlack,
                  ),
                ),
              ],
            ),
          ),
          30.kH,
          DelayedWidget(
            delay: const Duration(milliseconds: 200),
            child: customTextField(
              controller: _emailController,
              hintText: "Email Address",
              icon: AppAssets.email,
              keyboardType: TextInputType.emailAddress,
              validator: (value) => value?.validateEmail(),
            ),
          ),
          20.kH,
          DelayedWidget(
            delay: const Duration(milliseconds: 300),
            child: customTextField(
              controller: _passwordController,
              hintText: "Password",
              icon: AppAssets.password2,
              obscureText: true,
              validator: (value) => value?.validatePassword(minLength: 8),
            ),
          ),
          20.kH,
          DelayedWidget(
            delay: const Duration(milliseconds: 400),
            child: customPhoneNumberField(context, _phoneController),
          ),
          40.kH,
          DelayedWidget(
            delay: const Duration(milliseconds: 500),
            child: CustomButton(text: "Continue", onPressed: _nextStep, width: double.infinity),
          ),
        ],
      ),
    ),
  );

  Widget _buildOtpStep() => SingleChildScrollView(
    padding: EdgeInsets.all(20.w),
    child: Form(
      key: _otpFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DelayedWidget(
            delay: const Duration(milliseconds: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    text: "Enter your ",
                    style: TextStyle(
                      fontSize: FontSize.font25size,
                      fontWeight: FontWeight.w500,
                      color: AppColor.primaryBlack,
                    ),
                    children: [
                      TextSpan(
                        text: "code",
                        style: TextStyle(
                          fontSize: FontSize.font25size,
                          fontWeight: FontWeight.bold,
                          color: AppColor.darkGray,
                        ),
                      ),
                    ],
                  ),
                ),
                10.kH,
                Text(
                  "Enter the 4 digit code that we just sent to",
                  style: TextStyle(
                    fontSize: FontSize.font16size,
                    fontWeight: FontWeight.w400,
                    color: AppColor.darkGray,
                  ),
                ),
                4.kH,
                Text(
                  _emailController.text,
                  style: TextStyle(
                    fontSize: FontSize.font16size,
                    fontWeight: FontWeight.bold,
                    color: AppColor.primaryBlack,
                  ),
                ),
              ],
            ),
          ),
          30.kH,
          DelayedWidget(
            delay: const Duration(milliseconds: 150),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(
                4,
                (index) => SizedBox(
                  width: 65.w,
                  height: 65.h,
                  child: TextFormField(
                    controller: _otpControllers[index],
                    focusNode: _otpFocusNodes[index],
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    maxLength: 1,
                    showCursor: false,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: FontSize.font18size),
                    validator: (value) => value?.validateOTP(requiredLength: 1),
                    decoration: InputDecoration(
                      counterText: "",
                      disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.sp),
                        borderSide: BorderSide(color: AppColor.secondary),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.sp),
                        borderSide: BorderSide(color: AppColor.primary),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.sp),
                        borderSide: BorderSide(color: AppColor.secondary),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.sp),
                        borderSide: BorderSide(color: AppColor.secondary),
                      ),
                      filled: true,
                      fillColor: AppColor.lightGray,
                    ),
                    onChanged: (value) {
                      if (value.length == 1 && index < 3) {
                        _otpFocusNodes[index + 1].requestFocus();
                      } else if (value.isEmpty && index > 0) {
                        _otpFocusNodes[index - 1].requestFocus();
                      }
                    },
                  ),
                ),
              ),
            ),
          ),
          30.kH,
          DelayedWidget(
            delay: const Duration(milliseconds: 200),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Didn't receive code? ",
                  style: TextStyle(fontSize: FontSize.font14size, color: AppColor.darkGray),
                ),
                GestureDetector(
                  onTap: _resendOTP,
                  child: Text(
                    "Resend OTP",
                    style: TextStyle(
                      fontSize: FontSize.font14size,
                      fontWeight: FontWeight.bold,
                      color: _remainingSeconds == 0 ? AppColor.secondary : AppColor.darkGray.withValues(alpha: 0.5),
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
          120.kH,
          DelayedWidget(
            delay: const Duration(milliseconds: 300),
            child: Center(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: AppColor.darkGray.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20.sp),
                  border: Border.all(color: AppColor.darkGray.withValues(alpha: 0.3)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(AppAssets.timer, width: 14.w, height: 14.h, color: AppColor.darkGray),
                    8.kW,
                    Text(
                      _formatTime(_remainingSeconds),
                      style: TextStyle(fontSize: FontSize.font18size, color: AppColor.darkGray),
                    ),
                  ],
                ),
              ),
            ),
          ),
          40.kH,
          Row(
            spacing: 10,
            children: [
              Flexible(
                child: DelayedWidget(
                  delay: const Duration(milliseconds: 500),
                  child: customOutlinedButton(text: "Back", onPressed: _previousStep, width: double.infinity),
                ),
              ),
              Flexible(
                child: DelayedWidget(
                  delay: const Duration(milliseconds: 400),
                  child: CustomButton(text: "Verify", onPressed: _nextStep, width: double.infinity),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );

  Widget _buildCompleteProfileStep() => SingleChildScrollView(
    padding: EdgeInsets.all(20.w),
    child: Form(
      key: _profileFormKey,
      child: Column(
        children: [
          DelayedWidget(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    text: "Complete your ",
                    style: TextStyle(
                      fontSize: FontSize.font25size,
                      fontWeight: FontWeight.w500,
                      color: AppColor.primaryBlack,
                    ),
                    children: [
                      TextSpan(
                        text: "profile",
                        style: TextStyle(
                          fontSize: FontSize.font25size,
                          fontWeight: FontWeight.bold,
                          color: AppColor.darkGray,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  "Don't worry, only you can see your personal data. No one else will be able to see it.",
                  style: TextStyle(
                    fontSize: FontSize.font16size,
                    fontWeight: FontWeight.w500,
                    color: AppColor.lightBlack,
                  ),
                ),
              ],
            ),
          ),
          30.kH,
          DelayedWidget(
            delay: const Duration(milliseconds: 100),
            child: GestureDetector(
              onTap: () => _showImagePickerOptions(),
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50.w,
                    backgroundColor: AppColor.lightGray,
                    backgroundImage: _getProfileImage(context) != null ? FileImage(_getProfileImage(context)!) : null,
                    child:
                        _getProfileImage(context) == null
                            ? Icon(Icons.person, size: 40.w, color: AppColor.darkGray)
                            : null,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(color: AppColor.secondary, shape: BoxShape.circle),
                      child: Icon(Icons.camera_alt, size: 16.w, color: AppColor.primaryWhite),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_getProfileImage(context) != null) ...[
            10.kH,
            DelayedWidget(
              child: GestureDetector(
                onTap: () => _showImagePickerOptions(),
                child: Text(
                  'Change Photo',
                  style: TextStyle(
                    fontSize: FontSize.font14size,
                    color: AppColor.secondary,
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ],
          30.kH,
          DelayedWidget(
            delay: const Duration(milliseconds: 200),
            child: customTextField(
              controller: _fullNameController,
              hintText: "Name (First and Last)",
              icon: AppAssets.person,
              validator: (value) => value?.validateFullName(),
            ),
          ),
          20.kH,
          DelayedWidget(
            delay: const Duration(milliseconds: 300),
            child: GenderSelector(
              onGenderChanged: (value) {
                setState(() {
                  _selectedGender = value;
                });
              },
            ),
          ),
          20.kH,
          DelayedWidget(
            delay: const Duration(milliseconds: 400),
            child: Row(
              children: [
                Expanded(
                  child: customDropdown(
                    value: _selectedCountry,
                    title: "Country",
                    items: ["USA", "Canada", "UK", "Australia"],
                    onChanged: (value) => setState(() => _selectedCountry = value),
                  ),
                ),
                5.kW,
                Expanded(
                  child: customDropdown(
                    value: _selectedCity,
                    title: "City",
                    items: ["New York", "Los Angeles", "Chicago", "Houston"],
                    onChanged: (value) => setState(() => _selectedCity = value),
                  ),
                ),
              ],
            ),
          ),
          20.kH,
          DelayedWidget(
            delay: const Duration(milliseconds: 500),
            child: TextFormField(
              controller: _bioController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Bio (Optional)",
                hintStyle: const TextStyle(color: AppColor.darkGray, fontWeight: FontWeight.w300),
                fillColor: AppColor.lightGray,
                filled: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.sp), borderSide: BorderSide.none),
              ),
            ),
          ),
          40.kH,
          BlocBuilder<SignupAsCustomerCubit, SignupAsCustomerState>(
            builder: (context, state) {
              return DelayedWidget(
                delay: const Duration(milliseconds: 600),
                child: CustomButton(
                  text: state is SignupAsCustomerLoading ? "Processing..." : "Complete",
                  onPressed: state is SignupAsCustomerLoading ? () {} : _nextStep,
                  width: double.infinity,
                ),
              );
            },
          ),
        ],
      ),
    ),
  );
}

// class SignupAsCustomerScreen extends StatefulWidget {
//   const SignupAsCustomerScreen({super.key});
//
//   @override
//   State<SignupAsCustomerScreen> createState() => _SignupAsCustomerScreenState();
// }
//
// class _SignupAsCustomerScreenState extends State<SignupAsCustomerScreen> {
//   final PageController _pageController = PageController();
//
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _fullNameController = TextEditingController();
//   final TextEditingController _bioController = TextEditingController();
//
//   final List<TextEditingController> _otpControllers = List.generate(4, (index) => TextEditingController());
//   final List<FocusNode> _otpFocusNodes = List.generate(4, (index) => FocusNode());
//
//   final GlobalKey<FormState> _basicInfoFormKey = GlobalKey<FormState>();
//   final GlobalKey<FormState> _otpFormKey = GlobalKey<FormState>();
//   final GlobalKey<FormState> _profileFormKey = GlobalKey<FormState>();
//
//   String? _selectedCountry;
//   String? _selectedCity;
//   GenderEnum? _selectedGender;
//
//   late Timer _timer;
//   int _remainingSeconds = 30;
//
//   @override
//   void initState() {
//     super.initState();
//     _setupOtpFocusNodes();
//     _startTimer();
//   }
//
//   void _startTimer() =>
//       _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//         if (_remainingSeconds > 0) {
//           setState(() => _remainingSeconds--);
//         } else {
//           _timer.cancel();
//         }
//       });
//
//   void _resendOTP() {
//     if (_remainingSeconds == 0) {
//       setState(() => _remainingSeconds = 30);
//       _startTimer();
//       context.read<SignupAsCustomerCubit>().sendOTP();
//
//       // ✅ تنظيف حقول الـOTP السابقة
//       for (var controller in _otpControllers) {
//         controller.clear();
//       }
//       // ✅ التركيز على أول حقل
//       if (_otpFocusNodes.isNotEmpty) {
//         _otpFocusNodes[0].requestFocus();
//       }
//     }
//   }
//
//   // void _resendOTP() {
//   //   if (_remainingSeconds == 0) {
//   //     setState(() => _remainingSeconds = 30);
//   //     _startTimer();
//   //     context.read<SignupAsCustomerCubit>().sendOTP();
//   //   }
//   // }
//
//   String _formatTime(int seconds) =>
//       '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';
//
//   void _setupOtpFocusNodes() {
//     for (int i = 0; i < _otpFocusNodes.length; i++) {
//       _otpFocusNodes[i].addListener(() {
//         if (!_otpFocusNodes[i].hasFocus && _otpControllers[i].text.isEmpty) {
//           if (i > 0) {
//             _otpFocusNodes[i - 1].requestFocus();
//           }
//         }
//       });
//     }
//   }
//
//   // void _nextStep() {
//   //   bool isValid = false;
//   //
//   //   // Use read instead of watch in event handlers
//   //   final cubit = context.read<SignupAsCustomerCubit>();
//   //   final state = cubit.state;
//   //   final currentStep = state is StepChanged ? state.currentStep : 0;
//   //
//   //   switch (currentStep) {
//   //     case 0:
//   //       isValid = _basicInfoFormKey.currentState?.validate() ?? false;
//   //       if (isValid) {
//   //         cubit.saveBasicInfo(
//   //           email: _emailController.text,
//   //           password: _passwordController.text,
//   //           phone: _phoneController.text,
//   //         );
//   //         cubit.sendOTP();
//   //       }
//   //       break;
//   //     case 1:
//   //       isValid = _otpFormKey.currentState?.validate() ?? false;
//   //       if (isValid) {
//   //         final otpCode = _otpControllers.map((c) => c.text).join();
//   //         cubit.verifyOTP(otpCode);
//   //       }
//   //       break;
//   //     case 2:
//   //       isValid = _profileFormKey.currentState?.validate() ?? false;
//   //       if (isValid && _selectedGender != null) {
//   //         cubit.saveProfileInfo(
//   //           fullName: _fullNameController.text,
//   //           gender: _selectedGender!,
//   //           country: _selectedCountry,
//   //           city: _selectedCity,
//   //           bio: _bioController.text,
//   //         );
//   //         cubit.completeSignup();
//   //       } else if (_selectedGender == null) {
//   //         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select your gender')));
//   //       }
//   //       break;
//   //   }
//   // }
//
//   void _nextStep() {
//     debugPrint('🔄 _nextStep called');
//
//     bool isValid = false;
//     final cubit = context.read<SignupAsCustomerCubit>();
//     final state = cubit.state;
//     final currentStep = state is StepChanged ? state.currentStep : 0;
//
//     debugPrint('📍 Current step: $currentStep');
//
//     switch (currentStep) {
//       case 0:
//         isValid = _basicInfoFormKey.currentState?.validate() ?? false;
//         debugPrint('📝 Basic info form valid: $isValid');
//         if (isValid) {
//           cubit.saveBasicInfo(
//             email: _emailController.text,
//             password: _passwordController.text,
//             phone: _phoneController.text,
//           );
//           cubit.sendOTP();
//         }
//         break;
//       case 1:
//         isValid = _otpFormKey.currentState?.validate() ?? false;
//         debugPrint('🔐 OTP form valid: $isValid');
//         if (isValid) {
//           final otpCode = _otpControllers.map((c) => c.text).join();
//           debugPrint('🔢 OTP Code: $otpCode, length: ${otpCode.length}');
//           if (otpCode.length == 4) {
//             debugPrint('🚀 Calling verifyOTP...');
//             cubit.verifyOTP(otpCode);
//           } else {
//             ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('Please enter complete OTP code'))
//             );
//           }
//         }
//         break;
//       case 2:
//         isValid = _profileFormKey.currentState?.validate() ?? false;
//         debugPrint('👤 Profile form valid: $isValid, gender selected: ${_selectedGender != null}');
//         if (isValid && _selectedGender != null) {
//           cubit.saveProfileInfo(
//             fullName: _fullNameController.text,
//             gender: _selectedGender!,
//             country: _selectedCountry,
//             city: _selectedCity,
//             bio: _bioController.text,
//           );
//           cubit.completeSignup();
//         } else if (_selectedGender == null) {
//           ScaffoldMessenger.of(context).showSnackBar(
//               const SnackBar(content: Text('Please select your gender'))
//           );
//         }
//         break;
//     }
//   }
//
//   void _previousStep() {
//     final cubit = context.read<SignupAsCustomerCubit>();
//     final state = cubit.state;
//     final currentStep = state is StepChanged ? state.currentStep : 0;
//
//     if (currentStep > 0) {
//       cubit.changeStep(currentStep - 1);
//       _pageController.animateToPage(
//         currentStep - 1,
//         duration: const Duration(milliseconds: 500),
//         curve: Curves.easeInOut,
//       );
//     }
//   }
//
//   // void _nextStep() {
//   //   bool isValid = false;
//   //
//   //   switch (_getCurrentStep(context)) {
//   //     case 0:
//   //       isValid = _basicInfoFormKey.currentState?.validate() ?? false;
//   //       if (isValid) {
//   //         context.read<SignupAsCustomerCubit>().saveBasicInfo(
//   //           email: _emailController.text,
//   //           password: _passwordController.text,
//   //           phone: _phoneController.text,
//   //         );
//   //         context.read<SignupAsCustomerCubit>().sendOTP();
//   //       }
//   //       break;
//   //     case 1:
//   //       isValid = _otpFormKey.currentState?.validate() ?? false;
//   //       if (isValid) {
//   //         final otpCode = _otpControllers.map((c) => c.text).join();
//   //         context.read<SignupAsCustomerCubit>().verifyOTP(otpCode);
//   //       }
//   //       break;
//   //     case 2:
//   //       isValid = _profileFormKey.currentState?.validate() ?? false;
//   //       if (isValid && _selectedGender != null) {
//   //         context.read<SignupAsCustomerCubit>().saveProfileInfo(
//   //           fullName: _fullNameController.text,
//   //           gender: _selectedGender!,
//   //           country: _selectedCountry,
//   //           city: _selectedCity,
//   //           bio: _bioController.text,
//   //         );
//   //         context.read<SignupAsCustomerCubit>().completeSignup();
//   //       } else if (_selectedGender == null) {
//   //         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select your gender')));
//   //       }
//   //       break;
//   //   }
//   // }
//   //
//   // void _previousStep() {
//   //   final currentStep = _getCurrentStep(context);
//   //   if (currentStep > 0) {
//   //     context.read<SignupAsCustomerCubit>().changeStep(currentStep - 1);
//   //     _pageController.animateToPage(
//   //       currentStep - 1,
//   //       duration: const Duration(milliseconds: 500),
//   //       curve: Curves.easeInOut,
//   //     );
//   //   }
//   // }
//
//   void _showImagePickerOptions() => ImageService().showImagePickerOptions(
//     context,
//     onCameraImagePicked: () => context.read<SignupAsCustomerCubit>().pickImageFromCamera(context),
//     onGalleryImagePicked: () => context.read<SignupAsCustomerCubit>().pickImageFromGallery(context),
//   );
//
//   // int _getCurrentStep(BuildContext context) {
//   //   final state = context.watch<SignupAsCustomerCubit>().state;
//   //   return state is StepChanged ? state.currentStep : 0;
//   // }
//
//   File? _getProfileImage(BuildContext context) {
//     final state = context.watch<SignupAsCustomerCubit>().state;
//     return state is ImagePicked ? state.imageFile : null;
//   }
//
//   @override
//   void dispose() {
//     _pageController.dispose();
//     _emailController.dispose();
//     _passwordController.dispose();
//     _phoneController.dispose();
//     _fullNameController.dispose();
//     _bioController.dispose();
//     _timer.cancel();
//     for (var controller in _otpControllers) {
//       controller.dispose();
//     }
//     for (var focusNode in _otpFocusNodes) {
//       focusNode.dispose();
//     }
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<SignupAsCustomerCubit, SignupAsCustomerState>(
//       // listener: (context, state) {
//       //   if (state is SignupAsCustomerSuccess) {
//       //     RouteTransitionAnimation.navAndFinishWithTransition(context, const CustomerLayout(), TransitionTypeEnum.fade);
//       //   } else if (state is SignupAsCustomerError) {
//       //     ScaffoldMessenger.of(
//       //       context,
//       //     ).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Colors.red));
//       //   } else if (state is StepChanged) {
//       //     _pageController.animateToPage(
//       //       state.currentStep,
//       //       duration: const Duration(milliseconds: 500),
//       //       curve: Curves.easeInOut,
//       //     );
//       //   } else if (state is OTPVerified) {
//       //     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('OTP verified successfully')));
//       //   } else if (state is OTPSent) {
//       //     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('OTP sent successfully')));
//       //   } else if (state is ImageError) {
//       //     ScaffoldMessenger.of(
//       //       context,
//       //     ).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Colors.red));
//       //   }
//       // },
//       listener: (context, state) {
//         debugPrint('🎯 Listener received state: ${state.runtimeType}');
//
//         if (state is SignupAsCustomerSuccess) {
//           debugPrint('🎉 Success - Navigating to CustomerLayout');
//           RouteTransitionAnimation.navAndFinishWithTransition(context, const CustomerLayout(), TransitionTypeEnum.fade);
//         } else if (state is SignupAsCustomerError) {
//           debugPrint('❌ Error: ${state.message}');
//           ScaffoldMessenger.of(
//             context,
//           ).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Colors.red));
//         } else if (state is StepChanged) {
//           debugPrint('📈 StepChanged to: ${state.currentStep}');
//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             debugPrint('🔄 Animating to page: ${state.currentStep}');
//             _pageController.animateToPage(
//               state.currentStep,
//               duration: const Duration(milliseconds: 500),
//               curve: Curves.easeInOut,
//             );
//           });
//         } else if (state is OTPVerified) {
//           debugPrint('✅ OTPVerified - Showing snackbar');
//           ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('OTP verified successfully')));
//           // ❌ إزالة هذا السطر - لأن الـStepChanged يجب أن يأتي من الـCubit
//           // context.read<SignupAsCustomerCubit>().changeStep(2);
//         } else if (state is OTPSent) {
//           debugPrint('📨 OTPSent - Showing snackbar');
//           ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('OTP sent successfully')));
//         } else if (state is ImageError) {
//           debugPrint('🖼️ ImageError: ${state.message}');
//           ScaffoldMessenger.of(
//             context,
//           ).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Colors.red));
//         }
//       },
//       child: Scaffold(
//         body: SafeArea(
//           child: Column(
//             children: [
//               appIconPicture(100),
//               Expanded(
//                 child: PageView(
//                   controller: _pageController,
//                   physics: const NeverScrollableScrollPhysics(),
//                   children: [_buildBasicInfoStep(), _buildOtpStep(), _buildCompleteProfileStep()],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildBasicInfoStep() => SingleChildScrollView(
//     padding: EdgeInsets.all(20.sp),
//     child: Form(
//       key: _basicInfoFormKey,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           DelayedWidget(
//             delay: const Duration(milliseconds: 100),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text.rich(
//                   TextSpan(
//                     text: "Create your ",
//                     style: TextStyle(
//                       fontSize: FontSize.font25size,
//                       fontWeight: FontWeight.w500,
//                       color: AppColor.primaryBlack,
//                     ),
//                     children: [
//                       TextSpan(
//                         text: "account",
//                         style: TextStyle(
//                           fontSize: FontSize.font25size,
//                           fontWeight: FontWeight.bold,
//                           color: AppColor.darkGray,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Text(
//                   'quis nostrud exercitation ullamco.',
//                   style: TextStyle(
//                     fontSize: FontSize.font16size,
//                     fontWeight: FontWeight.w500,
//                     color: AppColor.lightBlack,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           30.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 200),
//             child: customTextField(
//               controller: _emailController,
//               hintText: "Email Address",
//               icon: AppAssets.email,
//               keyboardType: TextInputType.emailAddress,
//               validator: (value) => value?.validateEmail(),
//             ),
//           ),
//           20.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 300),
//             child: customTextField(
//               controller: _passwordController,
//               hintText: "Password",
//               icon: AppAssets.password2,
//               obscureText: true,
//               validator: (value) => value?.validatePassword(minLength: 8),
//             ),
//           ),
//           20.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 400),
//             child: customPhoneNumberField(context, _phoneController),
//           ),
//           40.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 500),
//             child: CustomButton(text: "Continue", onPressed: _nextStep, width: double.infinity),
//           ),
//         ],
//       ),
//     ),
//   );
//
//   Widget _buildOtpStep() => SingleChildScrollView(
//     padding: EdgeInsets.all(20.w),
//     child: Form(
//       key: _otpFormKey,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           DelayedWidget(
//             delay: const Duration(milliseconds: 100),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text.rich(
//                   TextSpan(
//                     text: "Enter your ",
//                     style: TextStyle(
//                       fontSize: FontSize.font25size,
//                       fontWeight: FontWeight.w500,
//                       color: AppColor.primaryBlack,
//                     ),
//                     children: [
//                       TextSpan(
//                         text: "code",
//                         style: TextStyle(
//                           fontSize: FontSize.font25size,
//                           fontWeight: FontWeight.bold,
//                           color: AppColor.darkGray,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 10.kH,
//                 Text(
//                   "Enter the 4 digit code that we just sent to",
//                   style: TextStyle(
//                     fontSize: FontSize.font16size,
//                     fontWeight: FontWeight.w400,
//                     color: AppColor.darkGray,
//                   ),
//                 ),
//                 4.kH,
//                 Text(
//                   _emailController.text,
//                   style: TextStyle(
//                     fontSize: FontSize.font16size,
//                     fontWeight: FontWeight.bold,
//                     color: AppColor.primaryBlack,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           30.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 150),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: List.generate(
//                 4,
//                 (index) => SizedBox(
//                   width: 65.w,
//                   height: 65.h,
//                   child: TextFormField(
//                     controller: _otpControllers[index],
//                     focusNode: _otpFocusNodes[index],
//                     textAlign: TextAlign.center,
//                     keyboardType: TextInputType.number,
//                     maxLength: 1,
//                     showCursor: false,
//                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: FontSize.font18size),
//                     validator: (value) => value?.validateOTP(requiredLength: 1),
//                     decoration: InputDecoration(
//                       counterText: "",
//                       disabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10.sp),
//                         borderSide: BorderSide(color: AppColor.secondary),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10.sp),
//                         borderSide: BorderSide(color: AppColor.primary),
//                       ),
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10.sp),
//                         borderSide: BorderSide(color: AppColor.secondary),
//                       ),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10.sp),
//                         borderSide: BorderSide(color: AppColor.secondary),
//                       ),
//                       filled: true,
//                       fillColor: AppColor.lightGray,
//                     ),
//                     onChanged: (value) {
//                       if (value.length == 1 && index < 3) {
//                         _otpFocusNodes[index + 1].requestFocus();
//                       } else if (value.isEmpty && index > 0) {
//                         _otpFocusNodes[index - 1].requestFocus();
//                       }
//                     },
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           30.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 200),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   "Didn't receive code? ",
//                   style: TextStyle(fontSize: FontSize.font14size, color: AppColor.darkGray),
//                 ),
//                 GestureDetector(
//                   onTap: _resendOTP,
//                   child: Text(
//                     "Resend OTP",
//                     style: TextStyle(
//                       fontSize: FontSize.font14size,
//                       fontWeight: FontWeight.bold,
//                       color: _remainingSeconds == 0 ? AppColor.secondary : AppColor.darkGray.withValues(alpha: 0.5),
//                       decoration: TextDecoration.underline,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           120.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 300),
//             child: Center(
//               child: Container(
//                 padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//                 decoration: BoxDecoration(
//                   color: AppColor.darkGray.withValues(alpha: 0.1),
//                   borderRadius: BorderRadius.circular(20.sp),
//                   border: Border.all(color: AppColor.darkGray.withValues(alpha: 0.3)),
//                 ),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     SvgPicture.asset(AppAssets.timer, width: 14.w, height: 14.h, color: AppColor.darkGray),
//                     8.kW,
//                     Text(
//                       _formatTime(_remainingSeconds),
//                       style: TextStyle(fontSize: FontSize.font18size, color: AppColor.darkGray),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           40.kH,
//           Row(
//             spacing: 10,
//             children: [
//               Flexible(
//                 child: DelayedWidget(
//                   delay: const Duration(milliseconds: 500),
//                   child: customOutlinedButton(text: "Back", onPressed: _previousStep, width: double.infinity),
//                 ),
//               ),
//               Flexible(
//                 child: DelayedWidget(
//                   delay: const Duration(milliseconds: 400),
//                   child: CustomButton(text: "Verify", onPressed: _nextStep, width: double.infinity),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     ),
//   );
//
//   Widget _buildCompleteProfileStep() => SingleChildScrollView(
//     padding: EdgeInsets.all(20.w),
//     child: Form(
//       key: _profileFormKey,
//       child: Column(
//         children: [
//           DelayedWidget(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text.rich(
//                   TextSpan(
//                     text: "Complete your ",
//                     style: TextStyle(
//                       fontSize: FontSize.font25size,
//                       fontWeight: FontWeight.w500,
//                       color: AppColor.primaryBlack,
//                     ),
//                     children: [
//                       TextSpan(
//                         text: "profile",
//                         style: TextStyle(
//                           fontSize: FontSize.font25size,
//                           fontWeight: FontWeight.bold,
//                           color: AppColor.darkGray,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Text(
//                   "Don't worry, only you can see your personal data. No one else will be able to see it.",
//                   style: TextStyle(
//                     fontSize: FontSize.font16size,
//                     fontWeight: FontWeight.w500,
//                     color: AppColor.lightBlack,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           30.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 100),
//             child: GestureDetector(
//               onTap: () => _showImagePickerOptions(),
//               child: Stack(
//                 children: [
//                   CircleAvatar(
//                     radius: 50.w,
//                     backgroundColor: AppColor.lightGray,
//                     backgroundImage: _getProfileImage(context) != null ? FileImage(_getProfileImage(context)!) : null,
//                     child:
//                         _getProfileImage(context) == null
//                             ? Icon(Icons.person, size: 40.w, color: AppColor.darkGray)
//                             : null,
//                   ),
//                   Positioned(
//                     bottom: 0,
//                     right: 0,
//                     child: Container(
//                       padding: EdgeInsets.all(8.w),
//                       decoration: BoxDecoration(color: AppColor.secondary, shape: BoxShape.circle),
//                       child: Icon(Icons.camera_alt, size: 16.w, color: AppColor.primaryWhite),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           if (_getProfileImage(context) != null) ...[
//             10.kH,
//             DelayedWidget(
//               child: GestureDetector(
//                 onTap: () => _showImagePickerOptions(),
//                 child: Text(
//                   'Change Photo',
//                   style: TextStyle(
//                     fontSize: FontSize.font14size,
//                     color: AppColor.secondary,
//                     fontWeight: FontWeight.bold,
//                     decoration: TextDecoration.underline,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//           30.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 200),
//             child: customTextField(
//               controller: _fullNameController,
//               hintText: "Name (First and Last)",
//               icon: AppAssets.person,
//               validator: (value) => value?.validateFullName(),
//             ),
//           ),
//           20.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 300),
//             child: GenderSelector(
//               onGenderChanged: (value) {
//                 setState(() {
//                   _selectedGender = value;
//                 });
//               },
//             ),
//           ),
//           20.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 400),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: customDropdown(
//                     value: _selectedCountry,
//                     title: "Country",
//                     items: ["USA", "Canada", "UK", "Australia"],
//                     onChanged: (value) => setState(() => _selectedCountry = value),
//                   ),
//                 ),
//                 5.kW,
//                 Expanded(
//                   child: customDropdown(
//                     value: _selectedCity,
//                     title: "City",
//                     items: ["New York", "Los Angeles", "Chicago", "Houston"],
//                     onChanged: (value) => setState(() => _selectedCity = value),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           20.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 500),
//             child: TextFormField(
//               controller: _bioController,
//               maxLines: 4,
//               decoration: InputDecoration(
//                 hintText: "Bio (Optional)",
//                 hintStyle: const TextStyle(color: AppColor.darkGray, fontWeight: FontWeight.w300),
//                 fillColor: AppColor.lightGray,
//                 filled: true,
//                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.sp), borderSide: BorderSide.none),
//               ),
//             ),
//           ),
//           40.kH,
//           BlocBuilder<SignupAsCustomerCubit, SignupAsCustomerState>(
//             builder: (context, state) {
//               return DelayedWidget(
//                 delay: const Duration(milliseconds: 600),
//                 child: CustomButton(
//                   text: state is SignupAsCustomerLoading ? "Processing..." : "Complete",
//                   onPressed: state is SignupAsCustomerLoading ? () {} : _nextStep,
//                   width: double.infinity,
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//     ),
//   );
// }

// class SignupAsCustomerScreen extends StatefulWidget {
//   const SignupAsCustomerScreen({super.key});
//
//   @override
//   State<SignupAsCustomerScreen> createState() => _SignupAsCustomerScreenState();
// }
//
// class _SignupAsCustomerScreenState extends State<SignupAsCustomerScreen> {
//   int _currentIndex = 0;
//   final PageController _pageController = PageController();
//
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _otpController = TextEditingController();
//   final TextEditingController _fullNameController = TextEditingController();
//   final TextEditingController _bioController = TextEditingController();
//
//   final List<TextEditingController> _otpControllers = List.generate(6, (index) => TextEditingController());
//   final List<FocusNode> _otpFocusNodes = List.generate(4, (index) => FocusNode());
//
//   final GlobalKey<FormState> _basicInfoFormKey = GlobalKey<FormState>();
//   final GlobalKey<FormState> _otpFormKey = GlobalKey<FormState>();
//   final GlobalKey<FormState> _profileFormKey = GlobalKey<FormState>();
//
//   String? _selectedCountry;
//   String? _selectedCity;
//
//   late Timer _timer;
//   int _remainingSeconds = 30;
//
//   File? _profileImage;
//   final ImagePicker _imagePicker = ImagePicker();
//
//   @override
//   void initState() {
//     super.initState();
//     _setupOtpFocusNodes();
//     _startTimer();
//   }
//
//   void _startTimer() =>
//       _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//         if (_remainingSeconds > 0) {
//           setState(() => _remainingSeconds--);
//         } else {
//           _timer.cancel();
//         }
//       });
//
//   void _resendOTP() {
//     if (_remainingSeconds == 0) {
//       setState(() => _remainingSeconds = 30);
//       _startTimer();
//       print("Resending OTP...");
//     }
//   }
//
//   String _formatTime(int seconds) =>
//       '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';
//
//   void _setupOtpFocusNodes() {
//     for (int i = 0; i < _otpFocusNodes.length; i++) {
//       _otpFocusNodes[i].addListener(() {
//         if (!_otpFocusNodes[i].hasFocus && _otpControllers[i].text.isEmpty) {
//           if (i > 0) {
//             _otpFocusNodes[i - 1].requestFocus();
//           }
//         }
//       });
//     }
//   }
//
//   void _nextStep() {
//     bool isValid = false;
//
//     switch (_currentIndex) {
//       case 0:
//         isValid = _basicInfoFormKey.currentState?.validate() ?? false;
//         break;
//       case 1:
//         isValid = _otpFormKey.currentState?.validate() ?? false;
//         break;
//       case 2:
//         isValid = _profileFormKey.currentState?.validate() ?? false;
//         break;
//     }
//
//     if (isValid && _currentIndex < 2) {
//       setState(() => _currentIndex++);
//       _pageController.animateToPage(
//         _currentIndex,
//         duration: const Duration(milliseconds: 500),
//         curve: Curves.easeInOut,
//       );
//     }
//   }
//
//   void _previousStep() {
//     if (_currentIndex > 0) {
//       setState(() => _currentIndex--);
//       _pageController.animateToPage(
//         _currentIndex,
//         duration: const Duration(milliseconds: 500),
//         curve: Curves.easeInOut,
//       );
//     }
//   }
//
//   Future<void> _cropImage(File imageFile) async {
//     try {
//       final CroppedFile? croppedFile = await ImageCropper().cropImage(
//         sourcePath: imageFile.path,
//         aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
//         uiSettings: [
//           AndroidUiSettings(
//             toolbarTitle: 'Crop Image',
//             toolbarColor: AppColor.secondary,
//             toolbarWidgetColor: Colors.white,
//             initAspectRatio: CropAspectRatioPreset.square,
//             lockAspectRatio: true,
//           ),
//           IOSUiSettings(title: 'Crop Image', aspectRatioLockEnabled: true, aspectRatioPickerButtonHidden: true),
//         ],
//       );
//
//       if (croppedFile != null) {
//         setState(() => _profileImage = File(croppedFile.path));
//       }
//     } catch (e) {
//       debugPrint('Error cropping image: $e');
//     }
//   }
//
//   void _showImagePickerOptions() {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.transparent,
//       builder:
//           (context) => Container(
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.only(topLeft: Radius.circular(20.sp), topRight: Radius.circular(20.sp)),
//             ),
//             child: SafeArea(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Container(
//                     width: 40.w,
//                     height: 4.h,
//                     margin: EdgeInsets.symmetric(vertical: 12.h),
//                     decoration: BoxDecoration(color: AppColor.lightGray, borderRadius: BorderRadius.circular(2.sp)),
//                   ),
//                   ListTile(
//                     leading: Icon(Icons.photo_library, color: AppColor.secondary),
//                     title: Text('Choose from Gallery'),
//                     onTap: () {
//                       Navigator.pop(context);
//                       _pickImageFromGallery();
//                     },
//                   ),
//                   ListTile(
//                     leading: Icon(Icons.camera_alt, color: AppColor.secondary),
//                     title: Text('Take a Photo'),
//                     onTap: () {
//                       Navigator.pop(context);
//                       _pickImageFromCamera();
//                     },
//                   ),
//                   10.kH,
//                 ],
//               ),
//             ),
//           ),
//     );
//   }
//
//   Future<void> _pickImageFromGallery() async {
//     final status = await Permission.photos.request();
//
//     if (status.isGranted) {
//       try {
//         final XFile? pickedFile = await _imagePicker.pickImage(
//           source: ImageSource.gallery,
//           maxWidth: 800,
//           maxHeight: 800,
//           imageQuality: 85,
//         );
//
//         if (pickedFile != null) {
//           await _cropImage(File(pickedFile.path));
//         }
//       } catch (e) {
//         print('Error picking image: $e');
//       }
//     } else {
//       _showPermissionDeniedMessage();
//     }
//   }
//
//   Future<void> _pickImageFromCamera() async {
//     final status = await Permission.camera.request();
//
//     if (status.isGranted) {
//       try {
//         final XFile? pickedFile = await _imagePicker.pickImage(
//           source: ImageSource.camera,
//           maxWidth: 800,
//           maxHeight: 800,
//           imageQuality: 85,
//         );
//
//         if (pickedFile != null) {
//           await _cropImage(File(pickedFile.path));
//         }
//       } catch (e) {
//         print('Error capturing image: $e');
//       }
//     } else {
//       _showPermissionDeniedMessage();
//     }
//   }
//
//   void _showPermissionDeniedMessage() => ScaffoldMessenger.of(context).showSnackBar(
//     SnackBar(content: Text('Permission is required to access camera and gallery'), backgroundColor: Colors.red),
//   );
//
//   void _completeSignup() {
//     if (_profileImage != null) {
//       debugPrint('Profile image path: ${_profileImage!.path}');
//     }
//     RouteTransitionAnimation.navAndFinishWithTransition(context, const CustomerLayout(), TransitionTypeEnum.fade);
//   }
//
//   @override
//   void dispose() {
//     _pageController.dispose();
//     _emailController.dispose();
//     _passwordController.dispose();
//     _phoneController.dispose();
//     _otpController.dispose();
//     _fullNameController.dispose();
//     _bioController.dispose();
//     _timer.cancel();
//     for (var controller in _otpControllers) {
//       controller.dispose();
//     }
//     for (var focusNode in _otpFocusNodes) {
//       focusNode.dispose();
//     }
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) => Scaffold(
//     body: SafeArea(
//       child: Column(
//         children: [
//           appIconPicture(100),
//           Expanded(
//             child: PageView(
//               controller: _pageController,
//               physics: const NeverScrollableScrollPhysics(),
//               children: [_buildBasicInfoStep(), _buildOtpStep(), _buildCompleteProfileStep()],
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
//
//   Widget _buildBasicInfoStep() => SingleChildScrollView(
//     padding: EdgeInsets.all(20.sp),
//     child: Form(
//       key: _basicInfoFormKey,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           DelayedWidget(
//             delay: const Duration(milliseconds: 100),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text.rich(
//                   TextSpan(
//                     text: "Create your ",
//                     style: TextStyle(
//                       fontSize: FontSize.font25size,
//                       fontWeight: FontWeight.w500,
//                       color: AppColor.primaryBlack,
//                     ),
//                     children: [
//                       TextSpan(
//                         text: "account",
//                         style: TextStyle(
//                           fontSize: FontSize.font25size,
//                           fontWeight: FontWeight.bold,
//                           color: AppColor.darkGray,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Text(
//                   'quis nostrud exercitation ullamco.',
//                   style: TextStyle(
//                     fontSize: FontSize.font16size,
//                     fontWeight: FontWeight.w500,
//                     color: AppColor.lightBlack,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           30.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 200),
//             child: customTextField(
//               controller: _emailController,
//               hintText: "Email Address",
//               icon: AppAssets.email,
//               keyboardType: TextInputType.emailAddress,
//               validator: (value) => value?.validateEmail(),
//             ),
//           ),
//           20.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 300),
//             child: customTextField(
//               controller: _passwordController,
//               hintText: "Password",
//               icon: AppAssets.password2,
//               obscureText: true,
//               validator: (value) => value?.validatePassword(minLength: 8),
//             ),
//           ),
//           20.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 400),
//             child: customPhoneNumberField(context, _phoneController),
//           ),
//           40.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 500),
//             child: CustomButton(text: "Continue", onPressed: _nextStep, width: double.infinity),
//           ),
//         ],
//       ),
//     ),
//   );
//
//   Widget _buildOtpStep() => SingleChildScrollView(
//     padding: EdgeInsets.all(20.w),
//     child: Form(
//       key: _otpFormKey,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           DelayedWidget(
//             delay: const Duration(milliseconds: 100),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text.rich(
//                   TextSpan(
//                     text: "Enter your ",
//                     style: TextStyle(
//                       fontSize: FontSize.font25size,
//                       fontWeight: FontWeight.w500,
//                       color: AppColor.primaryBlack,
//                     ),
//                     children: [
//                       TextSpan(
//                         text: "code",
//                         style: TextStyle(
//                           fontSize: FontSize.font25size,
//                           fontWeight: FontWeight.bold,
//                           color: AppColor.darkGray,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 10.kH,
//                 Text(
//                   "Enter the 4 digit code that we just sent to",
//                   style: TextStyle(
//                     fontSize: FontSize.font16size,
//                     fontWeight: FontWeight.w400,
//                     color: AppColor.darkGray,
//                   ),
//                 ),
//                 4.kH,
//                 Text(
//                   _emailController.text,
//                   style: TextStyle(
//                     fontSize: FontSize.font16size,
//                     fontWeight: FontWeight.bold,
//                     color: AppColor.primaryBlack,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           30.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 150),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: List.generate(
//                 4,
//                 (index) => SizedBox(
//                   width: 65.w,
//                   height: 65.h,
//                   child: TextFormField(
//                     controller: _otpControllers[index],
//                     focusNode: _otpFocusNodes[index],
//                     textAlign: TextAlign.center,
//                     keyboardType: TextInputType.number,
//                     maxLength: 1,
//                     showCursor: false,
//                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: FontSize.font18size),
//                     validator: (value) => value?.validateOTP(requiredLength: 1),
//                     decoration: InputDecoration(
//                       counterText: "",
//                       disabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10.sp),
//                         borderSide: BorderSide(color: AppColor.secondary),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10.sp),
//                         borderSide: BorderSide(color: AppColor.primary),
//                       ),
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10.sp),
//                         borderSide: BorderSide(color: AppColor.secondary),
//                       ),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10.sp),
//                         borderSide: BorderSide(color: AppColor.secondary),
//                       ),
//                       filled: true,
//                       fillColor: AppColor.lightGray,
//                     ),
//                     onChanged: (value) {
//                       if (value.length == 1 && index < 5) {
//                         _otpFocusNodes[index + 1].requestFocus();
//                       } else if (value.isEmpty && index > 0) {
//                         _otpFocusNodes[index - 1].requestFocus();
//                       }
//                     },
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           30.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 200),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   "Didn't receive code? ",
//                   style: TextStyle(fontSize: FontSize.font14size, color: AppColor.darkGray),
//                 ),
//                 GestureDetector(
//                   onTap: _resendOTP,
//                   child: Text(
//                     "Resend OTP",
//                     style: TextStyle(
//                       fontSize: FontSize.font14size,
//                       fontWeight: FontWeight.bold,
//                       color: _remainingSeconds == 0 ? AppColor.secondary : AppColor.darkGray.withValues(alpha: 0.5),
//                       decoration: TextDecoration.underline,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           120.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 300),
//             child: Center(
//               child: Container(
//                 padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//                 decoration: BoxDecoration(
//                   color: AppColor.darkGray.withValues(alpha: 0.1),
//                   borderRadius: BorderRadius.circular(20.sp),
//                   border: Border.all(color: AppColor.darkGray.withValues(alpha: 0.3)),
//                 ),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     SvgPicture.asset(AppAssets.timer, width: 14.w, height: 14.h, color: AppColor.darkGray),
//                     8.kW,
//                     Text(
//                       _formatTime(_remainingSeconds),
//                       style: TextStyle(fontSize: FontSize.font18size, color: AppColor.darkGray),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           40.kH,
//           Row(
//             spacing: 10,
//             children: [
//               Flexible(
//                 child: DelayedWidget(
//                   delay: const Duration(milliseconds: 500),
//                   child: customOutlinedButton(text: "Back", onPressed: _previousStep, width: double.infinity),
//                 ),
//               ),
//               Flexible(
//                 child: DelayedWidget(
//                   delay: const Duration(milliseconds: 400),
//                   child: CustomButton(text: "Verify", onPressed: _nextStep, width: double.infinity),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     ),
//   );
//
//   Widget _buildCompleteProfileStep() => SingleChildScrollView(
//     padding: EdgeInsets.all(20.w),
//     child: Form(
//       key: _profileFormKey,
//       child: Column(
//         children: [
//           DelayedWidget(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text.rich(
//                   TextSpan(
//                     text: "Complete your ",
//                     style: TextStyle(
//                       fontSize: FontSize.font25size,
//                       fontWeight: FontWeight.w500,
//                       color: AppColor.primaryBlack,
//                     ),
//                     children: [
//                       TextSpan(
//                         text: "profile",
//                         style: TextStyle(
//                           fontSize: FontSize.font25size,
//                           fontWeight: FontWeight.bold,
//                           color: AppColor.darkGray,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Text(
//                   "Don’t worry, only you ca see your personal data. No one else will be able to see it.",
//                   style: TextStyle(
//                     fontSize: FontSize.font16size,
//                     fontWeight: FontWeight.w500,
//                     color: AppColor.lightBlack,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           30.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 100),
//             child: GestureDetector(
//               onTap: _showImagePickerOptions,
//               child: Stack(
//                 children: [
//                   CircleAvatar(
//                     radius: 50.w,
//                     backgroundColor: AppColor.lightGray,
//                     backgroundImage: _profileImage != null ? FileImage(_profileImage!) : null,
//                     child: _profileImage == null ? Icon(Icons.person, size: 40.w, color: AppColor.darkGray) : null,
//                   ),
//                   Positioned(
//                     bottom: 0,
//                     right: 0,
//                     child: Container(
//                       padding: EdgeInsets.all(8.w),
//                       decoration: BoxDecoration(color: AppColor.secondary, shape: BoxShape.circle),
//                       child: Icon(Icons.camera_alt, size: 16.w, color: AppColor.primaryWhite),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           if (_profileImage != null) ...[
//             10.kH,
//             DelayedWidget(
//               child: GestureDetector(
//                 onTap: _showImagePickerOptions,
//                 child: Text(
//                   'Change Photo',
//                   style: TextStyle(
//                     fontSize: FontSize.font14size,
//                     color: AppColor.secondary,
//                     fontWeight: FontWeight.bold,
//                     decoration: TextDecoration.underline,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//           30.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 200),
//             child: customTextField(
//               controller: _fullNameController,
//               hintText: "Name (First and Last)",
//               icon: AppAssets.person,
//               validator: (value) => value?.validateFullName(),
//             ),
//           ),
//           20.kH,
//           DelayedWidget(delay: const Duration(milliseconds: 300), child: GenderSelector(onGenderChanged: (value) {})),
//           20.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 400),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: customDropdown(
//                     value: _selectedCountry,
//                     title: "Country",
//                     items: ["USA", "Canada", "UK", "Australia"],
//                     onChanged: (value) => setState(() => _selectedCountry = value),
//                   ),
//                 ),
//                 5.kW,
//                 Expanded(
//                   child: customDropdown(
//                     value: _selectedCity,
//                     title: "City",
//                     items: ["New York", "Los Angeles", "Chicago", "Houston"],
//                     onChanged: (value) => setState(() => _selectedCity = value),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           20.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 500),
//             child: TextFormField(
//               controller: _bioController,
//               maxLines: 4,
//               decoration: InputDecoration(
//                 hintText: "Bio (Optional)",
//                 hintStyle: const TextStyle(color: AppColor.darkGray, fontWeight: FontWeight.w300),
//                 fillColor: AppColor.lightGray,
//                 filled: true,
//                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.sp), borderSide: BorderSide.none),
//               ),
//             ),
//           ),
//           40.kH,
//           DelayedWidget(
//             delay: const Duration(milliseconds: 600),
//             child: CustomButton(text: "Complete", onPressed: _completeSignup, width: double.infinity),
//           ),
//         ],
//       ),
//     ),
//   );
// }
