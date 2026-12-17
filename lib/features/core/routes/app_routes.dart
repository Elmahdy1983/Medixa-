import 'package:flutter/material.dart';
import 'package:medixa/features/assistant/body_selection_screen.dart';
import 'package:medixa/features/assistant/chat_screen.dart';
import 'package:medixa/features/assistant/disclaimer_screen.dart';
import 'package:medixa/features/assistant/emergency_screen.dart';
import 'package:medixa/features/auth/login_screen.dart';
import 'package:medixa/features/auth/otp_screen.dart';
import 'package:medixa/features/auth/signup_screen.dart';
import 'package:medixa/features/auth/terms_screen.dart';
import 'package:medixa/features/booking/booking_checkout_screen.dart';
import 'package:medixa/features/booking/booking_tracking_screen.dart';
import 'package:medixa/features/booking/cart_screen.dart';
import 'package:medixa/features/booking/lab_details_screen.dart';
import 'package:medixa/features/booking/lab_selection_screen.dart';
import 'package:medixa/features/booking/suggested_tests_screen.dart';
import 'package:medixa/features/booking/transfer_payment_screen.dart';
import 'package:medixa/features/booking/visit_method_screen.dart';
import 'package:medixa/features/home/home_screen.dart';
import 'package:medixa/features/onboarding/onboarding_screen.dart';
import 'package:medixa/features/profile/health_profile_screen.dart';
import 'package:medixa/features/profile/widgets/account_screen.dart';
import 'package:medixa/features/profile/widgets/manage_subscription_screen.dart';
import 'package:medixa/features/results/rating_screen.dart';
import 'package:medixa/features/results/recommended_specialty_screen.dart';
import 'package:medixa/features/results/report_details_screen.dart';
import 'package:medixa/features/results/results_archive_screen.dart';
import 'package:medixa/features/results/results_ready_screen.dart';
import 'package:medixa/features/splash/splash_screen.dart';
import 'package:medixa/features/subscription/checkout_screen.dart';
import 'package:medixa/features/subscription/subscription_screen.dart';
import 'package:medixa/features/subscription/success_screen.dart';
// import '../../features/splash/splash_screen.dart';
// import '../../features/onboarding/onboarding_screen.dart';
// import '../../features/auth/login_screen.dart';
// import '../../features/auth/signup_screen.dart';
// import '../../features/auth/otp_screen.dart';
// import '../../features/auth/terms_screen.dart';
// import '../../features/profile/health_profile_screen.dart';
// import '../../features/home/home_screen.dart';
// import '../../features/subscription/subscription_screen.dart';
// import '../../features/subscription/checkout_screen.dart';
// import '../../features/subscription/success_screen.dart';
// import '../../features/assistant/disclaimer_screen.dart';
// import '../../features/assistant/body_selection_screen.dart';
// import '../../features/assistant/chat_screen.dart';
// import '../../features/assistant/emergency_screen.dart';
// import '../../features/booking/suggested_tests_screen.dart';
// import '../../features/booking/lab_selection_screen.dart';
// import '../../features/booking/lab_details_screen.dart';
// import '../../features/booking/cart_screen.dart';
// import '../../features/booking/booking_checkout_screen.dart';
// import '../../features/booking/transfer_payment_screen.dart';
// import '../../features/booking/booking_tracking_screen.dart';
// import '../../features/results/results_ready_screen.dart';
// import '../../features/results/recommended_specialty_screen.dart';
// import '../../features/results/report_details_screen.dart';
// import '../../features/results/rating_screen.dart';
// import '../../features/results/results_archive_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const signup = '/signup';
  static const otp = '/otp';
  static const terms = '/terms';
  static const healthProfile = '/health-profile';
  static const home = '/home';
  static const subscription = '/subscription';
  static const checkout = '/checkout';
  static const success = '/success';
  static const disclaimer = '/disclaimer';
  static const bodySelection = '/body-selection';
  static const chat = '/chat';
  static const emergency = '/emergency';
  static const suggestedTests = '/suggested-tests';
  static const labSelection = '/lab-selection';
  static const labDetails = '/lab-details';
  static const cart = '/cart';
  static const visitMethod = '/visit-method';
  static const bookingCheckout = '/booking-checkout';
  static const transferPayment = '/transfer-payment';
  static const bookingTracking = '/booking-tracking';
  static const resultsReady = '/results-ready';
  static const recommendedSpecialty = '/recommended-specialty';
  static const reportDetails = '/report-details';
  static const rating = '/rating';
  static const resultsArchive = '/results-archive';
  static const account = '/account';
  static const manageSubscription = '/manage-subscription';

  static Map<String, WidgetBuilder> get routes => {
        splash: (_) => const SplashScreen(),
        onboarding: (_) => const OnboardingScreen(),
        login: (_) => const LoginScreen(),
        signup: (_) => const SignupScreen(),
        otp: (_) => const OtpScreen(),
        terms: (_) => const TermsScreen(),
        healthProfile: (_) => const HealthProfileScreen(),
        home: (_) => const HomeScreen(),
        subscription: (_) => const SubscriptionScreen(),
        checkout: (_) => const CheckoutScreen(),
        success: (_) => const SuccessScreen(),
        disclaimer: (_) => const DisclaimerScreen(),
        bodySelection: (_) => const BodySelectionScreen(),
        chat: (_) => const ChatScreen(),
        emergency: (_) => const EmergencyScreen(),
        suggestedTests: (_) => const SuggestedTestsScreen(),
        labSelection: (_) => const LabSelectionScreen(),
        labDetails: (_) => const LabDetailsScreen(),
        cart: (_) => const CartScreen(),
        visitMethod: (_) => const VisitMethodScreen(),
        bookingCheckout: (_) => const BookingCheckoutScreen(),
        transferPayment: (_) => const TransferPaymentScreen(),
        bookingTracking: (_) => const BookingTrackingScreen(),
        resultsReady: (_) => const ResultsReadyScreen(),
        recommendedSpecialty: (_) => const RecommendedSpecialtyScreen(),
        reportDetails: (_) => const ReportDetailsScreen(),
        rating: (_) => const RatingScreen(),
        resultsArchive: (_) => const ResultsArchiveScreen(),
        account: (_) => const AccountScreen(),
        manageSubscription: (_) => const ManageSubscriptionScreen(),
      };
}