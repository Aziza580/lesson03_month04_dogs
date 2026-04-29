part of 'dog_bloc.dart';

sealed class DogState extends Equatable {
  const DogState();
  
  @override
  List<Object> get props => [];
}

final class DogInitial extends DogState {}

final class LoadingDogState extends DogState {}

final class LoadedDogState extends DogState {
  final List<DogModel> listDogs;

  const LoadedDogState({required this.listDogs});

  @override
  List<Object> get props => [listDogs];
}

final class ErrorDogState extends DogState {}
