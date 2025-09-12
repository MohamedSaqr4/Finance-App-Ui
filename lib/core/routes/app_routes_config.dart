import 'package:my_finance/core/routes/app_routes.dart';
import 'package:my_finance/features/authentication/presentation/view/create_new_password_view.dart';
import 'package:my_finance/features/authentication/presentation/view/forgot_password_view.dart';
import 'package:my_finance/features/home/presentation/view/home_view.dart';
import 'package:my_finance/features/authentication/presentation/view/login_view.dart';
import 'package:my_finance/features/authentication/presentation/view/otp_verification_view.dart';
import 'package:my_finance/features/authentication/presentation/view/password_changed_view.dart';
import 'package:my_finance/features/authentication/presentation/view/register_view.dart';
import 'package:my_finance/features/main_navigation/main_navigation_views.dart';
import 'package:my_finance/features/on_boarding/presentation/view/on_boarding_view.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter =
    GoRouter(initialLocation: AppRoutes.onboarding, routes: [
  GoRoute(
    path: AppRoutes.onboarding,
    builder: (context, state) => const OnBoardingview(),
  ),
  GoRoute(
    path: AppRoutes.login,
    builder: (context, state) => const LoginView(),
  ),
  GoRoute(
    path: AppRoutes.register,
    builder: (context, state) => const RegisterView(),
  ),
  GoRoute(
    path: AppRoutes.forgotPassword,
    builder: (context, state) => const ForgotPasswordView(),
  ),
  GoRoute(
    path: AppRoutes.otpVerification,
    builder: (context, state) => OtpVerificationView(),
  ),
  GoRoute(
    path: AppRoutes.createNewPassword,
    builder: (context, state) => const CreateNewPasswordView(),
  ),
  GoRoute(
    path: AppRoutes.passwordChanged,
    builder: (context, state) => const PasswordChangedView(),
  ),
  GoRoute(
    path: AppRoutes.mainNavigationView,
    builder: (context, state) => const MainNavigationViews(),
  ),
  GoRoute(
    path: AppRoutes.home,
    builder: (context, state) => const HomeView(),
  ),
]);
