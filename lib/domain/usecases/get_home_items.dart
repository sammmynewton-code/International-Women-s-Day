import '../../core/usecases/usecase.dart';
import '../entities/home_item.dart';
import '../repositories/home_repository.dart';

class GetHomeItems implements UseCase<List<HomeItem>, NoParams> {
  final HomeRepository repository;

  GetHomeItems(this.repository);

  @override
  Future<List<HomeItem>> call(NoParams params) async {
    return await repository.getHomeItems();
  }
}
