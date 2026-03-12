import 'package:bloc_learn/repository/auth_repo.dart';
import 'package:bloc_learn/repository/category_repo.dart';
import 'package:bloc_learn/repository/product_repo.dart';
import 'package:bloc_learn/screens/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import 'api_services/product_api_service.dart';
import 'bloc/category_list/category_bloc.dart';
import 'bloc/login/login_bloc.dart';
import 'bloc/product/product_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => LoginBloc(AuthRepository()), lazy: true),
        BlocProvider(
          create: (_) => CategoryBloc(CategoryRepository()),
          lazy: true,
        ),
        BlocProvider(
          create: (_) => ProductBloc(ProductRepository(ProductApiService())),
          lazy: true,
        ),
      ],
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Urbanist',
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
