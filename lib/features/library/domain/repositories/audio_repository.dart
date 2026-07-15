import 'package:pulsar_app/features/library/domain/entities/track.dart';

abstract class AudioRepository {
  Future<List<Track>> getLocalTracks();
}
