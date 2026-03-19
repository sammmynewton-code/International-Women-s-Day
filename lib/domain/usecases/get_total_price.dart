import '../../core/usecases/usecase.dart';
import '../repositories/cart_repository.dart';

class GetTotalPrice implements UseCase<double, NoParams> {
  final CartRepository repository;

  GetTotalPrice(this.repository);

  @override
  Future<double> call(NoParams params) async {
    return await repository.getTotalPrice();
  }
}
