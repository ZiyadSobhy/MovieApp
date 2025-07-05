import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/extension/text_ex.dart';
import 'package:movie_app/core/resources/assets_manger/assets_manger.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/resources/constant_manager/constant_manager.dart';
import 'package:movie_app/core/routes/route_manger.dart';
import 'package:movie_app/core/widgets/custom_elevated_button.dart';
import 'package:movie_app/core/widgets/custom_text_button.dart';
import 'package:movie_app/core/widgets/custom_text_formed_field.dart';
import 'package:movie_app/presentation/authentication/data/data_sources/local/auth_shard_prefs_data_source.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/data/model/ResposoneFetch.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/presentation/viewmodel/profile_viewmodel.dart';
import 'package:movie_app/provider/config_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EditProfile extends StatefulWidget {
  final Data userData;

  const EditProfile({super.key, required this.userData});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  late TextEditingController _nameController;
  late TextEditingController _phoneController;

  List<String> avatar = [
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

  int selectedAvatarIndex = 0;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.userData.name ?? '');
    _phoneController = TextEditingController(text: widget.userData.phone ?? '');
    selectedAvatarIndex = (widget.userData.avaterId ?? 1) - 1;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: ColorManager.black,
      appBar: AppBar(
        title: Text(loc.pick_avatar),
        backgroundColor: ColorManager.black,
        foregroundColor: ColorManager.yellow,
        titleTextStyle: GoogleFonts.roboto(
          fontSize: 16.sp,
          fontWeight: FontWeight.w700,
          color: ColorManager.yellow,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: ColorManager.yellow,
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
      ),
      body: BlocListener<ProfileCubit, ProfileState>(
        listener: (context, state) async {
          if (state is ProfileUpdateSuccess) {
            Fluttertoast.showToast(
              msg: state.message,
              backgroundColor: Colors.green,
              textColor: Colors.white,
            );
            Navigator.pop(context, true);
          } else if (state is ProfileDeleteSuccess) {
            Fluttertoast.showToast(
              msg: state.message,
              backgroundColor: Colors.green,
              textColor: Colors.white,
            );
            Navigator.pushNamedAndRemoveUntil(
              context,
              RouteManger.signIn,
                  (route) => false,
            );
          } else if (state is ProfileError) {
            Fluttertoast.showToast(
              msg: state.message,
              backgroundColor: Colors.red,
              textColor: Colors.white,
            );
          }
        },
        child: SafeArea(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery
                    .of(context)
                    .size
                    .height,
              ),
              child: Padding(
                padding: REdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: InkWell(
                        onTap: () => _showImagePickerDialog(context),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(75.r),
                          child: Image.asset(
                            avatar[selectedAvatarIndex],
                            width: 150.w,
                            height: 150.h,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    CustomTextFormedField(
                      controller: _nameController,
                      hintText: loc.enter_name,
                      obscureText: false,
                      prefixIcon: Icons.person,
                    ),
                    SizedBox(height: 20.h),
                    CustomTextFormedField(
                      controller: _phoneController,
                      hintText: loc.enter_phone,
                      obscureText: false,
                      prefixIcon: Icons.phone,
                    ),
                    SizedBox(height: 20.h),

                    /// Reset Password
                    CustomTextButton(
                      color: ColorManager.white,
                      text: loc.reset_password,
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                          context,
                          RouteManger.resetPassword,
                        );
                      },
                    ),

                    SizedBox(height: 20.h),

                    /// Language Switch
                    Center(
                      child: Consumer<ConfigProvider>(
                        builder: (context, configProvider, _) {
                          return AnimatedToggleSwitch<String>.rolling(
                            animationCurve: Curves.easeInOut,
                            style: ToggleStyle(
                              backgroundColor: Colors.transparent,
                              borderColor: ColorManager.yellow,
                              indicatorColor: ColorManager.yellow,
                            ),
                            current: configProvider.currentLanguage,
                            values: const ['en', 'ar'],
                            iconOpacity: 0.6,
                            borderWidth: 1.0,
                            height: 40,
                            iconList: [
                              Image.asset(AssetsManger.en),
                              Image.asset(AssetsManger.ar),
                            ],
                            onChanged: (value) {
                              configProvider.changeLanguageApp(value);
                            },
                          );
                        },
                      ),
                    ),

                    SizedBox(height: 40.h),

                    /// Delete Account
                    CustomElevatedButton(
                      text: loc.delete_account,
                      backgroundColor: ColorManager.red,
                      foregroundColor: ColorManager.white,
                      onPressed: () async {
                        final token = await AuthShardPrefsDataSource()
                            .getToken();
                        if (!mounted) return;

                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (ctx) =>
                              AlertDialog(
                                backgroundColor: ColorManager.grey,
                                title: Text(loc.confirm, style: const TextStyle(
                                    color: Colors.white)),
                                content: Text(loc.delete_confirm,
                                    style: const TextStyle(
                                        color: Colors.white)),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.of(ctx).pop(false),
                                    child: Text(loc.cancel,
                                        style: const TextStyle(
                                            color: ColorManager.yellow)),
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.of(ctx).pop(true),
                                    child: Text(loc.delete,
                                        style: const TextStyle(
                                            color: Colors.red)),
                                  ),
                                ],
                              ),
                        );

                        if (confirm == true) {
                          context.read<ProfileCubit>().deleteProfile(token);
                        }
                      },
                    ),

                    SizedBox(height: 20.h),

                    /// Update Button
                    CustomElevatedButton(
                      text: loc.update,
                      onPressed: () async {
                        final name = _nameController.text.trim();
                        final phone = _phoneController.text.trim();
                        final avatarId = selectedAvatarIndex + 1;

                        if (name.isEmpty) {
                          Fluttertoast.showToast(
                            msg: loc.please_enter_name,
                            backgroundColor: Colors.red,
                            textColor: Colors.white,
                          );
                          return;
                        }

                        if (!phone.isValidEgyptianPhone) {
                          Fluttertoast.showToast(
                            msg: loc.invalid_egyptian_phone,
                            backgroundColor: Colors.red,
                            textColor: Colors.white,
                          );
                          return;
                        }

                        final token = await AuthShardPrefsDataSource()
                            .getToken();
                        context.read<ProfileCubit>().updateProfile(
                          token: token,
                          name: name,
                          phone: phone,
                          avaterId: avatarId,
                        );

                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setInt('avatar_id', avatarId);
                        ConstantManager.avatarId = avatarId;
                      },
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showImagePickerDialog(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              color: ColorManager.black,
              padding: EdgeInsets.all(16.w),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 16.w,
                  mainAxisSpacing: 16.h,
                ),
                itemCount: avatar.length,
                itemBuilder: (context, index) {
                  final isSelected = selectedAvatarIndex == index;
                  return InkWell(
                    onTap: () {
                      setState(() => selectedAvatarIndex = index);
                      setModalState(() {});
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected ? ColorManager.yellow : Colors.transparent,
                        border: Border.all(
                            color: ColorManager.yellow, width: 2.w),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Image.asset(avatar[index], fit: BoxFit.cover),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
