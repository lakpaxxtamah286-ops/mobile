import 'package:flutter/material.dart';
import 'package:mobileapp/model/user_model.dart';
import 'package:mobileapp/repository/user_repo.dart';

class UserViewModel extends ChangeNotifier{

  final UserRepo _userRepo;

  UserViewModel ({required UserRepo userRepo}) : _userRepo = userRepo;

  bool _loading = false;
  bool get laoding => _loading;

  setLoading(bool value){
    _loading = value;
    notifyListeners();
  }
  String? _error = "";
  String? get error => _error;

  setError(String? value){
    _error = value;
    notifyListeners();
  }

  List<UserModel> _allUsers= [];
  List<UserModel> get allUsers => _allUsers;

  UserModel? _users;
  UserModel? get users => _users;

  String? _userId = "";
  String? get userId => _userId;

  setUserId(String? value){
    _userId = value;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    setLoading(true);
    setError(null);
    try {
      final uid = await _userRepo.login(email, password);
      setUserId(uid);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> register(String email, String password) async {
    setLoading(true);
    setError(null);
    try {
      final uid = await _userRepo.register(email, password);
      setUserId(uid);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> forgetPassword(String email) async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.forgetPassword(email);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> signOut() async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.signOut();
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> addUser(String id, UserModel model) async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.addUser(id, model);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> deleteUser(String id) async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.deleteUser(id);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> updateUser(String id, UserModel model) async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.updateUser(id, model);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }
}