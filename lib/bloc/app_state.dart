import 'package:equatable/equatable.dart';
import '../models/job_model.dart';

enum AppStatus { onboarding, jobList, jobDetail }

class AppState extends Equatable {
  final AppStatus status;
  final Job? selectedJob;

  const AppState({
    required this.status,
    this.selectedJob,
  });

  @override
  List<Object?> get props => [status, selectedJob];
}