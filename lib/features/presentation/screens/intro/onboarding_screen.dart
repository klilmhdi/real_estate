import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_estate/core/utils/fonts/font_size.dart';
import 'package:real_estate/features/presentation/manage/onboarding/onboarding_cubit.dart';
import 'package:real_estate/features/presentation/widgets/custom_button/custom_button.dart';

import '../../../../core/utils/color/color.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;
  final Duration _pageTransitionDuration = const Duration(milliseconds: 300);
  final Curve _pageTransitionCurve = Curves.easeIn;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OnboardingCubit(),
      child: BlocConsumer<OnboardingCubit, OnboardingState>(
        listener: (context, state) {
          if (state is OnboardingCompleted) {}
        },
        builder: (context, state) {
          final cubit = context.read<OnboardingCubit>();
          return _buildOnboardingContent(context, cubit, state.currentPage);
        },
      ),
    );
  }

  Widget _buildOnboardingContent(BuildContext context, OnboardingCubit cubit, int currentPage) => Scaffold(
    body: SafeArea(
      child: Stack(
        children: [
          Column(
            children: [
              const Spacer(),
              _buildPageViewWithText(context, cubit, _pageController),
              _buildNavigationButton(cubit, currentPage),
              const Spacer(),
            ],
          ),
          Align(alignment: Alignment(0.0, 0.2), child: buildPageIndicators(cubit, currentPage)),
        ],
      ),
    ),
  );

  Widget _buildNavigationButton(OnboardingCubit cubit, int currentPage) {
    final isLastPage = currentPage == cubit.pages.length - 1;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 5),
      child: CustomButton(
        height: 50,
        onPressed: () {
          if (isLastPage) {
            cubit.completeOnboarding(context);
          } else {
            cubit.nextPage();
            _pageController.nextPage(duration: _pageTransitionDuration, curve: _pageTransitionCurve);
          }
        },
        text: isLastPage ? "Let's start" : "Next",
      ),
    );
  }

  Widget _buildPageViewWithText(BuildContext context, OnboardingCubit cubit, PageController controller) => SizedBox(
    height: 500,
    child: PageView.builder(
      controller: controller,
      onPageChanged: cubit.goToPage,
      itemCount: cubit.pages.length,
      itemBuilder: (context, index) {
        final pageData = cubit.pages[index];
        return Column(
          children: [
            Expanded(flex: 5, child: SvgPicture.asset(pageData["image"]!, fit: BoxFit.contain)),
            Spacer(),
            Expanded(
              flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 5),
                    child: Text(
                      pageData["title"]!,
                      style: Theme.of(
                        context,
                      ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold, fontSize: FontSize.font24size),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 5),
                    child: Text(
                      pageData["desc"]!,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: FontSize.font14size, color: Colors.grey[300], fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    ),
  );

  Widget buildPageIndicators(OnboardingCubit cubit, int currentPage) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: List.generate(
      cubit.pages.length,
      (index) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2.5),
        child: Container(
          width: 30,
          height: 5,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: currentPage == index ? AppColor.primary : AppColor.lightBlack.withValues(alpha: 0.08),
          ),
        ),
      ),
    ),
  );
}
