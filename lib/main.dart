import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/repository/weather_repository.dart';
import 'features/home/managers/weather_bloc.dart';
import 'features/home/pages/weather_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized(); 
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WeatherBloc(WeatherRepository()),
      child: MaterialApp(
        title: 'Ob-havo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        home: const WeatherPage(),
      ),
    );
  }
}