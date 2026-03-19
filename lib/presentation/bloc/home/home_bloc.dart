import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../domain/usecases/get_home_items.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetHomeItems getHomeItems;

  HomeBloc({required this.getHomeItems}) : super(HomeInitial()) {
    on<LoadHome>((event, emit) async {
      emit(HomeLoading());
      try {
        final items = await getHomeItems(NoParams());
        emit(HomeLoaded(items));
      } catch (e) {
        emit(HomeError(e.toString()));
      }
    });
  }
}
