// presentation/pages/popular_page.dart
import 'package:clean_architecture_posts_app/core/error/failures.dart';
import 'package:clean_architecture_posts_app/core/widgets/failure_widget.dart';
import 'package:clean_architecture_posts_app/popular/presentation/bloc/popular/popular_bloc.dart';
import 'package:clean_architecture_posts_app/popular/presentation/pages/popular_details_page.dart';
import 'package:clean_architecture_posts_app/popular/presentation/widgets/item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class PopularPage extends StatefulWidget {
  const PopularPage({super.key});
  @override
  State<PopularPage> createState() => _PopularPageState();
}

class _PopularPageState extends State<PopularPage> {
  final _scrollController = ScrollController();

  late final PopularBloc _bloc;
  late PopularEvent currentEvent;

  @override
  void initState() {
    super.initState();
    final GetIt getIt = GetIt.instance;
    _bloc = getIt<PopularBloc>();
    currentEvent = FetchPopular();
    _bloc.add(currentEvent);

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
            currentEvent = LoadMorePopular();
        _bloc.add(currentEvent);
        
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<PopularBloc, PopularState>(
        bloc: _bloc,
        builder: (context, state) {
          final pagination = state.pagination;
          
          if (pagination.isLoading && pagination.items.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (pagination.error != null) {
            
            if(pagination.error is ServerFailure){
              return FailureWidget(message: 'Server Error ..!',onTap: () {
                _bloc.add(currentEvent);
              },);
            }else if(pagination.error is OfflineFailure && pagination.items.isEmpty){
              return FailureWidget(message: 'Recconct your network and try ..!',onTap: () {
                _bloc.add(currentEvent);
              },);
            }
          }
           
          return ListView.builder(
            controller: _scrollController,
            itemCount:
                pagination.items.length + (pagination.isLoadingMore || pagination.retry ? 1 : 0),
            itemBuilder: (context, index) {
              if (index < pagination.items.length) {
                return GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PopularDetailsPage(
                              id: pagination.items[index].id,
                            ),
                          ));
                    },
                    child: ItemWidget(movie: pagination.items[index]));
              }else if (pagination.error != null) {
            if(pagination.error is ServerFailure){
              return FailureWidget(message: 'Server Error ..!',onTap: () {
                _bloc.add(currentEvent);
              },);
            }else if(pagination.error is OfflineFailure){
              return FailureWidget(message: 'Recconct your network and try ..!',onTap: () {
                _bloc.add(currentEvent);
              },);
            }else{
              return FailureWidget(message: pagination.error.toString(),onTap: () {
                _bloc.add(currentEvent);
              },);
            }
          }else{
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                );
            }
            },
          );
        },
      ),
    );
  }
}
