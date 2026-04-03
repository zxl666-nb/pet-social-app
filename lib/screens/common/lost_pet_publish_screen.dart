import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:pet_social_app/services/location_service.dart';
import 'package:pet_social_app/services/firebase_service.dart';
import 'package:pet_social_app/utils/colors.dart';

class LostPetPublishScreen extends StatefulWidget {
  const LostPetPublishScreen({Key? key}) : super(key: key);

  @override
  _LostPetPublishScreenState createState() => _LostPetPublishScreenState();
}

class _LostPetPublishScreenState extends State<LostPetPublishScreen> {
  final TextEditingController _petNameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final List<String> _selectedImages = [];
  final ImagePicker _picker = ImagePicker();
  DateTime? _lostDateTime;
  bool _isGettingLocation = false;

  @override
  void dispose() {
    _petNameController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  Future<void> _selectImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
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
            _locationController.text = address ?? '';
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

  Future<void> _selectDateTime() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );
      if (pickedTime != null) {
        setState(() {
          _lostDateTime = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
        });
      }
    }
  }

  void _publish() async {
    if (_petNameController.text.isEmpty ||
        _descriptionController.text.isEmpty ||
        _locationController.text.isEmpty ||
        _contactController.text.isEmpty ||
        _lostDateTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('请填写完整信息')),
      );
      return;
    }

    // 上传图片（如果有）
    List<String> imageUrls = [];
    for (String imagePath in _selectedImages) {
      try {
        String? imageUrl = await FirebaseService.uploadImage(
          imagePath,
          'lost_pet_${DateTime.now().millisecondsSinceEpoch}',
        );
        if (imageUrl != null) {
          imageUrls.add(imageUrl);
        }
      } catch (e) {
        print('上传图片失败: $e');
      }
    }

    // 创建寻宠信息
    final lostPetData = {
      'id': '${DateTime.now().millisecondsSinceEpoch}',
      'petName': _petNameController.text,
      'description': _descriptionController.text,
      'location': _locationController.text,
      'contact': _contactController.text,
      'lostDateTime': _lostDateTime,
      'images': imageUrls,
      'createdAt': DateTime.now(),
    };

    // 保存到Firebase
    try {
      await FirebaseService.createLostPet(lostPetData);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('发布成功')),
      );
      Navigator.pop(context, lostPetData);
    } catch (e) {
      print('发布失败: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('发布失败，请重试')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('发布寻宠启事'),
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
              // 宠物名称
              TextField(
                controller: _petNameController,
                decoration: InputDecoration(
                  labelText: '宠物名称',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),

              // 详细描述
              TextField(
                controller: _descriptionController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: '详细描述（特征、性格等）',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),

              // 丢失时间
              GestureDetector(
                onTap: _selectDateTime,
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(_lostDateTime != null
                          ? '${_lostDateTime!.year}-${_lostDateTime!.month.toString().padLeft(2, '0')}-${_lostDateTime!.day.toString().padLeft(2, '0')} ${_lostDateTime!.hour.toString().padLeft(2, '0')}:${_lostDateTime!.minute.toString().padLeft(2, '0')}'
                          : '选择丢失时间'),
                      Icon(Icons.calendar_today),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),

              // 丢失地点
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _locationController,
                      decoration: InputDecoration(
                        labelText: '丢失地点',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  GestureDetector(
                    onTap: _getLocation,
                    child: Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: _isGettingLocation
                          ? CircularProgressIndicator()
                          : Icon(Icons.location_on),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),

              // 联系方式
              TextField(
                controller: _contactController,
                decoration: InputDecoration(
                  labelText: '联系方式',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),

              // 图片选择
              Text('添加图片', style: TextStyle(fontWeight: FontWeight.w500)),
              SizedBox(height: 8),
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
              SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
