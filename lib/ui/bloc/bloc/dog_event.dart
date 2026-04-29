part of 'dog_bloc.dart';

sealed class DogEvent extends Equatable {
  const DogEvent();

  @override
  List<Object> get props => [];
}

final class GetDogsEvent extends DogEvent{

  @override
  List<Object> get props => [];
}
