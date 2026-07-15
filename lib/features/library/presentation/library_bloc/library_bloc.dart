import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulsar_app/features/library/domain/repositories/audio_repository.dart';
import 'package:pulsar_app/features/library/presentation/library_bloc/library_event.dart';
import 'package:pulsar_app/features/library/presentation/library_bloc/library_state.dart';

class LibraryBloc extends Bloc<LibraryEvent, LibraryState> {
  final AudioRepository repository;

  LibraryBloc(this.repository) : super(LibraryInitial()) {
    on<LoadLibraryEvent>(_onLoadLibrary);
  }

  Future<void> _onLoadLibrary(
    LoadLibraryEvent event,
    Emitter<LibraryState> emit,
  ) async {
    emit(LibraryLoading());

    try {
      final tracks = await repository.getLocalTracks();
      emit(LibrarySuccess(tracks: tracks));
    } catch (e) {
      emit(LibraryFailure(errorMessage: e.toString()));
    }
  }
}
