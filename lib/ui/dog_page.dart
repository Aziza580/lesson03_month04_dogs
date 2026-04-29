import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lesson03_month04/service/api_service.dart';
import 'package:lesson03_month04/ui/bloc/bloc/dog_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DogPage extends StatefulWidget{
  const DogPage({super.key});

  @override
  State<DogPage> createState() => _DogPage();
}

class _DogPage extends State<DogPage>{
  final ApiService apiService = ApiService();
  final DogBloc _dogBloc = DogBloc();

  @override
  void initState() {
    _dogBloc.add(GetDogsEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  BlocBuilder<DogBloc, DogState>(
          bloc: _dogBloc,
          builder: (context, state) {
            if (state is LoadingDogState) {
              return CircularProgressIndicator();
            }
            if (state is LoadedDogState) {
              final listDogs = state.listDogs;
              return ListView.builder(
                itemCount: listDogs.length,
                itemBuilder: (context, index) {
                  final dog = state.listDogs[index];
                  return Column(
                    children: [
                      Image.network(
                        dog.url, 
                        width: dog.width.toDouble(), 
                        height: dog.height.toDouble(),
                        ),
                        Text(dog.id)
                    ],
                  );
                });
            }
            if (state is ErrorDogState) {
              return Text('ERROR');
            }
            return Text('');
          },
          ),//
      
    );//
  }

  @override
  void dispose() {
    _dogBloc.close();
    super.dispose();
  }
}