import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'injection.config.dart';
import '../routes/app_router.dart';

final getIt = GetIt.instance;

@InjectableInit(preferRelativeImports: true)
Future<void> configureInjection() async {
  debugPrint('Starting dependency injection');

  // Register AppRouter manually
  getIt.registerLazySingleton<AppRouter>(() => AppRouter());

  // Run the generated Injectable init
  await getIt.init(environment: Environment.prod);
}
