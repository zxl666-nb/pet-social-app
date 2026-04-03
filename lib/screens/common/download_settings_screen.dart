import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class DownloadSettingsScreen extends StatefulWidget {
  const DownloadSettingsScreen({super.key});

  @override
  _DownloadSettingsScreenState createState() => _DownloadSettingsScreenState();
}

class _DownloadSettingsScreenState extends State<DownloadSettingsScreen> {
  bool _autoDownload = false;
  bool _downloadOnlyWifi = true;
  String _downloadQuality = '标准';
  List<Map<String, String>> _downloadQualities = [
    {'code': 'low', 'name': '流畅'},
    {'code': 'standard', 'name': '标准'},
    {'code': 'high', 'name': '高清'},
  ];
  double _cacheSize = 128.5; // 模拟缓存大小

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text('下载设置'),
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
            // 下载设置
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  _buildSettingItem(
                    '自动下载',
                    _autoDownload,
                    (value) {
                      setState(() {
                        _autoDownload = value;
                      });
                    },
                  ),
                  _buildSettingItem(
                    '仅在WiFi下下载',
                    _downloadOnlyWifi,
                    (value) {
                      setState(() {
                        _downloadOnlyWifi = value;
                      });
                    },
                  ),
                ],
              ),
            ),

            // 下载质量
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('下载质量', style: TextStyle(fontSize: 16)),
                        DropdownButton<String>(
                          value: _downloadQuality,
                          onChanged: (value) {
                            setState(() {
                              _downloadQuality = value!;
                            });
                          },
                          items: _downloadQualities.map((quality) {
                            return DropdownMenuItem<String>(
                              value: quality['name'],
                              child: Text(quality['name']!),
                            );
                          }).toList(),
                          style: TextStyle(fontSize: 14, color: Theme.of(context).textTheme.bodySmall?.color),
                          underline: SizedBox(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 存储管理
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('缓存大小', style: TextStyle(fontSize: 16)),
                        Text('${_cacheSize.toStringAsFixed(1)} MB', style: TextStyle(fontSize: 14, color: Theme.of(context).textTheme.bodySmall?.color)),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      // 清理缓存
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('清理缓存'),
                          content: Text('确定要清理所有缓存吗？'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text('取消'),
                            ),
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  _cacheSize = 0.0;
                                });
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('缓存已清理')),
                                );
                              },
                              child: Text('确定', style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('清理缓存', style: TextStyle(fontSize: 16)),
                          Icon(FontAwesomeIcons.chevronRight.asIconData, size: 16, color: Theme.of(context).textTheme.bodySmall?.color),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 下载历史
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      // 跳转到下载历史页面
                      Navigator.pushNamed(context, '/settings/download/history');
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('下载历史', style: TextStyle(fontSize: 16)),
                          Icon(FontAwesomeIcons.chevronRight.asIconData, size: 16, color: Theme.of(context).textTheme.bodySmall?.color),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem(String title, bool value, ValueChanged<bool> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(fontSize: 16)),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Theme.of(context).primaryColor,
          ),
        ],
      ),
    );
  }
}
