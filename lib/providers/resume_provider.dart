import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resume_generator/services/api_services.dart';
import '../models/resume_model.dart';

final apiServiceProvider = Provider<ApiService>((ref) => ApiService());

final resumeFutureProvider =
    StateNotifierProvider<ResumeNotifier, AsyncValue<ResumeModel>>((ref) {
  final api = ref.watch(apiServiceProvider);
  return ResumeNotifier(api);
});

class ResumeNotifier extends StateNotifier<AsyncValue<ResumeModel>> {
  final ApiService api;

  ResumeNotifier(this.api) : super(const AsyncValue.loading()) {
    loadResume(); 
  }

  Future<void> loadResume({String name = 'insert-your-name-here'}) async {
    try {
      state = const AsyncValue.loading();
      final resume = await api.fetchResume(name);
      state = AsyncValue.data(resume);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> reload({String name = 'insert-your-name-here'}) =>
      loadResume(name: name);
}
