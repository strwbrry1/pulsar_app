import 'dart:io';

import 'package:on_audio_query/on_audio_query.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:pulsar_app/features/library/domain/entities/track.dart';
import 'package:pulsar_app/features/library/domain/repositories/audio_repository.dart';

class AudioRepositoryImpl implements AudioRepository {
  final OnAudioQuery _audioQuery = OnAudioQuery();

  @override
  Future<List<Track>> getLocalTracks() async {
    bool hasPermission = await _requestPermission();

    if (!hasPermission) {
      return [];
    }

    List<SongModel> songModels = await _audioQuery.querySongs(
      sortType: SongSortType.TITLE,
      orderType: OrderType.ASC_OR_SMALLER,
      uriType: UriType.EXTERNAL,
    );

    return songModels
        .map(
          (song) => Track(
            id: song.id.toString(),
            title: song.title,
            artist: song.artist ?? "Неизвестный исполнитель",
            path: song.data,
            duration: Duration(milliseconds: song.duration ?? 0),
          ),
        )
        .toList();
  }

  Future<bool> _requestPermission() async {
    if (Platform.isAndroid) {
      final statuses = await [Permission.storage, Permission.audio].request();

      final isStorageGranted = statuses[Permission.storage]?.isGranted ?? false;
      final isAudioGranted = statuses[Permission.audio]?.isGranted ?? false;

      return isStorageGranted || isAudioGranted;
    }
    return true;
  }
}
