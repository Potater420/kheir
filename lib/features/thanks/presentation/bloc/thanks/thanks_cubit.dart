import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/utils/results.dart';
import '../../../domain/entities/thank_you_message.dart';
import '../../../domain/usecases/thanks_usecases.dart';

part 'thanks_state.dart';

/// One instance for the whole app (registered in the DI container), because
/// the Profile menu, the Home card and the inbox share it.
class ThanksCubit extends Cubit<ThanksState> {
  ThanksCubit({
    required this._getMessages,
    required this._markRead,
  }) : super(const ThanksState());

  final GetThankYouMessages _getMessages;
  final MarkThankYouRead _markRead;

  Future<void> load() async {
    if (state.status == ThanksStatus.failure) emit(const ThanksState());
    final result = await _getMessages();
    if (isClosed) return;

    switch (result) {
      case Success(:final value):
        emit(ThanksState(status: ThanksStatus.loaded, items: value));
      case Err(:final failure):
        emit(ThanksState(status: ThanksStatus.failure, failure: failure));
    }
  }

  /// Updates the screen first, then tells the server.
  Future<void> markRead(String id) async {
    final target = state.items.where((item) => item.id == id).firstOrNull;
    if (target == null || target.isRead) return;
    emit(
      ThanksState(
        status: state.status,
        items: [
          for (final item in state.items)
            item.id == id ? item.copyWith(isRead: true) : item,
        ],
      ),
    );
    await _markRead(id);
  }

  /// Signed out: forget the messages.
  void reset() => emit(const ThanksState());
}