import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/app_cubit.dart';
import 'bloc/app_state.dart';
import 'screens/onboarding_screen.dart';
import 'screens/jobs_list_screen.dart';
import 'screens/job_detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AppCubit(),
      child: MaterialApp(
        title: 'Job Finder',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF1E1E1E),
          useMaterial3: true,
        ),
        home: const AppNavigator(),
      ),
    );
  }
}

class AppNavigator extends StatelessWidget {
  const AppNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppState>(
      builder: (context, state) {
        switch (state.status) {
          case AppStatus.onboarding:
            return const OnboardingScreen();
          case AppStatus.jobList:
            return const JobsListScreen();
          case AppStatus.jobDetail:
            if (state.selectedJob != null) {
              return JobDetailScreen(job: state.selectedJob!);
            }
            return const JobsListScreen();
        }
      },
    );
  }
}