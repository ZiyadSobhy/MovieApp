import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/resources/assets_manger/assets_manger.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/resources/constant_manager/constant_manager.dart';
import 'package:movie_app/core/routes/route_manger.dart';
import 'package:movie_app/core/widgets/custom_elevated_button.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/presentation/tabs/history.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/presentation/tabs/watch_list.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/presentation/viewmodel/profile_viewmodel.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/presentation/widgets/build_stat_column.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/presentation/widgets/profile_tabs_switcher.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../authentication/data/data_sources/local/auth_shard_prefs_data_source.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  int selectedIndex = 0;
  int avatarId = ConstantManager.avatarId;

  final avatarList = [
    AssetsManger.avatar1,
    AssetsManger.avatar2,
    AssetsManger.avatar3,
    AssetsManger.avatar4,
    AssetsManger.avatar5,
    AssetsManger.avatar6,
    AssetsManger.avatar7,
    AssetsManger.avatar8,
    AssetsManger.avatar9,
    AssetsManger.avatar10,
  ];

  @override
  void initState() {
    super.initState();
    fetchUserProfile();
    loadAvatarIdFromPrefs();
  }

  void fetchUserProfile() async {
    final token = await AuthShardPrefsDataSource().getToken();
    if (token.isNotEmpty) {
      context.read<ProfileCubit>().fetchProfile(token);
    } else {
      debugPrint('⚠️ Token is empty');
    }
  }

  Future<void> loadAvatarIdFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      avatarId = prefs.getInt('avatar_id') ?? 1;
      ConstantManager.avatarId = avatarId;
    });
  }

  Future<void> handleLogout(BuildContext context) async {
    final loc = AppLocalizations.of(context)!;
    final shouldLogout = await showDialog(
      context: context,
      builder: (context) =>
          AlertDialog(
            title: Text(loc.confirmLogout),
            content: Text(loc.areYouSure),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(loc.cancel),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(loc.logout),
              ),
            ],
          ),
    );

    if (shouldLogout == true) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      Navigator.pushReplacementNamed(context, RouteManger.signIn);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    final int movieWatchCount = ConstantManager.watchList.length;
    final int historyCount = ConstantManager.historyList.length;

    return Scaffold(
      backgroundColor: ColorManager.black,
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(
                height: 140.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    BlocBuilder<ProfileCubit, ProfileState>(
                      builder: (context, state) {
                        if (state is ProfileLoading) {
                          return const CircularProgressIndicator();
                        } else if (state is ProfileLoaded && state.profile.data != null) {
                          final user = state.profile.data!;
                          final id = (user.avaterId ?? 1).clamp(
                              1, avatarList.length);
                          final avatarPath = avatarList[id - 1];
                          final userName = user.name
                              ?.trim()
                              .isNotEmpty == true ? user.name! : loc.noName;

                          return Column(
                            children: [
                              Image.asset(
                                avatarPath,
                                width: 100.w,
                                height: 100.h,
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                userName,
                                style: GoogleFonts.roboto(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w500,
                                  color: ColorManager.white,
                                ),
                              ),
                            ],
                          );
                        } else if (state is ProfileError) {
                          return Text(
                            '${loc.error}: ${state.message}',
                            style: const TextStyle(color: Colors.red),
                          );
                        } else {
                          return Text(
                            loc.loading,
                            style: const TextStyle(color: Colors.white),
                          );
                        }
                      },
                    ),
                    Expanded(
                      child: BuildStatColumn(
                        value: movieWatchCount,
                        label: loc.moviesWatched,
                      ),
                    ),
                    Expanded(
                      child: BuildStatColumn(
                        value: historyCount,
                        label: loc.history,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: CustomElevatedButton(
                      text: loc.editProfile,
                      onPressed: () async {
                        final state = context.read<ProfileCubit>().state;
                        if (state is ProfileLoaded && state.profile.data != null) {
                          final result = await Navigator.pushNamed(
                            context,
                            RouteManger.editProfile,
                            arguments: state.profile.data!,
                          );

                          if (result == true) {
                            fetchUserProfile();
                            loadAvatarIdFromPrefs();
                          }
                        }
                      },
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Padding(
                      padding: REdgeInsets.all(8.0),
                      child: CustomElevatedButton(
                        text: loc.exit,
                        onPressed: () => handleLogout(context),
                        backgroundColor: ColorManager.red,
                        foregroundColor: ColorManager.white,
                        icon: Icon(
                          Icons.exit_to_app,
                          color: ColorManager.white,
                          size: 24.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              ProfileTabsSwitcher(
                selectedIndex: selectedIndex,
                onTabSelected: (index) {
                  setState(() {
                    selectedIndex = index;
                  });
                },
              ),
              SizedBox(height: 20.h),
              Expanded(
                child: selectedIndex == 0 ? const WatchList() : const History(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

