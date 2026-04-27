import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../config/api_config.dart';
import '../models/models.dart';
import 'api_service.dart';

class AuthService {
  static AuthService? _instance;
  static AuthService get instance => _instance ??= AuthService._();
  AuthService._();

  final _api = ApiService.instance;

  Future<void> _saveSession(String token, UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
    await prefs.setString('user_data', jsonEncode({
      'id': user.id, 'name': user.name, 'email': user.email,
      'phone': user.phone, 'role': user.role, 'profile_image': user.profileImage,
    }));
  }

  Future<UserModel?> getSavedUser() async {
    final prefs = await SharedPreferences.getInstance();
    final json  = prefs.getString('user_data');
    if (json == null) return null;
    return UserModel.fromJson(jsonDecode(json));
  }

  Future<String?> getSavedToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  Future<Map<String, dynamic>> registerClient({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    return await _api.post(ApiConfig.registerClient, {
      'name': name, 'email': email, 'phone': phone, 'password': password,
    });
  }

  Future<Map<String, dynamic>> registerTechnician({
    required String name,
    required String email,
    required String password,
    required String specialty,
    required int yearsExperience,
    File? certFile,
  }) async {
    return await _api.postMultipart(
      ApiConfig.registerTechnician,
      {
        'name': name, 'email': email, 'password': password,
        'specialty': specialty, 'years_experience': yearsExperience.toString(),
      },
      file: certFile,
      fieldName: 'certification',
    );
  }

  Future<Map<String, dynamic>> verifyOtp(String email, String code) async {
    final res = await _api.post(ApiConfig.verifyOtp, {'email': email, 'code': code});
    if (res['success'] == true && res['token'] != null) {
      final me = await _api.get(ApiConfig.me);
      final user = UserModel.fromJson(me['user']);
      await _saveSession(res['token'], user);
    }
    return res;
  }

  Future<Map<String, dynamic>> resendOtp(String email) async =>
      await _api.post(ApiConfig.resendOtp, {'email': email});

  Future<UserModel> login(String email, String password, String role) async {
    final res = await _api.post(ApiConfig.login, {
      'email': email, 'password': password, 'role': role,
    });
    final user = UserModel.fromJson(res['user']);
    await _saveSession(res['token'], user);
    return user;
  }

  Future<Map<String, dynamic>> forgotPassword(String email) async =>
      await _api.post(ApiConfig.forgotPassword, {'email': email});

  Future<Map<String, dynamic>> resetPassword(String email, String code, String newPassword) async =>
      await _api.post(ApiConfig.resetPassword, {
        'email': email, 'code': code, 'new_password': newPassword,
      });

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    await prefs.remove('user_data');
  }
}
