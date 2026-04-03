import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';
import 'package:pet_social_app/utils/language_manager.dart';

class LanguageSettingsScreen extends StatefulWidget {
  const LanguageSettingsScreen({super.key});

  @override
  _LanguageSettingsScreenState createState() => _LanguageSettingsScreenState();
}

class _LanguageSettingsScreenState extends State<LanguageSettingsScreen> {
  final LanguageManager _languageManager = LanguageManager();
  List<Map<String, String>> _languages = [
    {'code': 'zh', 'name': '中文'},
    {'code': 'en', 'name': 'English'},
    {'code': 'ja', 'name': '日本語'},
    {'code': 'ko', 'name': '한국어'},
  ];

  @override
  void initState() {
    super.initState();
    // 初始化语言管理器
    _languageManager.initialize();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_languageManager.translate('language_settings')),
        elevation: 1,
        leading: IconButton(
          icon: Icon(FontAwesomeIcons.arrowLeft.asIconData),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 语言选择
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: _languages.map((language) {
                  return GestureDetector(
                    onTap: () async {
                      // 切换语言
                      await _languageManager.changeLanguage(language['code']!);
                      // 刷新界面
                      setState(() {});
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(language['name']!, style: TextStyle(fontSize: 16)),
                          if (_languageManager.currentLanguage == language['code']) 
                            Icon(FontAwesomeIcons.check.asIconData, size: 16, color: Theme.of(context).primaryColor),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            // 语言说明
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_languageManager.translate('language_explanation'), style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text(_languageManager.translate('language_note'), 
                    style: TextStyle(fontSize: 14)),
                  SizedBox(height: 8),
                  Text(_languageManager.translate('language_note2'), 
                    style: TextStyle(fontSize: 14)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
