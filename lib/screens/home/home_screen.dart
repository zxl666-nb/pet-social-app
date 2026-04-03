import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:pet_social_app/utils/colors.dart';
import 'package:pet_social_app/utils/extensions.dart';
import 'package:pet_social_app/providers/dynamic_provider.dart';
import 'package:pet_social_app/widgets/quick_action.dart';
import 'package:pet_social_app/widgets/hot_topic.dart';
import 'package:pet_social_app/widgets/dynamic_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // 加载动态列表
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final dynamicProvider = Provider.of<DynamicProvider>(context, listen: false);
      dynamicProvider.loadDynamics();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
              // 顶部搜索栏
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                color: AppColors.cardBackground,
                child: Row(
                  children: [
                    // 品牌Logo
                    Container(
                      width: 32,
                      height: 32,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [AppColors.primaryLight, AppColors.primary],
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Icon(FontAwesomeIcons.paw.asIconData, color: Colors.white, size: 20),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/search');
                        },
                        child: Container(
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.modalBackground,
                            borderRadius: BorderRadius.circular(22),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.shadowLight,
                                blurRadius: 2,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 12),
                                child: Icon(FontAwesomeIcons.search.asIconData, color: AppColors.textTertiary, size: 18),
                              ),
                              Text('搜索宠圈 / 知识 / 宠友', style: TextStyle(color: AppColors.textTertiary, fontSize: 14)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/notification');
                      },
                      child: Stack(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: AppColors.modalBackground,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Icon(FontAwesomeIcons.bell.asIconData, color: AppColors.textSecondary, size: 20),
                          ),
                          Positioned(
                            top: 0,
                            right: 0,
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: AppColors.danger,
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(color: AppColors.cardBackground, width: 2),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              // 快速功能区
              QuickActionSection(),
              
              // 热门话题区
              HotTopicSection(),
              
              // 个性化信息流
              Container(
                padding: const EdgeInsets.all(16),
                child: Consumer<DynamicProvider>(
                  builder: (context, dynamicProvider, child) {
                    if (dynamicProvider.isLoading) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      );
                    }
                    return Column(
                      children: dynamicProvider.dynamics.map((dynamicData) => DynamicCard(
                        dynamicData: dynamicData,
                        onLike: (isLiked, likeCount) {
                          dynamicProvider.updateDynamic(dynamicData['id'], {'isLiked': isLiked, 'likeCount': likeCount});
                        },
                        onCollect: (isCollected) {
                          dynamicProvider.updateDynamic(dynamicData['id'], {'isCollected': isCollected});
                        },
                      )).toList(),
                    );
                  },
                ),
              ),
              

              const SizedBox(height: 100), // 为底部导航栏留出空间
            ],
          ),
        ),
            // 发布按钮
            Positioned(
              bottom: 24,
              right: 24,
              child: GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, '/publish/select');
                },
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColors.primaryLight, AppColors.primary],
                    ),
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadow,
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: FaIcon(FontAwesomeIcons.plus, color: Colors.white, size: 28),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}