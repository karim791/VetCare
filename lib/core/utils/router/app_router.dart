import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vetcare/core/di/dependency_injection.dart';
import 'package:vetcare/core/utils/router/app_routes.dart';
import 'package:vetcare/core/views/pages/bottom_nav_bar.dart';
import 'package:vetcare/core/views/widgets/auth_gate.dart';
import 'package:vetcare/features/auth/cubit/auth_cubit.dart';
import 'package:vetcare/features/auth/views/pages/sign_up_page.dart';
import 'package:vetcare/features/booking/cubit/booking_cubit.dart';
import 'package:vetcare/features/booking/views/pages/booking_appointment_page.dart';
import 'package:vetcare/features/home/views/pages/home_page.dart';
import 'package:vetcare/features/inbox/views/pages/inbox_page.dart';
import 'package:vetcare/features/auth/views/pages/login_page.dart';
import 'package:vetcare/features/onboarding/views/pages/onboarding_page.dart';
import 'package:vetcare/features/profile/views/pages/profile_page.dart';
import 'package:vetcare/features/shop/views/pages/shop_page.dart';
import 'package:vetcare/features/visits/views/pages/visits_page.dart';

class AppRouter {
  Route<dynamic>? onGenerateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.onBoardingPage:
        final completed =
            getIt<SharedPreferences>().getBool('onboarding_completed') ?? false;

        return MaterialPageRoute(
          settings: settings,
          builder: (_) {
            if (!completed) {
              return const OnBoardingPage();
            }
            return BlocProvider(
              create: (_) => getIt<AuthCubit>(),
              child: AuthGate(supabase: getIt<SupabaseClient>()),
            );
          },
        );
      case AppRoutes.loginPage:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<AuthCubit>(),
            child: const LoginPage(),
          ),
        );
      case AppRoutes.signUpPage:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<AuthCubit>(),
            child: const SignUpPage(),
          ),
        );
      case AppRoutes.bottomNav:
        return MaterialPageRoute(builder: (_) => const BottomNavBar());
      case AppRoutes.homePage:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case AppRoutes.bookingPage:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<BookingCubit>()
              ..fetchpets()
              ..fetchClinics(),
            child: const BookAppointmentPage(),
          ),
        );
      case AppRoutes.profilePage:
        return MaterialPageRoute(builder: (_) => ProfilePage());
      case AppRoutes.inboxPage:
        return MaterialPageRoute(builder: (_) => InboxPage());
      case AppRoutes.shopPage:
        return MaterialPageRoute(builder: (_) => ShopPage());
      case AppRoutes.visitsPage:
        return MaterialPageRoute(builder: (_) => VisitsPage());
      default:
        return null;
    }
  }
}
