import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
//import 'package:intl/date_symbol_data_file.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vetcare/core/di/dependency_injection.dart';
import 'package:vetcare/core/helpers/app_constant.dart';
import 'package:vetcare/core/utils/router/app_router.dart';
import 'package:vetcare/vet_care_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  // await initializeDateFormatting('en');
  await Supabase.initialize(
    url: AppConstant.supabaseUrl,
    publishableKey: AppConstant.publishableKey,
  );
  final preferences = await SharedPreferences.getInstance();
  setupGetIt(Supabase.instance.client,preferences);
  

  runApp(VetCareApp(appRouter: AppRouter()));
}
