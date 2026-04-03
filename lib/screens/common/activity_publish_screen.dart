import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pet_social_app/services/location_service.dart';
import 'package:pet_social_app/services/firebase_service.dart';
import 'package:pet_social_app/utils/colors.dart';

class ActivityPublishScreen extends StatefulWidget {
  const ActivityPublishScreen({Key? key}) : super(key: key);

  @override
  _ActivityPublishScreenState createState() => _ActivityPublishScreenState();
}

class _ActivityPublishScreenState extends State<ActivityPublishScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _maxParticipantsController = TextEditingController();
  final List<String> _selectedImages = [];
  final ImagePicker _picker = ImagePicker();
  DateTime? _startDateTime;
  DateTime? _endDateTime;
  String _selectedCategory = '遛宠局';
  List<String> _categories = ['遛宠局', '领养日', '宠物比赛', '知识讲座'];
  bool _isGettingLocation = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _contactController.dispose();
    _maxParticipantsController.dispose();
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

  Future<void> _selectStartDateTime() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );
    if (pickedDate != null) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );
      if (pickedTime != null) {
        setState(() {
          _startDateTime = DateTime(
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

  Future<void> _selectEndDateTime() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _startDateTime ?? DateTime.now(),
      firstDate: _startDateTime ?? DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );
    if (pickedDate != null) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );
      if (pickedTime != null) {
        setState(() {
          _endDateTime = DateTime(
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
    if (_titleController.text.isEmpty ||
        _descriptionController.text.isEmpty ||
        _locationController.text.isEmpty ||
        _contactController.text.isEmpty ||
        _maxParticipantsController.text.isEmpty ||
        _startDateTime == null ||
        _endDateTime == null) {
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
          'activity_${DateTime.now().millisecondsSinceEpoch}',
        );
        if (imageUrl != null) {
          imageUrls.add(imageUrl);
        }
      } catch (e) {
        print('上传图片失败: $e');
      }
    }

    // 创建活动信息
    final activityData = {
      'id': '${DateTime.now().millisecondsSinceEpoch}',
      'title': _titleController.text,
      'description': _descriptionController.text,
      'location': _locationController.text,
      'contact': _contactController.text,
      'maxParticipants': int.parse(_maxParticipantsController.text),
      'currentParticipants': 0,
      'startDateTime': _startDateTime,
      'endDateTime': _endDateTime,
      'category': _selectedCategory,
      'images': imageUrls,
      'createdAt': DateTime.now(),
    };

    // 保存到Firebase
    try {
      await FirebaseService.createActivity(activityData);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('发布成功')),
      );
      Navigator.pop(context, activityData);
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
        title: Text('发起活动'),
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
              // 活动标题
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: '活动标题',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),

              // 活动分类
              Text('活动分类', style: TextStyle(fontWeight: FontWeight.w500)),
              SizedBox(height: 8),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: _categories.map((category) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: _selectedCategory == category
                            ? AppColors.primary
                            : AppColors.background,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _selectedCategory == category
                              ? AppColors.primary
                              : AppColors.border,
                        ),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          color: _selectedCategory == category
                              ? Colors.white
                              : AppColors.textPrimary,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: 16),

              // 活动描述
              TextField(
                controller: _descriptionController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: '活动描述',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),

              // 开始时间
              GestureDetector(
                onTap: _selectStartDateTime,
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(_startDateTime != null
                          ? '${_startDateTime!.year}-${_startDateTime!.month.toString().padLeft(2, '0')}-${_startDateTime!.day.toString().padLeft(2, '0')} ${_startDateTime!.hour.toString().padLeft(2, '0')}:${_startDateTime!.minute.toString().padLeft(2, '0')}'
                          : '选择开始时间'),
                      Icon(Icons.calendar_today),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),

              // 结束时间
              GestureDetector(
                onTap: _selectEndDateTime,
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(_endDateTime != null
                          ? '${_endDateTime!.year}-${_endDateTime!.month.toString().padLeft(2, '0')}-${_endDateTime!.day.toString().padLeft(2, '0')} ${_endDateTime!.hour.toString().padLeft(2, '0')}:${_endDateTime!.minute.toString().padLeft(2, '0')}'
                          : '选择结束时间'),
                      Icon(Icons.calendar_today),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),

              // 活动地点
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _locationController,
                      decoration: InputDecoration(
                        labelText: '活动地点',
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

              // 最大参与人数
              TextField(
                controller: _maxParticipantsController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: '最大参与人数',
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
