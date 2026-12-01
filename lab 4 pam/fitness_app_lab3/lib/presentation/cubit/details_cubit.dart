import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/gym_details.dart';
import '../../domain/failures/failure.dart';
import '../../domain/usecases/get_gym_details.dart';
import 'feed_state.dart' show LoadStatus;

class DetailsState {
  final LoadStatus status;
  final GymDetails? details;
  final String? error;

  const DetailsState({
    this.status = LoadStatus.loading,
    this.details,
    this.error,
  });
}

/// Încarcă detaliile sălii când se deschide pagina de detalii.
class DetailsCubit extends Cubit<DetailsState> {
  DetailsCubit(this._getGymDetails) : super(const DetailsState());

  final GetGymDetails _getGymDetails;

  Future<void> load() async {
    emit(const DetailsState());
    try {
      final details = await _getGymDetails();
      if (isClosed) return;
      emit(DetailsState(status: LoadStatus.success, details: details));
    } on Failure catch (failure) {
      if (isClosed) return;
      emit(DetailsState(status: LoadStatus.error, error: failure.message));
    } catch (_) {
      if (isClosed) return;
      emit(const DetailsState(
        status: LoadStatus.error,
        error: 'Something unexpected happened.',
      ));
    }
  }
}
