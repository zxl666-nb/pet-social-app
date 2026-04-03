import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:pet_social_app/providers/cloud_pet_provider.dart';
import 'package:pet_social_app/providers/user_provider.dart';
import 'package:pet_social_app/utils/extensions.dart';

class CloudPetScreen extends StatefulWidget {
  const CloudPetScreen({super.key});

  @override
  _CloudPetScreenState createState() => _CloudPetScreenState();
}

class _CloudPetScreenState extends State<CloudPetScreen> {
  @override
  void initState() {
    super.initState();
    // 加载云宠物数据
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      final cloudPetProvider = Provider.of<CloudPetProvider>(context, listen: false);
      String userId = userProvider.userInfo['id'] ?? 'default_user';
      cloudPetProvider.loadCloudPets(userId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text('云养宠'),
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
            // 功能介绍
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('云养宠功能', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                  SizedBox(height: 8),
                  Text('通过云养宠，您可以在线饲养虚拟宠物，体验养宠的乐趣，同时学习宠物护理知识。', 
                    style: TextStyle(fontSize: 14, color: Color(0xFF666666), height: 1.5)),
                ],
              ),
            ),

            // 云养宠列表
            Consumer<CloudPetProvider>(
              builder: (context, cloudPetProvider, child) {
                if (cloudPetProvider.isLoading) {
                  return Center(child: CircularProgressIndicator());
                }
                
                final _cloudPets = cloudPetProvider.cloudPets;
                
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  color: Colors.white,
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        child: Text('我的云宠物', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                      ),
                      ..._cloudPets.map((pet) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          child: Row(
                            children: [
                              // 宠物头像和信息（可点击）
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    // 查看宠物详情
                                    Navigator.pushNamed(context, '/cloud/pet/detail', arguments: pet);
                                  },
                                  child: Row(
                                    children: [
                                      // 宠物头像
                                      Container(
                                        width: 60,
                                        height: 60,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(30),
                                          image: DecorationImage(
                                            image: NetworkImage(pet['avatar']),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 12),
                                      // 宠物信息
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(pet['name'], style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                                            SizedBox(height: 4),
                                            Text('${pet['breed']} · ${pet['age']}', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                                            SizedBox(height: 4),
                                            Text('状态: ${pet['status']}', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              // 操作按钮
                              Column(
                                children: [
                                  ElevatedButton(
                                    onPressed: () {
                                      // 喂养宠物
                                      final userProvider = Provider.of<UserProvider>(context, listen: false);
                                      String userId = userProvider.userInfo['id'] ?? 'default_user';
                                      cloudPetProvider.feedCloudPet(userId, pet['id']);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('已喂养 ${pet['name']}')),
                                      );
                                    },
                                    child: Text('喂养', style: TextStyle(color: Colors.white)),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Color(0xFFFF6B81),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  ElevatedButton(
                                    onPressed: () {
                                      // 互动
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('已与 ${pet['name']} 互动')),
                                      );
                                    },
                                    child: Text('互动', style: TextStyle(color: Colors.white)),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  ElevatedButton(
                                    onPressed: () {
                                      // 删除宠物
                                      _showDeleteConfirmDialog(context, pet, cloudPetProvider);
                                    },
                                    child: Text('删除', style: TextStyle(color: Colors.white)),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                      // 添加云宠物按钮
                      GestureDetector(
                        onTap: () async {
                          // 添加云宠物
                          final result = await Navigator.pushNamed(context, '/cloud/pet/add');
                          if (result != null && result is Map<String, dynamic>) {
                            final userProvider = Provider.of<UserProvider>(context, listen: false);
                            String userId = userProvider.userInfo['id'] ?? 'default_user';
                            cloudPetProvider.addCloudPet(userId, result);
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(FontAwesomeIcons.plus.asIconData, size: 16, color: Color(0xFFFF6B81)),
                              SizedBox(width: 8),
                              Text('添加云宠物', style: TextStyle(fontSize: 16, color: Color(0xFFFF6B81))),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            // 云养宠排行榜
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.white,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Text('云养宠排行榜', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                  ),
                  // 排行榜列表
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Column(
                      children: [
                        _buildRankItem(1, '宠物达人', '1000', 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=user%20avatar%201&image_size=square'),
                        _buildRankItem(2, '动物爱好者', '850', 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=user%20avatar%202&image_size=square'),
                        _buildRankItem(3, '宠物迷', '720', 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=user%20avatar%203&image_size=square'),
                      ],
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

  Widget _buildRankItem(int rank, String username, String points, String avatar) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: rank == 1 ? Colors.yellow : rank == 2 ? Colors.grey : Colors.brown,
            ),
            child: Center(
              child: Text(rank.toString(), style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
          SizedBox(width: 12),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                image: NetworkImage(avatar),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(username, style: TextStyle(fontSize: 16, color: Color(0xFF333333))),
          ),
          Text('$points 分', style: TextStyle(fontSize: 16, color: Color(0xFF666666))),
        ],
      ),
    );
  }

  void _showDeleteConfirmDialog(BuildContext context, Map<String, dynamic> pet, CloudPetProvider cloudPetProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('确认删除'),
        content: Text('确定要删除 ${pet['name']} 吗？此操作不可撤销。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('取消'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              final userProvider = Provider.of<UserProvider>(context, listen: false);
              String userId = userProvider.userInfo['id'] ?? 'default_user';
              cloudPetProvider.deleteCloudPet(userId, pet['id']);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('已删除 ${pet['name']}')),
              );
            },
            child: Text('删除', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
