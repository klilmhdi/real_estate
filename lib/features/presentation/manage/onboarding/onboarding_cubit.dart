import 'package:bloc/bloc.dart';
import 'package:real_estate/core/enum/transition_type_enum.dart';
import 'package:real_estate/core/utils/animations/route_transitions_animation.dart';
import 'package:real_estate/core/utils/assets/app_assets.dart';
import 'package:real_estate/features/presentation/screens/intro/login_screen.dart';
// import 'package:fae_prime_app/core/utils/assets/assets.dart';
// import 'package:fae_prime_app/generated/l10n.dart';
// import 'package:real_estate/core/utils/assets/app_assets.dart';
// import 'package:real_estate/generated/l10n.dart';

part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(OnboardingInitial(0));

  final int totalPages = 3;

  final List<Map<String, String>> pages = [
    {"image": AppAssets.onboarding1, "title": "Lorem Ipsum is simply dummy text printing", "desc": "Lorem Ipsum is simply dummy text of the printing and typesetting industry."},
    {"image": AppAssets.onboarding2, "title": "Lorem Ipsum is simply dummy text printing", "desc": "Lorem Ipsum is simply dummy text of the printing and typesetting industry."},
    {"image": AppAssets.onboarding3, "title": "Lorem Ipsum is simply dummy text printing", "desc": "Lorem Ipsum is simply dummy text of the printing and typesetting industry."},
  ];

  void nextPage() {
    if (state.currentPage < totalPages - 1) {
      emit(OnboardingUpdated(state.currentPage + 1));
    }
  }

  void previousPage() {
    if (state.currentPage > 0) {
      emit(OnboardingUpdated(state.currentPage - 1));
    }
  }

  void goToPage(int page) {
    if (page >= 0 && page < totalPages) {
      emit(OnboardingUpdated(page));
    }
  }

  void completeOnboarding(context) {
    RouteTransitionAnimation.navAndFinishWithTransition(
        context,
        LoginScreen(),
        TransitionTypeEnum.fade
    );
    emit(OnboardingCompleted());
  }
}
