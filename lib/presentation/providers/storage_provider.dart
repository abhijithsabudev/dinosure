import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local_storage_datasource.dart';
import '../../data/repositories/storage_repository_impl.dart';
import '../../domain/repositories/storage_repository.dart';

/// Provider for LocalStorageDatasource (singleton)
final localStorageDatasourceProvider =
    FutureProvider<LocalStorageDatasource>((ref) async {
  final datasource = LocalStorageDatasource();
  await datasource.init();
  return datasource;
});

/// Provider for StorageRepository (singleton)
final storageRepositoryProvider =
    FutureProvider<StorageRepository>((ref) async {
  final datasource = await ref.watch(localStorageDatasourceProvider.future);
  return StorageRepositoryImpl(datasource: datasource);
});

/// Provider for high score (async)
final highScoreProvider = FutureProvider<double>((ref) async {
  final repository = await ref.watch(storageRepositoryProvider.future);
  return await repository.getHighScore();
});

/// Provider for games played (async)
final gamesPlayedProvider = FutureProvider<int>((ref) async {
  final repository = await ref.watch(storageRepositoryProvider.future);
  return await repository.getGamesPlayed();
});

/// Provider for total distance (async)
final totalDistanceProvider = FutureProvider<double>((ref) async {
  final repository = await ref.watch(storageRepositoryProvider.future);
  return await repository.getTotalDistance();
});
