import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'services/api_service.dart';
import 'services/auth_service.dart';
import 'blocs/auth_bloc.dart';
import 'blocs/dashboard_bloc.dart';
import 'blocs/item_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final apiService = ApiService();
    final authService = AuthService();

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc(authService)),
        BlocProvider(create: (_) => DashboardBloc(apiService)),
        BlocProvider(create: (_) => ItemBloc(apiService)),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'CDLP Interview',
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        home: LoginScreen(),
        routes: {'/dashboard': (context) => const DashboardScreen()},
      ),
    );
  }
}
