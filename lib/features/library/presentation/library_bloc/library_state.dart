import 'package:pulsar_app/features/library/domain/entities/track.dart';

abstract class LibraryState {
  const LibraryState();
}

class LibraryInitial extends LibraryState {}

class LibraryLoading extends LibraryState {}

class LibrarySuccess extends LibraryState {
  final List<Track> tracks;

  const LibrarySuccess({required this.tracks});
}

class LibraryFailure extends LibraryState {
  final String errorMessage;

  const LibraryFailure({required this.errorMessage});
}
