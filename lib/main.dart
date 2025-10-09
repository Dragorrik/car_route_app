import 'package:car_route_app/bloc/map_bloc.dart';
import 'package:car_route_app/pages/map_page.dart';
import 'package:car_route_app/repositories/route_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  final routeRepository = RouteRepository();
  runApp(MyApp(repository: routeRepository));
}

class MyApp extends StatelessWidget {
  final RouteRepository repository;
  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: dotenv.env['APP_NAME'],
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: BlocProvider(
        create: (context) => MapBloc(repository),
        child: const MapPage(),
      ),
    );
  }
}
