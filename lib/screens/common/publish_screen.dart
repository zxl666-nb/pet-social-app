import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:pet_social_app/services/location_service.dart';
import 'package:pet_social_app/services/firebase_service.dart';
import 'package:pet_social_app/providers/dynamic_provider.dart';
import 'package:pet_social_app/utils/colors.dart';

class PublishScreen extends StatefulWidget {
  const PublishScreen({super.key});

  @override
  _PublishScreenState createState() => _PublishScreenState();
}

class _PublishScreenState extends State<PublishScreen> {
  final TextEditingController _contentController = TextEditingController();
  final List<String> _selectedImages = [];
  final ImagePicker _picker = ImagePicker();
  String? _location;
  bool _isGettingLocation = false;

  @override
  void dispose() {
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _selectImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        // 在Web平台上，image.path可能不是一个有效的文件路径
        // 直接使用image.path，Image.network会自动处理Web平台的情况
        setState(() {
          _selectedImages.add(image.path);
        });
      }
    } catch (e) {
      print('选择图片失败: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('选择图片失败')),
      );
    }
  }

  Future<void> _getLocation() async {
    setState(() {
      _isGettingLocation = true;
    });
    
    try {
      final position = await LocationService.getCurrentLocation();
      if (position != null) {
        final address = await LocationService.getAddressFromLatLng(
          position.latitude,
          position.longitude,
        );
        setState(() {
          _location = address;
        });
      }
    } catch (e) {
      print('获取位置失败: $e');
    } finally {
      setState(() {
        _isGettingLocation = false;
      });
    }
  }

  void _publish() async {
    if (_contentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('请输入动态内容')),
      );
      return;
    }

    // 上传图片（如果有）
    String? imageUrl;
    if (_selectedImages.isNotEmpty) {
      try {
        // 在Web平台上，_selectedImages[0]可能是一个数据URL
        // 直接传递给uploadImage，它会返回模拟的图片URL
        imageUrl = await FirebaseService.uploadImage(_selectedImages[0], 'user_${DateTime.now().millisecondsSinceEpoch}');
      } catch (e) {
        print('上传图片失败: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('上传图片失败')),
        );
        return;
      }
    }

    // 创建新动态
    final newDynamic = {
      'id': '${DateTime.now().millisecondsSinceEpoch}',
      'avatar': 'https://picsum.photos/id/1027/200/200',
      'username': '宠物爱好者',
      'petType': '金毛',
      'petTypeColor': const Color(0xFFF5F5DC),
      'petTypeTextColor': const Color(0xFF8B4513),
      'content': _contentController.text,
      'images': imageUrl != null ? [imageUrl] : null,
      'location': _location,
      'likeCount': 0,
      'commentCount': 0,
      'isLiked': false,
      'isCollected': false,
    };

    // 添加到动态列表
    final dynamicProvider = Provider.of<DynamicProvider>(context, listen: false);
    await dynamicProvider.addDynamic(newDynamic);

    // 显示发布成功提示
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('发布成功')),
    );
    // 返回新动态给上一个页面
    Navigator.pop(context, newDynamic);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('发布动态'),
        actions: [
          TextButton(
            onPressed: _publish,
            child: Text('发布', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 用户信息
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage('assets/images/pet_avatar.png'),
                    radius: 24,
                  ),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('宠物爱好者', style: TextStyle(fontWeight: FontWeight.w500)),
                      Text('公开', style: TextStyle(fontSize: 12, color: AppColors.textTertiary)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 16),

              // 内容输入
              TextField(
                controller: _contentController,
                maxLines: 10,
                decoration: InputDecoration(
                  hintText: '分享你的宠物生活...',
                  border: InputBorder.none,
                ),
              ),
              SizedBox(height: 16),

              // 图片选择
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _selectedImages.length + 1,
                  itemBuilder: (context, index) {
                    if (index == _selectedImages.length) {
                      return GestureDetector(
                        onTap: _selectImage,
                        child: Container(
                          width: 100,
                          height: 100,
                          margin: EdgeInsets.only(right: 8),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.border),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Icon(Icons.add, color: AppColors.textTertiary),
                          ),
                        ),
                      );
                    }
                    return Container(
                      width: 100,
                      height: 100,
                      margin: EdgeInsets.only(right: 8),
                      child: Image.network(
                        _selectedImages[index],
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          // 如果Image.network失败，尝试使用File
                          try {
                            return Image.file(
                              File(_selectedImages[index]),
                              fit: BoxFit.cover,
                            );
                          } catch (e) {
                            return Container(
                              color: Colors.grey.shade200,
                              child: Center(
                                child: Icon(Icons.error, color: Colors.red),
                              ),
                            );
                          }
                        },
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 16),

              // 话题标签
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(Icons.topic, color: AppColors.textTertiary),
                    SizedBox(width: 8),
                    Text('添加话题', style: TextStyle(color: AppColors.textTertiary)),
                  ],
                ),
              ),
              SizedBox(height: 12),
              
              // 位置选择
              GestureDetector(
                onTap: _getLocation,
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.location_on, color: AppColors.textTertiary),
                      SizedBox(width: 8),
                      if (_isGettingLocation)
                        Text('正在获取位置...', style: TextStyle(color: AppColors.textTertiary)),
                      if (!_isGettingLocation && _location != null)
                        Text(_location!, style: TextStyle(color: AppColors.textPrimary)),
                      if (!_isGettingLocation && _location == null)
                        Text('添加位置', style: TextStyle(color: AppColors.textTertiary)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
