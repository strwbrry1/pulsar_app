import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulsar_app/features/library/domain/repositories/audio_repository_impl.dart';
import 'package:pulsar_app/features/library/presentation/library_bloc/library_bloc.dart';
import 'package:pulsar_app/features/library/presentation/library_bloc/library_event.dart';
import 'package:pulsar_app/features/library/presentation/pages/library_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Audio Player',
      theme: ThemeData(primarySwatch: Colors.orange, useMaterial3: true),
      home: BlocProvider(
        create: (context) =>
            LibraryBloc(AudioRepositoryImpl())..add(const LoadLibraryEvent()),
        child: const LibraryScreen(),
      ),
    );
  }
}
