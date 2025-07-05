import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:movie_app/presentation/authentication/data/data_sources/local/auth_shard_prefs_data_source.dart';
import 'package:movie_app/presentation/authentication/data/data_sources/remote/auth_api_remote_data_source.dart';
import 'package:movie_app/presentation/authentication/data/repositories/auth_repository_impl.dart';
import 'package:movie_app/presentation/authentication/domain/usecases/auth_usecase.dart';
import 'package:movie_app/presentation/authentication/domain/viewmodel/view_model.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/data/data_sources/remote/movie_api_data_source.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/data/repositories/movie_repository_imp.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/domain/usecases/movie_usecase.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/presentation/viewmodel/view_model.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/data/data_source/movie_action_api_data_source.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/data/repositories/movie_action_repositories_imp.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/domain/use_case/movie_action_usecase.dart';
import 'package:movie_app/presentation/main_layout/tabs/home/presentation/viewmodel/movie_action_viewmodel.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/data/data_sources/remote/profile_remote_api_data_source.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/data/repositories/profile_repositories_imp.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/domain/usecases/profile_usecase.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/presentation/viewmodel/profile_viewmodel.dart';
import 'package:movie_app/presentation/main_layout/tabs/search/data/data_source/movie_api_search_data_source.dart';
import 'package:movie_app/presentation/main_layout/tabs/search/data/repositories/movie_search_repositories_imp/movie_search_repositories_imp.dart';
import 'package:movie_app/presentation/main_layout/tabs/search/domain/usecases/movie_search_usecase.dart';
import 'package:movie_app/presentation/main_layout/tabs/search/presentation/viewmodel/search_viewmodel.dart';
import 'package:movie_app/presentation/movie_details/data/data_source/movie_detail_api_data_source.dart';
import 'package:movie_app/presentation/movie_details/data/repositories/movie_detail_repositories_imp.dart';
import 'package:movie_app/presentation/movie_details/domain/use_case/movie_detail_usecase.dart';
import 'package:movie_app/presentation/movie_details/presentation/viewmodel/movie_detail_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'movie_app.dart';
import 'provider/config_provider.dart';
import 'core/routes/route_manger.dart';

void main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  final prefs = await SharedPreferences.getInstance();

  final token = prefs.getString('token') ?? '';
  final hasToken = token.isNotEmpty;

  final isFirstTime = prefs.getBool('onBoarding') == null || prefs.getBool('onBoarding') == true;

  final configProvider = ConfigProvider();
  await configProvider.loadLanguageFromPrefs();
  configProvider.onBoarding = isFirstTime;


  String initialRoute;
  if (hasToken) {
    initialRoute = RouteManger.mainLayout;
  } else if (isFirstTime) {
    initialRoute = RouteManger.firstOnboarding;
  } else {
    initialRoute = RouteManger.signIn;
  }

  runApp(
    ChangeNotifierProvider.value(
      value: configProvider,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthCubit(
              AuthUSeCase(
                repository: AuthRepositoryImpl(
                  AuthShardPrefsDataSource(),
                  authRemoteDataSource: AuthApiRemoteDataSource(),
                ),
              ),
            ),
          ),
          BlocProvider(
            create: (context) => MovieCubit(
              MovieUseCase(
                movieRepository: MovieRepositoryImp(
                  movieRemoteDataSource: MovieApiDataSource(),
                ),
              ),
            ),
          ),
          BlocProvider(
            create: (context) => SearchCubit(
              MovieSearchUseCase(
                movieSearchRepositories: MovieSearchRepositoriesImp(
                  movieRemoteSearchDataSource: MovieApiSearchDataSource(),
                ),
              ),
            ),
          ),
          BlocProvider(
            create: (context) => ActionMoviesCubit(
              GetActionMoviesUseCase(
                repository: MovieActionRepositoriesImp(
                  movieActionDataSource: MovieActionApiDataSource(),
                ),
              ),
            ),
          ),
          BlocProvider(
            create: (context) => ProfileCubit(
              ProfileUseCase(
                profileRepositories: ProfileRepositoriesImp(
                  profileRemoteDataSource: ProfileRemoteApiDataSource(),
                ),
              ),
            ),
          ),
          BlocProvider(
            create: (context) => MovieDetailCubit(
              MovieDetailUseCase(
                movieDetailRepositories: MovieDetailRepositoriesImp(
                  movieDetailDataSource: MovieDetailApiDataSource(),
                ),
              ),
            ),
          ),
        ],
        child: MovieApp(initialRoute: initialRoute),
      ),
    ),
  );
}
