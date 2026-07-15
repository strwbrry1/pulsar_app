import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:pulsar_app/features/library/presentation/library_bloc/library_bloc.dart';
import 'package:pulsar_app/features/library/presentation/library_bloc/library_state.dart';
import 'package:pulsar_app/features/library/presentation/widgets/track_tile.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Моя Медиатека')),
      body: BlocBuilder<LibraryBloc, LibraryState>(
        builder: (context, state) {
          if (state is LibraryLoading) {
            return SpinKitWave(color: Colors.orange);
          }

          if (state is LibrarySuccess) {
            if (state.tracks.isEmpty) {
              return Center(
                child: Text(
                  "Треки на устройстве не найдены :(",
                  textAlign: TextAlign.center,
                ),
              );
            } else {
              return ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: state.tracks.length,
                itemBuilder: (context, index) {
                  final data = state.tracks[index];
                  return TrackTile(
                    track: data,
                    onTap: () {
                      debugPrint('Нажали на трек: ${data.title}');
                    },
                  );
                },
              );
            }
          }

          if (state is LibraryFailure) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(
                  16.0,
                ), // Будет круто в будущем добавить кнопку "Повторить"
                child: Text(
                  "При загрузке возникла ошибка:\n${state.errorMessage}",
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            );
          }

          return const SizedBox.shrink(); // Для LibraryInitial
        },
      ),
    );
  }
}
