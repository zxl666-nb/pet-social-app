import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart' as provider;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pet_social_app/providers/user_provider.dart';
import 'package:pet_social_app/utils/colors.dart';
import 'package:pet_social_app/utils/extensions.dart';

class LoginScreen extends StatefulWidget {
  final String? returnRoute; // 登录成功后返回的路由
  
  const LoginScreen({super.key, this.returnRoute});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _isWechatLoading = false;
  bool _isQQLoading = false;
  bool _agreeToTerms = false;
  bool _rememberPassword = false;

  @override
  void initState() {
    super.initState();
    // 加载记住的密码
    _loadRememberedPassword();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // 检查是否有预填充的账号
    _checkPreFillUsername();
  }

  void _checkPreFillUsername() {
    // 从路由参数中获取预填充的账号
    final arguments = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (arguments != null && arguments.containsKey('preFillUsername')) {
      setState(() {
        _usernameController.text = arguments['preFillUsername'];
      });
    }
  }

  Future<void> _loadRememberedPassword() async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('rememberedUsername');
    final password = prefs.getString('rememberedPassword');
    final remember = prefs.getBool('rememberPassword') ?? false;
    
    if (remember && username != null && password != null) {
      setState(() {
        _usernameController.text = username;
        _passwordController.text = password;
        _rememberPassword = true;
      });
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool _validateInput() {
    if (_usernameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('请输入账号')),
      );
      return false;
    }
    if (_passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('请输入密码')),
      );
      return false;
    }
    if (!_agreeToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('请阅读并同意用户协议和隐私政策')),
      );
      return false;
    }
    return true;
  }

  void _login() async {
    if (!_validateInput()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // 模拟登录成功
      final response = {
        'code': 200,
        'message': '登录成功',
        'data': {
          'token': 'mock_token_123456',
          'user': {
            'id': '1',
            'username': _usernameController.text,
            'avatar': 'https://picsum.photos/200/200?random=${DateTime.now().millisecondsSinceEpoch}',
          },
        },
      };
      
      if (response['code'] == 200) {
        // 使用UserProvider登录
        final userProvider = provider.Provider.of<UserProvider>(context, listen: false);
        
        // 模拟用户数据
        final userData = {
          'id': 'system_${DateTime.now().millisecondsSinceEpoch}',
          'username': _usernameController.text,
          'nickname': _usernameController.text,
          'avatar': 'https://picsum.photos/200/200?random=${DateTime.now().millisecondsSinceEpoch}',
          'loginType': 'system',
        };
        
        await userProvider.register(userData);
        
        // 记住登录状态
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('loginType', 'system');
        await prefs.setString('username', _usernameController.text);
        
        // 保存记住的密码
        if (_rememberPassword) {
          await prefs.setString('rememberedUsername', _usernameController.text);
          await prefs.setString('rememberedPassword', _passwordController.text);
          await prefs.setBool('rememberPassword', true);
        } else {
          await prefs.remove('rememberedUsername');
          await prefs.remove('rememberedPassword');
          await prefs.setBool('rememberPassword', false);
        }
        
        // 登录成功，返回之前页面或首页
        if (widget.returnRoute != null) {
          // 对于需要登录的页面，直接使用pushReplacementNamed可能会在嵌套导航器中失败
          // 这里使用popToRoot然后push的方式确保正确跳转
          Navigator.of(context).popUntil((route) => route.isFirst);
          Navigator.pushNamed(context, widget.returnRoute!);
        } else {
          Navigator.pushReplacementNamed(context, '/');
        }
      } else {
        // 登录失败，提示账号或密码错误
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('账号或密码错误')),
        );
      }
    } catch (e) {
      print('登录失败: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('登录失败，请检查网络连接')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _wechatLogin() async {
    if (!_agreeToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('请阅读并同意用户协议和隐私政策')),
      );
      return;
    }

    setState(() {
      _isWechatLoading = true;
    });

    try {
      // 模拟微信登录成功
      print('正在调用微信登录接口...');
      await Future.delayed(Duration(seconds: 1));
      print('微信登录成功');

      // 模拟用户数据
      final userData = {
        'id': 'wx_${DateTime.now().millisecondsSinceEpoch}',
        'nickname': '微信用户${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
        'avatar': 'https://picsum.photos/200/200?random=${DateTime.now().millisecondsSinceEpoch}',
        'loginType': 'wechat',
      };

      // 使用UserProvider注册
      final userProvider = provider.Provider.of<UserProvider>(context, listen: false);
      await userProvider.register(userData);

      // 记住登录状态
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('loginType', 'wechat');
      await prefs.setString('userId', userData['id'] ?? '');

      // 登录成功，返回之前页面或首页
      if (widget.returnRoute != null) {
        // 对于需要登录的页面，直接使用pushReplacementNamed可能会在嵌套导航器中失败
        // 这里使用popToRoot然后push的方式确保正确跳转
        Navigator.of(context).popUntil((route) => route.isFirst);
        Navigator.pushNamed(context, widget.returnRoute!);
      } else {
        Navigator.pushReplacementNamed(context, '/');
      }
    } catch (e) {
      print('微信登录失败: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('微信登录失败，请检查网络连接')),
      );
    } finally {
      setState(() {
        _isWechatLoading = false;
      });
    }
  }

  void _qqLogin() async {
    if (!_agreeToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('请阅读并同意用户协议和隐私政策')),
      );
      return;
    }

    setState(() {
      _isQQLoading = true;
    });

    try {
      // 模拟QQ登录成功
      print('正在调用QQ登录接口...');
      await Future.delayed(Duration(seconds: 1));
      print('QQ登录成功');

      // 模拟用户数据
      final userData = {
        'id': 'qq_${DateTime.now().millisecondsSinceEpoch}',
        'nickname': 'QQ用户${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
        'avatar': 'https://picsum.photos/200/200?random=${DateTime.now().millisecondsSinceEpoch}',
        'loginType': 'qq',
      };

      // 使用UserProvider注册
      final userProvider = provider.Provider.of<UserProvider>(context, listen: false);
      await userProvider.register(userData);

      // 记住登录状态
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('loginType', 'qq');
      await prefs.setString('userId', userData['id'] ?? '');

      // 登录成功，返回之前页面或首页
      if (widget.returnRoute != null) {
        // 对于需要登录的页面，直接使用pushReplacementNamed可能会在嵌套导航器中失败
        // 这里使用popToRoot然后push的方式确保正确跳转
        Navigator.of(context).popUntil((route) => route.isFirst);
        Navigator.pushNamed(context, widget.returnRoute!);
      } else {
        Navigator.pushReplacementNamed(context, '/');
      }
    } catch (e) {
      print('QQ登录失败: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('QQ登录失败，请检查网络连接')),
      );
    } finally {
      setState(() {
        _isQQLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('登录'),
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
                Text('欢迎登录', style: TextStyle(fontSize: 16, color: AppColors.textSecondary)),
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
                      hintText: '请输入密码',
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    ),
                  ),
                ),
                SizedBox(height: 8),
                
                // 记住密码
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Checkbox(
                      value: _rememberPassword,
                      onChanged: (value) {
                        setState(() {
                          _rememberPassword = value ?? false;
                        });
                      },
                      activeColor: AppColors.primary,
                    ),
                    Text('记住密码', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                  ],
                ),
                SizedBox(height: 24),

                // 登录按钮
                GestureDetector(
                  onTap: _login,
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
                          : Text('登录', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
                    ),
                  ),
                ),
                SizedBox(height: 16),

                // 注册入口
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('还没有账号？', style: TextStyle(color: AppColors.textSecondary)),
                    SizedBox(width: 4),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/register');
                      },
                      child: Text('去注册', style: TextStyle(color: AppColors.primary)),
                    ),
                  ],
                ),
                SizedBox(height: 40),

                // 其他登录方式
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text('其他登录方式', style: TextStyle(color: AppColors.textSecondary)),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),
                SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: _isWechatLoading ? null : _wechatLogin,
                      child: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(10),
                              blurRadius: 2,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Center(
                          child: _isWechatLoading
                              ? SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Color(0xFF07C160),
                                  ),
                                )
                              : Icon(Icons.wechat, color: Color(0xFF07C160), size: 32),
                        ),
                      ),
                    ),
                    SizedBox(width: 40),
                    GestureDetector(
                      onTap: _isQQLoading ? null : _qqLogin,
                      child: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(10),
                              blurRadius: 2,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Center(
                          child: _isQQLoading
                              ? SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Color(0xFF12B7F5),
                                  ),
                                )
                              : Icon(FontAwesomeIcons.qq.asIconData, color: Color(0xFF12B7F5), size: 32),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40),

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
                        '登录即表示您同意《用户协议》和《隐私政策》',
                        style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
