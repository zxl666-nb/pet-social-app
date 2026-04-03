import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:pet_social_app/providers/background_provider.dart';
import 'package:pet_social_app/utils/extensions.dart';

class BackgroundSettingsScreen extends StatelessWidget {
  const BackgroundSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('背景设置'),
        leading: IconButton(
          icon: Icon(FontAwesomeIcons.arrowLeft.asIconData),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Consumer<BackgroundProvider>(
          builder: (context, backgroundProvider, child) {
            return SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('选择应用背景', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    SizedBox(height: 16),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 16/9,
                      ),
                      itemCount: 6,
                      itemBuilder: (context, index) {
                        String backgroundUrl = 'https://picsum.photos/800/450?random=${200 + index}';
                        return GestureDetector(
                          onTap: () {
                            backgroundProvider.setAppBackgroundImage(backgroundUrl);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('背景设置成功')),
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: DecorationImage(
                                image: NetworkImage(backgroundUrl),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 24),
                    ListTile(
                      leading: Icon(FontAwesomeIcons.trash.asIconData, color: Colors.grey.shade600),
                      title: Text('移除背景'),
                      onTap: () {
                        backgroundProvider.setAppBackgroundImage(null);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('背景已移除')),
                        );
                      },
                    ),
                    SizedBox(height: 24),
                    Text('聊天背景设置', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    SizedBox(height: 8),
                    Text('在聊天页面中，点击右上角的更多选项可以设置单个聊天的背景', style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
                    SizedBox(height: 100),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
