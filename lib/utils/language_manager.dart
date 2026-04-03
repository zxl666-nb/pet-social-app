import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageManager extends ChangeNotifier {
  static final LanguageManager _instance = LanguageManager._internal();
  factory LanguageManager() => _instance;
  LanguageManager._internal();

  String _currentLanguage = 'zh';
  final Map<String, Map<String, String>> _translations = {
    'zh': {
      // 通用
      'app_name': '宠物社交App',
      'login': '登录',
      'register': '注册',
      'save': '保存',
      'cancel': '取消',
      'confirm': '确定',
      'back': '返回',
      'loading': '加载中...',
      'error': '出错了',
      'success': '成功',
      
      // 登录/注册
      'login_account': '登录账号',
      'register_account': '注册账号',
      'phone': '手机号',
      'password': '密码',
      'enter_phone': '请输入手机号',
      'enter_password': '请输入密码',
      'login_failed': '登录失败，请检查网络连接',
      'register_failed': '注册失败，请稍后重试',
      
      // 首页
      'home': '首页',
      'mall': '商城',
      'publish': '发布',
      'message': '消息',
      'mine': '我的',
      'search': '搜索宠圈 / 知识 / 宠友',
      'hot_topics': '热门话题',
      'personalized_feed': '个性化信息流',
      
      // 个人资料
      'profile': '个人资料',
      'edit_profile': '编辑个人资料',
      'username': '用户名',
      'bio': '个人简介',
      'gender': '性别',
      'birthday': '生日',
      'male': '男',
      'female': '女',
      'secret': '保密',
      'profile_updated': '个人资料更新成功',
      
      // 设置
      'settings': '设置',
      'personal_profile': '个人资料',
      'account_security': '账号安全',
      'switch_account': '切换账户',
      'my_address': '我的地址',
      'cloud_pet': '云养宠',
      'privacy_settings': '隐私设置',
      'notification_settings': '通知设置',
      'language_settings': '语言设置',
      'theme_settings': '主题设置',
      'download_settings': '下载设置',
      'about_us': '关于我们',
      'help_feedback': '帮助与反馈',
      'terms': '用户协议',
      'privacy_policy': '隐私政策',
      'logout': '退出登录',
      
      // 地址管理
      'address_management': '我的地址',
      'add_address': '添加地址',
      'edit_address': '编辑地址',
      'consignee': '收货人',
      'phone_number': '手机号',
      'detailed_address': '详细地址',
      'set_default': '设为默认地址',
      'delete_address': '删除地址',
      'confirm_delete_address': '确定要删除这个地址吗？',
      'address_saved': '地址保存成功',
      'enter_complete_address': '请填写完整的地址信息',
      
      // 动态
      'dynamic_detail': '动态详情',
      'like': '点赞',
      'comment': '评论',
      'collect': '收藏',
      'share': '分享',
      'no_comments': '暂无评论，快来抢沙发吧！',
      'comment_sent': '评论发送成功',
      'collect_success': '收藏成功',
      'cancel_collect': '取消收藏',
      
      // 发布
      'publish_dynamic': '发布动态',
      'publish_lost_pet': '发布寻宠',
      'publish_activity': '发布活动',
      'select_publish_type': '选择发布类型',
      
      // 语言设置
      'language': '语言',
      'language_explanation': '语言说明',
      'language_note': '选择语言后，应用将使用该语言显示界面。部分内容可能仍会使用原始语言显示。',
      'language_note2': '语言设置仅影响本应用，不会改变设备系统语言。',
    },
    'en': {
      // Common
      'app_name': 'Pet Social App',
      'login': 'Login',
      'register': 'Register',
      'save': 'Save',
      'cancel': 'Cancel',
      'confirm': 'Confirm',
      'back': 'Back',
      'loading': 'Loading...',
      'error': 'Error',
      'success': 'Success',
      
      // Login/Register
      'login_account': 'Login Account',
      'register_account': 'Register Account',
      'phone': 'Phone',
      'password': 'Password',
      'enter_phone': 'Please enter phone number',
      'enter_password': 'Please enter password',
      'login_failed': 'Login failed, please check network connection',
      'register_failed': 'Registration failed, please try again later',
      
      // Home
      'home': 'Home',
      'mall': 'Mall',
      'publish': 'Publish',
      'message': 'Message',
      'mine': 'Mine',
      'search': 'Search pet circle / knowledge / pet friends',
      'hot_topics': 'Hot Topics',
      'personalized_feed': 'Personalized Feed',
      
      // Profile
      'profile': 'Profile',
      'edit_profile': 'Edit Profile',
      'username': 'Username',
      'bio': 'Bio',
      'gender': 'Gender',
      'birthday': 'Birthday',
      'male': 'Male',
      'female': 'Female',
      'secret': 'Secret',
      'profile_updated': 'Profile updated successfully',
      
      // Settings
      'settings': 'Settings',
      'personal_profile': 'Personal Profile',
      'account_security': 'Account Security',
      'switch_account': 'Switch Account',
      'my_address': 'My Address',
      'cloud_pet': 'Cloud Pet',
      'privacy_settings': 'Privacy Settings',
      'notification_settings': 'Notification Settings',
      'language_settings': 'Language Settings',
      'theme_settings': 'Theme Settings',
      'download_settings': 'Download Settings',
      'about_us': 'About Us',
      'help_feedback': 'Help & Feedback',
      'terms': 'Terms of Service',
      'privacy_policy': 'Privacy Policy',
      'logout': 'Logout',
      
      // Address Management
      'address_management': 'My Address',
      'add_address': 'Add Address',
      'edit_address': 'Edit Address',
      'consignee': 'Consignee',
      'phone_number': 'Phone Number',
      'detailed_address': 'Detailed Address',
      'set_default': 'Set as Default',
      'delete_address': 'Delete Address',
      'confirm_delete_address': 'Are you sure you want to delete this address?',
      'address_saved': 'Address saved successfully',
      'enter_complete_address': 'Please enter complete address information',
      
      // Dynamic
      'dynamic_detail': 'Dynamic Detail',
      'like': 'Like',
      'comment': 'Comment',
      'collect': 'Collect',
      'share': 'Share',
      'no_comments': 'No comments yet, come and be the first!',
      'comment_sent': 'Comment sent successfully',
      'collect_success': 'Collected successfully',
      'cancel_collect': 'Cancel collect',
      
      // Publish
      'publish_dynamic': 'Publish Dynamic',
      'publish_lost_pet': 'Publish Lost Pet',
      'publish_activity': 'Publish Activity',
      'select_publish_type': 'Select Publish Type',
      
      // Language Settings
      'language': 'Language',
      'language_explanation': 'Language Explanation',
      'language_note': 'After selecting a language, the app will display the interface in that language. Some content may still be displayed in the original language.',
      'language_note2': 'Language settings only affect this app and will not change the device system language.',
    },
  };

  String get currentLanguage => _currentLanguage;

  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLanguage = prefs.getString('language');
    if (savedLanguage != null && _translations.containsKey(savedLanguage)) {
      _currentLanguage = savedLanguage;
    }
    notifyListeners();
  }

  Future<void> changeLanguage(String languageCode) async {
    if (_translations.containsKey(languageCode)) {
      _currentLanguage = languageCode;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('language', languageCode);
      notifyListeners();
    }
  }

  String translate(String key) {
    return _translations[_currentLanguage]?[key] ?? key;
  }
}
