import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  static FirebaseFirestore? _firestore;

  static Future<void> initializeFirebase() async {
    try {
      // 为Web平台提供FirebaseOptions
      if (kIsWeb) {
        await Firebase.initializeApp(
          options: FirebaseOptions(
            apiKey: "AIzaSyC9z7bP4k4y0e8z7b3X7c6d8e9f0g1h2i",
            authDomain: "pet-social-app-12345.firebaseapp.com",
            projectId: "pet-social-app-12345",
            storageBucket: "pet-social-app-12345.appspot.com",
            messagingSenderId: "123456789012",
            appId: "1:123456789012:web:abcdef1234567890abcdef",
          ),
        );
      } else {
        // 移动平台会自动从配置文件读取
        await Firebase.initializeApp();
      }
      _firestore = FirebaseFirestore.instance;
      print('Firebase initialized successfully');
    } catch (e) {
      print('Firebase initialization failed: $e');
    }
  }

  // Firestore operations
  static FirebaseFirestore get firestore {
    if (_firestore == null) {
      throw Exception('Firebase not initialized');
    }
    return _firestore!;
  }

  // User operations
  static Future<DocumentSnapshot?> getUser(String userId) async {
    try {
      DocumentSnapshot userDoc = await firestore.collection('users').doc(userId).get();
      return userDoc;
    } catch (e) {
      print('Error getting user: $e');
      return null;
    }
  }

  static Future<void> createUser(Map<String, dynamic> userData) async {
    try {
      String userId = userData['id'] ?? DateTime.now().millisecondsSinceEpoch.toString();
      await firestore.collection('users').doc(userId).set(userData);
    } catch (e) {
      print('Error creating user: $e');
    }
  }

  static Future<void> updateUser(String userId, Map<String, dynamic> updates) async {
    try {
      await firestore.collection('users').doc(userId).update(updates);
    } catch (e) {
      print('Error updating user: $e');
    }
  }

  // Dynamic operations
  static Future<List<DocumentSnapshot>> getDynamics() async {
    try {
      QuerySnapshot querySnapshot = await firestore.collection('dynamics').orderBy('createdAt', descending: true).get();
      return querySnapshot.docs;
    } catch (e) {
      print('Error getting dynamics: $e');
      return [];
    }
  }

  static Future<void> createDynamic(Map<String, dynamic> dynamicData) async {
    try {
      String dynamicId = dynamicData['id'] ?? DateTime.now().millisecondsSinceEpoch.toString();
      dynamicData['createdAt'] = Timestamp.now();
      await firestore.collection('dynamics').doc(dynamicId).set(dynamicData);
    } catch (e) {
      print('Error creating dynamic: $e');
    }
  }

  static Future<void> updateDynamic(String dynamicId, Map<String, dynamic> updates) async {
    try {
      await firestore.collection('dynamics').doc(dynamicId).update(updates);
    } catch (e) {
      print('Error updating dynamic: $e');
    }
  }

  // Image upload - 使用模拟实现
  static Future<String?> uploadImage(dynamic imageFile, String userId) async {
    try {
      print('Uploading image: returning mock image URL');
      // 返回模拟图片URL
      return 'https://picsum.photos/800/600?random=${DateTime.now().millisecondsSinceEpoch}';
    } catch (e) {
      print('Error uploading image: $e');
      // 返回模拟图片URL作为 fallback
      return 'https://picsum.photos/800/600?random=${DateTime.now().millisecondsSinceEpoch}';
    }
  }

  // Address operations
  static Future<List<DocumentSnapshot>> getAddresses(String userId) async {
    try {
      QuerySnapshot querySnapshot = await firestore.collection('users').doc(userId).collection('addresses').get();
      return querySnapshot.docs;
    } catch (e) {
      print('Error getting addresses: $e');
      return [];
    }
  }

  static Future<void> addAddress(String userId, Map<String, dynamic> addressData) async {
    try {
      String addressId = addressData['id'] ?? DateTime.now().millisecondsSinceEpoch.toString();
      await firestore.collection('users').doc(userId).collection('addresses').doc(addressId).set(addressData);
    } catch (e) {
      print('Error adding address: $e');
    }
  }

  static Future<void> updateAddress(String userId, String addressId, Map<String, dynamic> updates) async {
    try {
      await firestore.collection('users').doc(userId).collection('addresses').doc(addressId).update(updates);
    } catch (e) {
      print('Error updating address: $e');
    }
  }

  static Future<void> deleteAddress(String userId, String addressId) async {
    try {
      await firestore.collection('users').doc(userId).collection('addresses').doc(addressId).delete();
    } catch (e) {
      print('Error deleting address: $e');
    }
  }

  // Chat operations
  static Future<List<DocumentSnapshot>> getMessages(String chatId) async {
    try {
      QuerySnapshot querySnapshot = await firestore.collection('chats').doc(chatId).collection('messages').orderBy('timestamp').get();
      return querySnapshot.docs;
    } catch (e) {
      print('Error getting messages: $e');
      return [];
    }
  }

  static Future<void> sendMessage(String chatId, Map<String, dynamic> messageData) async {
    try {
      messageData['timestamp'] = Timestamp.now();
      await firestore.collection('chats').doc(chatId).collection('messages').add(messageData);
    } catch (e) {
      print('Error sending message: $e');
    }
  }

  static Future<String> createChat(String userId1, String userId2) async {
    try {
      // 创建聊天ID，确保唯一性
      String chatId = userId1.compareTo(userId2) < 0 ? '$userId1-$userId2' : '$userId2-$userId1';
      
      // 检查聊天是否已存在
      DocumentSnapshot chatDoc = await firestore.collection('chats').doc(chatId).get();
      if (!chatDoc.exists) {
        // 创建新聊天
        await firestore.collection('chats').doc(chatId).set({
          'participants': [userId1, userId2],
          'createdAt': Timestamp.now(),
        });
      }
      
      return chatId;
    } catch (e) {
      print('Error creating chat: $e');
      return '';
    }
  }

  // Follow operations
  static Future<void> followUser(String currentUserId, String targetUserId) async {
    try {
      // 添加关注关系
      await firestore.collection('users').doc(currentUserId).collection('following').doc(targetUserId).set({
        'followedAt': Timestamp.now(),
      });
      
      // 添加粉丝关系
      await firestore.collection('users').doc(targetUserId).collection('followers').doc(currentUserId).set({
        'followedAt': Timestamp.now(),
      });
    } catch (e) {
      print('Error following user: $e');
    }
  }

  static Future<void> unfollowUser(String currentUserId, String targetUserId) async {
    try {
      // 移除关注关系
      await firestore.collection('users').doc(currentUserId).collection('following').doc(targetUserId).delete();
      
      // 移除粉丝关系
      await firestore.collection('users').doc(targetUserId).collection('followers').doc(currentUserId).delete();
    } catch (e) {
      print('Error unfollowing user: $e');
    }
  }

  static Future<bool> isFollowing(String currentUserId, String targetUserId) async {
    try {
      DocumentSnapshot followDoc = await firestore.collection('users').doc(currentUserId).collection('following').doc(targetUserId).get();
      return followDoc.exists;
    } catch (e) {
      print('Error checking follow status: $e');
      return false;
    }
  }

  static Future<int> getFollowingCount(String userId) async {
    try {
      QuerySnapshot querySnapshot = await firestore.collection('users').doc(userId).collection('following').get();
      return querySnapshot.docs.length;
    } catch (e) {
      print('Error getting following count: $e');
      return 0;
    }
  }

  static Future<int> getFollowersCount(String userId) async {
    try {
      QuerySnapshot querySnapshot = await firestore.collection('users').doc(userId).collection('followers').get();
      return querySnapshot.docs.length;
    } catch (e) {
      print('Error getting followers count: $e');
      return 0;
    }
  }

  static Future<List<DocumentSnapshot>> getFollowingList(String userId) async {
    try {
      QuerySnapshot querySnapshot = await firestore.collection('users').doc(userId).collection('following').get();
      return querySnapshot.docs;
    } catch (e) {
      print('Error getting following list: $e');
      return [];
    }
  }

  static Future<List<DocumentSnapshot>> getFollowersList(String userId) async {
    try {
      QuerySnapshot querySnapshot = await firestore.collection('users').doc(userId).collection('followers').get();
      return querySnapshot.docs;
    } catch (e) {
      print('Error getting followers list: $e');
      return [];
    }
  }

  // Comment operations
  static Future<List<DocumentSnapshot>> getComments(String dynamicId) async {
    try {
      QuerySnapshot querySnapshot = await firestore.collection('dynamics').doc(dynamicId).collection('comments').orderBy('createdAt', descending: true).get();
      return querySnapshot.docs;
    } catch (e) {
      print('Error getting comments: $e');
      return [];
    }
  }

  static Future<void> addComment(String dynamicId, Map<String, dynamic> commentData) async {
    try {
      commentData['createdAt'] = Timestamp.now();
      await firestore.collection('dynamics').doc(dynamicId).collection('comments').add(commentData);
    } catch (e) {
      print('Error adding comment: $e');
    }
  }

  static Future<void> likeComment(String dynamicId, String commentId, String userId) async {
    try {
      await firestore.collection('dynamics').doc(dynamicId).collection('comments').doc(commentId).collection('likes').doc(userId).set({
        'likedAt': Timestamp.now(),
      });
    } catch (e) {
      print('Error liking comment: $e');
    }
  }

  static Future<void> unlikeComment(String dynamicId, String commentId, String userId) async {
    try {
      await firestore.collection('dynamics').doc(dynamicId).collection('comments').doc(commentId).collection('likes').doc(userId).delete();
    } catch (e) {
      print('Error unliking comment: $e');
    }
  }

  static Future<bool> isCommentLiked(String dynamicId, String commentId, String userId) async {
    try {
      DocumentSnapshot likeDoc = await firestore.collection('dynamics').doc(dynamicId).collection('comments').doc(commentId).collection('likes').doc(userId).get();
      return likeDoc.exists;
    } catch (e) {
      print('Error checking comment like status: $e');
      return false;
    }
  }

  static Future<int> getCommentLikeCount(String dynamicId, String commentId) async {
    try {
      QuerySnapshot querySnapshot = await firestore.collection('dynamics').doc(dynamicId).collection('comments').doc(commentId).collection('likes').get();
      return querySnapshot.docs.length;
    } catch (e) {
      print('Error getting comment like count: $e');
      return 0;
    }
  }

  // Cloud pet operations
  static Future<List<DocumentSnapshot>> getCloudPets(String userId) async {
    try {
      QuerySnapshot querySnapshot = await firestore.collection('users').doc(userId).collection('cloud_pets').get();
      return querySnapshot.docs;
    } catch (e) {
      print('Error getting cloud pets: $e');
      return [];
    }
  }

  static Future<void> addCloudPet(String userId, Map<String, dynamic> petData) async {
    try {
      String petId = petData['id'] ?? DateTime.now().millisecondsSinceEpoch.toString();
      await firestore.collection('users').doc(userId).collection('cloud_pets').doc(petId).set(petData);
    } catch (e) {
      print('Error adding cloud pet: $e');
    }
  }

  static Future<void> updateCloudPet(String userId, String petId, Map<String, dynamic> updates) async {
    try {
      await firestore.collection('users').doc(userId).collection('cloud_pets').doc(petId).update(updates);
    } catch (e) {
      print('Error updating cloud pet: $e');
    }
  }

  static Future<void> deleteCloudPet(String userId, String petId) async {
    try {
      await firestore.collection('users').doc(userId).collection('cloud_pets').doc(petId).delete();
    } catch (e) {
      print('Error deleting cloud pet: $e');
    }
  }

  // Background settings operations
  static Future<void> saveAppBackground(String userId, String? imageUrl) async {
    try {
      await firestore.collection('users').doc(userId).update({
        'appBackgroundImage': imageUrl,
      });
    } catch (e) {
      print('Error saving app background: $e');
    }
  }

  static Future<void> saveChatBackground(String userId, String chatId, String? imageUrl) async {
    try {
      await firestore.collection('users').doc(userId).collection('chat_backgrounds').doc(chatId).set({
        'imageUrl': imageUrl,
        'updatedAt': Timestamp.now(),
      });
    } catch (e) {
      print('Error saving chat background: $e');
    }
  }

  static Future<String?> getAppBackground(String userId) async {
    try {
      DocumentSnapshot userDoc = await firestore.collection('users').doc(userId).get();
      if (userDoc.exists) {
        final data = userDoc.data() as Map<String, dynamic>?;
        return data?['appBackgroundImage'];
      }
      return null;
    } catch (e) {
      print('Error getting app background: $e');
      return null;
    }
  }

  static Future<String?> getChatBackground(String userId, String chatId) async {
    try {
      DocumentSnapshot backgroundDoc = await firestore.collection('users').doc(userId).collection('chat_backgrounds').doc(chatId).get();
      if (backgroundDoc.exists) {
        final data = backgroundDoc.data() as Map<String, dynamic>?;
        return data?['imageUrl'];
      }
      return null;
    } catch (e) {
      print('Error getting chat background: $e');
      return null;
    }
  }

  // Activity operations
  static Future<List<DocumentSnapshot>> getActivities() async {
    try {
      QuerySnapshot querySnapshot = await firestore.collection('activities').orderBy('startDateTime').get();
      return querySnapshot.docs;
    } catch (e) {
      print('Error getting activities: $e');
      return [];
    }
  }

  static Future<void> createActivity(Map<String, dynamic> activityData) async {
    try {
      String activityId = activityData['id'] ?? DateTime.now().millisecondsSinceEpoch.toString();
      activityData['createdAt'] = Timestamp.now();
      await firestore.collection('activities').doc(activityId).set(activityData);
    } catch (e) {
      print('Error creating activity: $e');
    }
  }

  static Future<void> updateActivity(String activityId, Map<String, dynamic> updates) async {
    try {
      await firestore.collection('activities').doc(activityId).update(updates);
    } catch (e) {
      print('Error updating activity: $e');
    }
  }

  // Lost pet operations
  static Future<List<DocumentSnapshot>> getLostPets() async {
    try {
      QuerySnapshot querySnapshot = await firestore.collection('lost_pets').orderBy('createdAt', descending: true).get();
      return querySnapshot.docs;
    } catch (e) {
      print('Error getting lost pets: $e');
      return [];
    }
  }

  static Future<void> createLostPet(Map<String, dynamic> lostPetData) async {
    try {
      String lostPetId = lostPetData['id'] ?? DateTime.now().millisecondsSinceEpoch.toString();
      lostPetData['createdAt'] = Timestamp.now();
      await firestore.collection('lost_pets').doc(lostPetId).set(lostPetData);
    } catch (e) {
      print('Error creating lost pet: $e');
    }
  }

  static Future<void> updateLostPet(String lostPetId, Map<String, dynamic> updates) async {
    try {
      await firestore.collection('lost_pets').doc(lostPetId).update(updates);
    } catch (e) {
      print('Error updating lost pet: $e');
    }
  }
}



