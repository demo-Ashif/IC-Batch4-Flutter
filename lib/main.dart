import 'package:batch4_flutter_classes/presentation/home/pages/main_navigation_page.dart';
import 'package:flutter/material.dart';

import 'core/network/api_client.dart';
import 'data/remote_datasource/category_remote_datasource.dart';
import 'data/repository_impl/category_repository_impl.dart';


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
    final categoryRemoteDataSource = CategoryRemoteDataSource(
        apiClient: apiClient
    );

    final categoryRepository = CategoryRepositoryImpl(
      remoteDataSource: categoryRemoteDataSource,
    );

    return MaterialApp(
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
        ), ),
      home: MainNavigationPage(
        categoryRepository: categoryRepository,
      ),

    );
  }
}