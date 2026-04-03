import 'package:flutter/material.dart';
import '../services/firebase_service.dart';

class CloudPetProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _cloudPets = [];
  bool _isLoading = false;

  List<Map<String, dynamic>> get cloudPets => _cloudPets;
  bool get isLoading => _isLoading;

  Future<void> loadCloudPets(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final petDocs = await FirebaseService.getCloudPets(userId);
      _cloudPets = petDocs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        return data;
      }).toList();
    } catch (e) {
      print('Load cloud pets failed: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addCloudPet(String userId, Map<String, dynamic> petData) async {
    _isLoading = true;
    notifyListeners();

    try {
      await FirebaseService.addCloudPet(userId, petData);
      _cloudPets.add(petData);
    } catch (e) {
      print('Add cloud pet failed: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteCloudPet(String userId, String petId) async {
    _isLoading = true;
    notifyListeners();

    try {
      await FirebaseService.deleteCloudPet(userId, petId);
      _cloudPets.removeWhere((pet) => pet['id'] == petId);
    } catch (e) {
      print('Delete cloud pet failed: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> feedCloudPet(String userId, String petId) async {
    try {
      // 更新宠物状态
      int index = _cloudPets.indexWhere((pet) => pet['id'] == petId);
      if (index != -1) {
        _cloudPets[index]['lastFeed'] = '刚刚';
        _cloudPets[index]['status'] = '健康';
        await FirebaseService.updateCloudPet(userId, petId, {
          'lastFeed': '刚刚',
          'status': '健康',
        });
        notifyListeners();
      }
    } catch (e) {
      print('Feed cloud pet failed: $e');
    }
  }
}
