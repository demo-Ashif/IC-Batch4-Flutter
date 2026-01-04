import 'package:batch4_flutter_classes/presentation/home/pages/main_navigation_page.dart';
import 'package:batch4_flutter_classes/presentation/user/cubit/user_cubit.dart';
import 'package:batch4_flutter_classes/presentation/user/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/network/api_client.dart';
import 'core/storage/token_storage.dart';
import 'data/remote_datasource/auth_remote_datasource.dart';
import 'data/remote_datasource/brand_remote_data_source.dart';
import 'data/remote_datasource/category_remote_datasource.dart';
import 'data/remote_datasource/product_remote_data_source.dart';
import 'data/remote_datasource/product_slider_remote_data_source.dart';
import 'data/remote_datasource/user_remote_datasource.dart';
import 'data/repository_impl/auth_repository_impl.dart';
import 'data/repository_impl/brand_repository_impl.dart';
import 'data/repository_impl/category_repository_impl.dart';
import 'data/repository_impl/product_repository_impl.dart';
import 'data/repository_impl/product_slider_repository_impl.dart';
import 'data/repository_impl/user_repository_impl.dart';
import 'domain/repository/auth_repository.dart';
import 'domain/repository/user_repository.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize API client for the new ecommerce API
    final apiClient = ApiClient(
      baseUrl: 'https://ecommerce-api.codesilicon.com',
    );

    // Initialize data sources
    final brandRemoteDataSource = BrandRemoteDataSource(
        apiClient: apiClient
    );

    final categoryRemoteDataSource = CategoryRemoteDataSource(
        apiClient: apiClient
    );

    final productSliderRemoteDataSource = ProductSliderRemoteDataSource(
      apiClient: apiClient,
    );

    final productRemoteDataSource = ProductRemoteDataSource(
      apiClient: apiClient,
    );

    // Initialize repositories
    final brandRepository = BrandRepositoryImpl(
      remoteDataSource: brandRemoteDataSource,
    );
    final categoryRepository = CategoryRepositoryImpl(
      remoteDataSource: categoryRemoteDataSource,
    );
    final productSliderRepository = ProductSliderRepositoryImpl(
      remoteDataSource: productSliderRemoteDataSource,
    );
    final productRepository = ProductRepositoryImpl(
      remoteDataSource: productRemoteDataSource,
    );

    // Auth & User
    final authRemoteDataSource = AuthRemoteDataSource(apiClient: apiClient);
    final userRemoteDataSource = UserRemoteDataSource(apiClient: apiClient);

    final AuthRepository authRepository = AuthRepositoryImpl(
      remoteDataSource: authRemoteDataSource,
    );
    final UserRepository userRepository = UserRepositoryImpl(
      remoteDataSource: userRemoteDataSource,
    );

    final tokenStorage = TokenStorage();


    return BlocProvider(
      create: (_) => UserCubit(
        authRepository: authRepository,
        userRepository: userRepository,
        tokenStorage: tokenStorage
      )..initialize(),

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Ecommerce App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
          cardTheme: CardThemeData(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          chipTheme: ChipThemeData(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),),
        home: MainNavigationPage(
          brandRepository: brandRepository,
          categoryRepository: categoryRepository,
          productRepository: productRepository,
          productSliderRepository: productSliderRepository,

        ),

      ),
    );
  }
}