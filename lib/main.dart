
import 'package:clean_architecture_posts_app/home_page.dart';
import 'package:clean_architecture_posts_app/popular/presentation/bloc/popular/popular_bloc.dart';
import 'package:clean_architecture_posts_app/popular/presentation/bloc/popular_details/popular_details_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/app_theme.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await dotenv.load();
  await di.init();
   Hive.box('Movie_Key');
   
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(
              create: (_) => di.sl<PopularBloc>()),
          BlocProvider(
              create: (_) => di.sl<PopularDetailsCubit>()),        
        ],
        child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: appTheme,
            title: 'Products App',
            home: const HomePage()));
  }
}
