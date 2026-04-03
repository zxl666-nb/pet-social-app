import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:pet_social_app/providers/user_provider.dart';
import 'package:pet_social_app/utils/extensions.dart';

class PublishSelectScreen extends StatelessWidget {
  const PublishSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
      },
      child: Container(
        color: Colors.black.withOpacity(0.5),
        child: Center(
          child: GestureDetector(
            onTap: (() {}),
            child: Container(
              width: 280,
              margin: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // 发布选项
                    Column(
                      children: [
                        _buildPublishOption(context, FontAwesomeIcons.camera.asIconData, '发动态'),
                        const SizedBox(height: 20),
                        _buildPublishOption(context, FontAwesomeIcons.paw.asIconData, '寻宠 / 领养'),
                        const SizedBox(height: 20),
                        _buildPublishOption(context, FontAwesomeIcons.calendar.asIconData, '发起活动'),
                      ],
                    ),
                    // 取消按钮
                    Container(
                      height: 50,
                      margin: EdgeInsets.only(top: 10),
                      decoration: BoxDecoration(
                        border: Border(top: BorderSide(color: Color(0xFFF0F0F0))),
                      ),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Center(
                          child: Text('取消', style: TextStyle(fontSize: 16, color: Color(0xFF666666))),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPublishOption(BuildContext context, IconData icon, String title) {
    return GestureDetector(
      onTap: () {
        // 检查用户是否登录
        final userProvider = Provider.of<UserProvider>(context, listen: false);
        if (!userProvider.isLoggedIn) {
          // 未登录，弹出提示并跳转到登录界面
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: Text('提示'),
                content: Text('请先登录后再使用此功能'),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context); // 关闭发布选择弹窗
                    },
                    child: Text('取消'),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context); // 关闭发布选择弹窗
                      // 跳转到登录界面，并指定登录后返回的路由
                      String targetRoute = '';
                      if (title == '发动态') {
                        targetRoute = '/publish';
                      } else if (title == '寻宠 / 领养') {
                        targetRoute = '/lost/pet/publish';
                      } else if (title == '发起活动') {
                        targetRoute = '/activity/publish';
                      }
                      Navigator.pushNamed(context, '/login', arguments: {'returnRoute': targetRoute});
                    },
                    child: Text('去登录'),
                  ),
                ],
              );
            },
          );
        } else {
          // 已登录，直接导航到相应的发布页面
          Navigator.pop(context);
          if (title == '发动态') {
            // 导航到发布页面
            Navigator.pushNamed(context, '/publish').then((result) {
              if (result != null) {
                print('发布成功，新动态: $result');
              }
            });
          } else if (title == '寻宠 / 领养') {
            // 导航到寻宠发布页面
            Navigator.pushNamed(context, '/lost/pet/publish').then((result) {
              if (result != null) {
                print('发布成功，新寻宠信息: $result');
              }
            });
          } else if (title == '发起活动') {
            // 导航到活动发布页面
            Navigator.pushNamed(context, '/activity/publish').then((result) {
              if (result != null) {
                print('发布成功，新活动: $result');
              }
            });
          }
        }
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 24, color: Color(0xFFFF6B81)),
          const SizedBox(width: 12),
          Text(title, style: TextStyle(fontSize: 16, color: Color(0xFF333333))),
        ],
      ),
    );
  }
}