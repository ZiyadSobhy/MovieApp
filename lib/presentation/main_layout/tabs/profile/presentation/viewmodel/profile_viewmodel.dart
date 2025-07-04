import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/model/ResposoneFetch.dart';
import '../../domain/usecases/profile_usecase.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileUseCase profileUseCase;

  ProfileCubit(this.profileUseCase) : super(ProfileInitial());

  Future<void> fetchProfile(String token) async {
    emit(ProfileLoading());
    try {
      final profile = await profileUseCase.getProfile(token);
      emit(ProfileLoaded(profile));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  Future<void> updateProfile({
    required String token,
    String? name,
    String? email,
    String? phone,
    int? avaterId,
  }) async {
    emit(ProfileLoading());
    try {
      final message = await profileUseCase.updateProfile(
        token: token,
        name: name,
        email: email,
        phone: phone,
        avaterId: avaterId,
      );
      emit(ProfileUpdateSuccess(message));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }


  Future<void> deleteProfile(String token) async {
    emit(ProfileLoading());
    try {
      final message = await profileUseCase.deleteProfile(token: token);
      emit(ProfileDeleteSuccess(message));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }
}


class ProfileUpdateSuccess extends ProfileState {
  final String message;

  ProfileUpdateSuccess(this.message);
}

abstract class ProfileState {}
class ProfileDeleteSuccess extends ProfileState {
  final String message;

  ProfileDeleteSuccess(this.message);
}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final ResposoneFetch profile;

  ProfileLoaded(this.profile);
}

class ProfileError extends ProfileState {
  final String message;

  ProfileError(this.message);
}
