# Create base folders
$folders = @(
    "lib/app/controllers",
    "lib/app/models",
    "lib/app/views",
    "lib/app/routes",
    "lib/core/network"
)
foreach ($folder in $folders) {
    if (-not (Test-Path $folder)) {
        New-Item -ItemType Directory -Force -Path $folder | Out-Null
    }
}

# dio_client.dart
@"
import 'package:dio/dio.dart';
import 'auth_interceptor.dart';

class DioClient {
  final Dio dio;

  DioClient({required this.dio}) {
    dio.options
      ..baseUrl = 'https://api.example.com'
      ..connectTimeout = const Duration(seconds: 30)
      ..receiveTimeout = const Duration(seconds: 30);
    dio.interceptors.add(AuthInterceptor());
  }
}
"@ | Set-Content "lib/core/network/dio_client.dart"

# auth_interceptor.dart
@"
import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add token or other auth headers here
    options.headers['Authorization'] = 'Bearer YOUR_TOKEN';
    super.onRequest(options, handler);
  }
}
"@ | Set-Content "lib/core/network/auth_interceptor.dart"

# app_routes.dart
@"
abstract class Routes {
  static const HOME = '/home';
}
"@ | Set-Content "lib/app/routes/app_routes.dart"

# home_view.dart
@"
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: const Center(child: Text('Home page is ready.')),
    );
  }
}
"@ | Set-Content "lib/app/views/home_view.dart"

# app_pages.dart
@"
import 'package:get/get.dart';
import '../views/home_view.dart';
import '../routes/app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: Routes.HOME,
      page: () => const HomeView(),
    ),
  ];
}
"@ | Set-Content "lib/app/routes/app_pages.dart"

Write-Host "✅ Base architecture setup complete with HomeView."
