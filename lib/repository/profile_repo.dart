import 'package:bloc_learn/api_services/profile_service.dart';
import 'package:bloc_learn/model/profile/profile.dart';

class ProfileRepo {
  final ProfileApiService authService;

  ProfileRepo(this.authService);

  Future<ProfileData> fetchUserProfile(int id) async {
    final jsonData = await authService.getProfile(id);
    return ProfileData.fromJson(jsonData);
  }
}
