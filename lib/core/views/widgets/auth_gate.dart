import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vetcare/core/views/pages/bottom_nav_bar.dart';
import 'package:vetcare/features/auth/views/pages/login_page.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({
    super.key,
    required this.supabase,
  });

  final SupabaseClient supabase;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: supabase.auth.onAuthStateChange,
      builder: (context, snapshot) {
        final session = supabase.auth.currentSession;

        if (session == null) {
          return const LoginPage();
        }

        return const BottomNavBar();
      },
    );
  }
}