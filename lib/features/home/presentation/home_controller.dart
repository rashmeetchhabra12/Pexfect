import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/pin_repository.dart';
import '../domain/pin_model.dart';

final homeFeedProvider = AsyncNotifierProvider<HomeFeedNotifier, List<Pin>>(HomeFeedNotifier.new);

class HomeFeedNotifier extends AsyncNotifier<List<Pin>> {
  int _page = 1;

  @override
  FutureOr<List<Pin>> build() async {
    _page = 1;
    return _fetchPins(page: 1);
  }

  Future<List<Pin>> _fetchPins({required int page}) async {
    final repository = ref.read(pinRepositoryProvider);
    return repository.fetchCurated(page);
  }

  Future<void> fetchMore() async {
    final currentList = state.value;
    if (currentList == null) return;

    _page++;
    // We intentionally don't set state to loading here to avoid full screen flicker.
    // The UI should handle the "pagination loading" indicator.
    
    try {
      final newPins = await _fetchPins(page: _page);
      state = AsyncValue.data([...currentList, ...newPins]);
    } catch (e, st) {
      // In a real app we might want to handle this error specifically (toast/snackbar)
      // without replacing the current list with an error state.
      state = AsyncValue.error(e, st);
    }
  }
}
