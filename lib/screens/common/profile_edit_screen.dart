import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:pet_social_app/utils/extensions.dart';
import 'package:pet_social_app/providers/user_provider.dart';

class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  _ProfileEditScreenState createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  String _selectedGender = '男';
  DateTime _selectedDate = DateTime(1990, 1, 1);
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _bioController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _loadProfile() {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    setState(() {
      _usernameController.text = userProvider.userInfo['username'] ?? '宠物爱好者';
      _bioController.text = userProvider.userInfo['bio'] ?? '喜欢宠物，热爱生活';
      _phoneController.text = userProvider.userInfo['phone'] ?? '138****8888';
      _emailController.text = userProvider.userInfo['email'] ?? 'petlover@example.com';
      _selectedGender = userProvider.userInfo['gender'] ?? '男';
      String? dateStr = userProvider.userInfo['birthday'];
      if (dateStr != null) {
        _selectedDate = DateTime.parse(dateStr);
      }
    });
  }

  void _saveProfile() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      
      // 准备更新数据
      final updates = {
        'username': _usernameController.text,
        'bio': _bioController.text,
        'phone': _phoneController.text,
        'email': _emailController.text,
        'gender': _selectedGender,
        'birthday': _selectedDate.toIso8601String(),
      };
      
      // 保存个人资料
      await userProvider.updateUserInfo(updates);
      
      // 保存成功
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('个人资料更新成功')),
      );
      
      // 返回上一页
      Navigator.pop(context);
    } catch (e) {
      print('保存失败: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('保存失败，请稍后重试')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text('编辑个人资料'),
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: Icon(FontAwesomeIcons.arrowLeft.asIconData),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: _isLoading ? null : _saveProfile,
            child: _isLoading
                ? CircularProgressIndicator(color: Colors.white)
                : Text('保存', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 头像编辑
            Container(
              margin: const EdgeInsets.symmetric(vertical: 24),
              child: Column(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 60,
                        backgroundImage: NetworkImage('https://picsum.photos/200/200?random=1'),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Color(0xFFFF6B81),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Center(
                            child: Icon(FontAwesomeIcons.camera.asIconData, size: 16, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Text('点击更换头像', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                ],
              ),
            ),

            // 个人信息表单
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _buildTextField('用户名', _usernameController, '请输入用户名'),
                  SizedBox(height: 16),
                  _buildTextField('个人简介', _bioController, '请输入个人简介', maxLines: 3),
                  SizedBox(height: 16),
                  _buildTextField('手机号', _phoneController, '请输入手机号'),
                  SizedBox(height: 16),
                  _buildTextField('邮箱', _emailController, '请输入邮箱'),
                ],
              ),
            ),

            // 性别选择
            Container(
              margin: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('性别', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedGender = '男';
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              border: Border.all(color: _selectedGender == '男' ? Color(0xFFFF6B81) : Colors.grey.shade200),
                              borderRadius: BorderRadius.circular(8),
                              color: _selectedGender == '男' ? Color(0xFFFFF0F2) : Colors.white,
                            ),
                            child: Center(
                              child: Text('男', style: TextStyle(color: _selectedGender == '男' ? Color(0xFFFF6B81) : Color(0xFF666666), fontSize: 16)),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedGender = '女';
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              border: Border.all(color: _selectedGender == '女' ? Color(0xFFFF6B81) : Colors.grey.shade200),
                              borderRadius: BorderRadius.circular(8),
                              color: _selectedGender == '女' ? Color(0xFFFFF0F2) : Colors.white,
                            ),
                            child: Center(
                              child: Text('女', style: TextStyle(color: _selectedGender == '女' ? Color(0xFFFF6B81) : Color(0xFF666666), fontSize: 16)),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedGender = '保密';
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              border: Border.all(color: _selectedGender == '保密' ? Color(0xFFFF6B81) : Colors.grey.shade200),
                              borderRadius: BorderRadius.circular(8),
                              color: _selectedGender == '保密' ? Color(0xFFFFF0F2) : Colors.white,
                            ),
                            child: Center(
                              child: Text('保密', style: TextStyle(color: _selectedGender == '保密' ? Color(0xFFFF6B81) : Color(0xFF666666), fontSize: 16)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 生日选择
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('生日', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                  SizedBox(height: 12),
                  GestureDetector(
                    onTap: () async {
                      // 选择生日
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: _selectedDate,
                        firstDate: DateTime(1900),
                        lastDate: DateTime.now(),
                      );
                      if (pickedDate != null) {
                        setState(() {
                          _selectedDate = pickedDate;
                        });
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade200),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('${_selectedDate.year}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}', style: TextStyle(fontSize: 16, color: Color(0xFF333333))),
                          Icon(FontAwesomeIcons.calendar.asIconData, size: 16, color: Color(0xFF999999)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, String hintText, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade200),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            controller: controller,
            maxLines: maxLines,
            decoration: InputDecoration(
              hintText: hintText,
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        ),
      ],
    );
  }
}
