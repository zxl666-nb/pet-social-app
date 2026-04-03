import 'package:flutter/material.dart';
import 'package:pet_social_app/services/firebase_service.dart';

class AddressProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _addresses = [];
  bool _isLoading = false;

  List<Map<String, dynamic>> get addresses => _addresses;
  bool get isLoading => _isLoading;

  Future<void> loadAddresses(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final addressDocs = await FirebaseService.getAddresses(userId);
      _addresses = addressDocs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        return data;
      }).toList();
    } catch (e) {
      print('Load addresses failed: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addAddress(String userId, Map<String, dynamic> addressData) async {
    _isLoading = true;
    notifyListeners();

    try {
      await FirebaseService.addAddress(userId, addressData);
      _addresses.add(addressData);
    } catch (e) {
      print('Add address failed: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateAddress(String userId, String addressId, Map<String, dynamic> updates) async {
    try {
      await FirebaseService.updateAddress(userId, addressId, updates);
      int index = _addresses.indexWhere((address) => address['id'] == addressId);
      if (index != -1) {
        _addresses[index].addAll(updates);
        notifyListeners();
      }
    } catch (e) {
      print('Update address failed: $e');
    }
  }

  Future<void> deleteAddress(String userId, String addressId) async {
    _isLoading = true;
    notifyListeners();

    try {
      await FirebaseService.deleteAddress(userId, addressId);
      _addresses.removeWhere((address) => address['id'] == addressId);
    } catch (e) {
      print('Delete address failed: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
