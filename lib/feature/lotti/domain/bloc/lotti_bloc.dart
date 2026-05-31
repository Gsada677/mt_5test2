import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:test_aplication/feature/lotti/data/data_source/api_service.dart';
import 'package:test_aplication/feature/lotti/domain/LottiModel.dart';

part 'lotti_event.dart';
part 'lotti_state.dart';

class LottiBloc extends Bloc<LottiEvent, LottiState> {
  final ApiService _apiService = ApiService();

  LottiBloc() : super(LottiInitial()) {
    on<GetLottiEvent>(getList);
  }

  Future<void> getList(
    LottiEvent event,
    Emitter<LottiState> emit,
  ) async {
    try {
      emit(LoadingLottiState());
      final list = await _apiService.getList();
      emit(LoadedLottiState(list));
    } catch (_) {
      emit(ErrorCityState());
    }
  }
}
