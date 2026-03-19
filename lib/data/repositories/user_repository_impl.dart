import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/mock_data_source.dart';

class UserRepositoryImpl implements UserRepository {
  final MockDataSource dataSource;

  UserRepositoryImpl(this.dataSource);

  @override
  Future<User> getUserProfile() async {
    return await dataSource.getUserProfile();
  }
}
