import '../../domain/entities/home_item.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/mock_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  final MockDataSource dataSource;

  HomeRepositoryImpl(this.dataSource);

  @override
  Future<List<HomeItem>> getHomeItems() async {
    return await dataSource.getHomeItems();
  }
}
