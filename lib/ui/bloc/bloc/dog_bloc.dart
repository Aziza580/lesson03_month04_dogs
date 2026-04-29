import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lesson03_month04/models/dog_model.dart';
import 'package:lesson03_month04/service/api_service.dart';

part 'dog_event.dart';
part 'dog_state.dart';

class DogBloc extends Bloc<DogEvent, DogState> {
  final ApiService apiService = ApiService();

  DogBloc() : super(DogInitial()) {
    on<GetDogsEvent>((event, emit) async {
      try{
        emit(LoadingDogState());
        final List<DogModel> listDogs = await apiService.getDogs();
        emit(LoadedDogState(
        listDogs: listDogs));
      } catch (e, s) {
        print(e);
        print(s);
        emit(ErrorDogState());
      }
    });
  }
}
