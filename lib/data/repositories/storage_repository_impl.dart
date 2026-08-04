import '../../domain/repositories/storage_repository.dart';
import '../datasources/local_storage_datasource.dart';

/// Implementation of StorageRepository using LocalStorageDatasource
class StorageRepositoryImpl implements StorageRepository {
  final LocalStorageDatasource _datasource;

  StorageRepositoryImpl({required LocalStorageDatasource datasource})
      : _datasource = datasource;

  @override
  Future<double> getHighScore() async {
    return await _datasource.getHighScore();
  }

  @override
  Future<void> setHighScore(double score) async {
    await _datasource.setHighScore(score);
  }

  @override
  Future<bool> updateHighScore(double newScore) async {
    final currentHigh = await getHighScore();
    if (newScore > currentHigh) {
      await setHighScore(newScore);
      return true;
    }
    return false;
  }

  @override
  Future<int> getGamesPlayed() async {
    return await _datasource.getGamesPlayed();
  }

  @override
  Future<void> incrementGamesPlayed() async {
    await _datasource.incrementGamesPlayed();
  }

  @override
  Future<double> getTotalDistance() async {
    return await _datasource.getTotalDistance();
  }

  @override
  Future<void> addDistance(double distance) async {
    await _datasource.addDistance(distance);
  }

  @override
  Future<void> clearAll() async {
    await _datasource.clearAll();
  }
}
