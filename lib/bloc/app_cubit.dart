import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/job_model.dart';
import 'app_state.dart';

class AppCubit extends Cubit<AppState> {
  AppCubit() : super(const AppState(status: AppStatus.onboarding));

  // تغییر وضعیت به لیست مشاغل
  void startSearching() {
    emit(const AppState(status: AppStatus.jobList));
  }

  // انتخاب شغل و رفتن به صفحه جزئیات
  void selectJob(Job job) {
    emit(AppState(status: AppStatus.jobDetail, selectedJob: job));
  }

  // بازگشت به صفحه قبلی
  void goBack() {
    if (state.status == AppStatus.jobDetail) {
      emit(const AppState(status: AppStatus.jobList));
    } else if (state.status == AppStatus.jobList) {
      emit(const AppState(status: AppStatus.onboarding));
    }
  }
}