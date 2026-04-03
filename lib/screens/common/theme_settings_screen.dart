import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pet_social_app/providers/theme_provider.dart';
import 'package:pet_social_app/utils/extensions.dart';

class ThemeSettingsScreen extends ConsumerWidget {
  const ThemeSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeNotifier = ref.read(themeProvider.notifier);
    final currentTheme = ref.watch(themeProvider);
    
    String _selectedTheme = currentTheme.brightness == Brightness.dark ? '深色模式' : '浅色模式';
    List<Map<String, dynamic>> _themes = [
      {'code': ThemeModeType.light, 'name': '浅色模式'},
      {'code': ThemeModeType.dark, 'name': '深色模式'},
      {'code': ThemeModeType.system, 'name': '跟随系统'},
    ];
    
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text('主题设置'),
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: Icon(FontAwesomeIcons.arrowLeft.asIconData),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 主题选择
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.white,
              child: Column(
                children: _themes.map((theme) {
                  return GestureDetector(
                    onTap: () {
                      themeNotifier.setTheme(theme['code']!);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(theme['name']!, style: TextStyle(fontSize: 16, color: Color(0xFF333333))),
                          if ((theme['code'] == ThemeModeType.dark && currentTheme.brightness == Brightness.dark) ||
                              (theme['code'] == ThemeModeType.light && currentTheme.brightness == Brightness.light)) 
                            Icon(FontAwesomeIcons.check.asIconData, size: 16, color: Colors.blue),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            // 主题预览
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('主题预览', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                  SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(
                      color: currentTheme.brightness == Brightness.dark ? Color(0xFF121212) : Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Center(
                      child: Text(
                        '预览效果',
                        style: TextStyle(
                          fontSize: 18,
                          color: currentTheme.brightness == Brightness.dark ? Colors.white : Color(0xFF333333),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 主题说明
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('主题说明', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                  SizedBox(height: 8),
                  Text('选择不同的主题可以改变应用的整体外观，适应不同的使用环境和个人偏好。', 
                    style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                  SizedBox(height: 8),
                  Text('深色模式可以减少眼睛疲劳，特别是在低光环境下使用时。', 
                    style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
