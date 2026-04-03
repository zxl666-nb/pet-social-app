import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/services/api_service.dart';
import 'package:pet_social_app/utils/colors.dart';
import 'package:pet_social_app/utils/extensions.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  bool _isLoading = false;
  bool _agreeToTerms = false;
  String? _error;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  bool _validateInput() {
    // 账号验证
    if (_usernameController.text.isEmpty) {
      _error = '请输入账号';
      return false;
    }
    if (_usernameController.text.length < 6 || _usernameController.text.length > 16) {
      _error = '账号长度需6-16位';
      return false;
    }
    if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(_usernameController.text)) {
      _error = '账号只能包含字母、数字和下划线';
      return false;
    }
    
    // 密码验证
    if (_passwordController.text.isEmpty) {
      _error = '请输入密码';
      return false;
    }
    if (_passwordController.text.length < 8 || _passwordController.text.length > 16) {
      _error = '密码长度需8-16位';
      return false;
    }
    if (!RegExp(r'^(?=.*[A-Za-z])(?=.*\d).+$').hasMatch(_passwordController.text)) {
      _error = '密码需包含字母和数字';
      return false;
    }
    
    // 确认密码验证
    if (_passwordController.text != _confirmPasswordController.text) {
      _error = '两次输入的密码不一致';
      return false;
    }
    
    // 协议验证
    if (!_agreeToTerms) {
      _error = '请阅读并同意用户协议和隐私政策';
      return false;
    }
    
    _error = null;
    return true;
  }

  void _register() async {
    if (!_validateInput()) {
      setState(() {});
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await ApiService.register(
        _usernameController.text,
        _passwordController.text,
      );
      
      if (response.data['code'] == 200) {
        // 注册成功，提示并跳回登录页面
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('注册成功')),
        );
        
        // 1秒后自动跳回登录页
        Future.delayed(Duration(seconds: 1), () {
          Navigator.pushReplacementNamed(
            context, 
            '/login',
            arguments: {
              'preFillUsername': _usernameController.text
            }
          );
        });
      } else {
        // 注册失败，提示账户已存在
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('账户已存在')),
        );
      }
    } catch (e) {
      print('注册失败: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('注册失败，请检查网络连接')),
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
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('注册账号'),
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: Icon(FontAwesomeIcons.arrowLeft.asIconData),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 60),
                // 应用Logo
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: AppColors.primary,
                  ),
                  child: Center(
                    child: Icon(Icons.pets, size: 60, color: Colors.white),
                  ),
                ),
                SizedBox(height: 40),
                
                // 标题
                Text('宠物社交', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                Text('创建新账号', style: TextStyle(fontSize: 16, color: AppColors.textSecondary)),
                SizedBox(height: 40),

                // 账号输入
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(10),
                        blurRadius: 2,
                        offset: Offset(0, 1),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      hintText: '请输入账号',
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    ),
                  ),
                ),
                SizedBox(height: 16),

                // 密码输入
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(10),
                        blurRadius: 2,
                        offset: Offset(0, 1),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: '请设置密码',
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    ),
                  ),
                ),
                SizedBox(height: 16),

                // 确认密码输入
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(10),
                        blurRadius: 2,
                        offset: Offset(0, 1),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _confirmPasswordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: '请确认密码',
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    ),
                  ),
                ),
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8, left: 8),
                    child: Text(_error!, style: TextStyle(color: Colors.red, fontSize: 12)),
                  ),
                SizedBox(height: 24),

                // 注册按钮
                GestureDetector(
                  onTap: _register,
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Center(
                      child: _isLoading
                          ? CircularProgressIndicator(color: Colors.white)
                          : Text('注册', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
                    ),
                  ),
                ),
                SizedBox(height: 24),

                // 用户协议
                Row(
                  children: [
                    Checkbox(
                      value: _agreeToTerms,
                      onChanged: (value) {
                        setState(() {
                          _agreeToTerms = value ?? false;
                        });
                      },
                      activeColor: AppColors.primary,
                    ),
                    Expanded(
                      child: Text(
                        '注册即表示您同意《用户协议》和《隐私政策》',
                        style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40),

                // 登录
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('已有账号？', style: TextStyle(color: AppColors.textSecondary)),
                    SizedBox(width: 4),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/login');
                      },
                      child: Text('立即登录', style: TextStyle(color: AppColors.primary)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}