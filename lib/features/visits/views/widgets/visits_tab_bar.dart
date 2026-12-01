import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vetcare/core/utils/themes/app_colors.dart';
import 'package:vetcare/features/visits/views/widgets/tab_bar_view/cancelled_tab_bar.dart';
import 'package:vetcare/features/visits/views/widgets/tab_bar_view/completed_tab_bar.dart';
import 'package:vetcare/features/visits/views/widgets/tab_bar_view/confirmed_tab_bar.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../cubit/visits_cubit.dart';

class VisitsTabBar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: SizedBox(
        height: 510,
        child: Column(
          children: [
            TabBar(
              tabs: [
                Tab(child: Text('Confirmed')),
                Tab(child: Text('Completed')),
                Tab(child: Text('Cancelled')),
              ],
              indicatorColor: AppColors.deepGreen,
              labelColor: AppColors.deepGreen,
            ),
            Expanded(
              child: TabBarView(
                children: [
                  BlocProvider(
                    create: (_) =>
                        getIt<VisitsCubit>()
                          ..fetchAppointmentsList(status: 'confirmed'),
                    child: const ConfirmedTabBar(),
                  ),
                  BlocProvider(
                    create: (_) =>
                        getIt<VisitsCubit>()
                          ..fetchAppointmentsList(status: 'completed'),
                    child: const CompletedTabBar(),
                  ),
                  BlocProvider(
                    create: (_) =>
                        getIt<VisitsCubit>()
                          ..fetchAppointmentsList(status: 'cancelled'),
                    child: const CancelledTabBar(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
