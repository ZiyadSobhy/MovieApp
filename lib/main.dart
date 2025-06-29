import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:movie_app/presentation/authentication/data/data_sources/remote/auth_api_remote_data_source.dart';
import 'package:movie_app/presentation/authentication/data/repositories/auth_repository_impl.dart';
import 'package:movie_app/presentation/authentication/domain/usecases/auth_usecase.dart';
import 'package:movie_app/presentation/authentication/domain/viewmodel/view_model.dart';
import 'movie_app.dart';

void main() {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  runApp(
    BlocProvider(
      create:
          (context) => AuthCubit(
            AuthUSeCase(
              repository: AuthRepositoryImpl(
                authRemoteDataSource: AuthApiRemoteDataSource(),
              ),
            ),
          ),
      child: const MovieApp(),
    ),
  );
}
