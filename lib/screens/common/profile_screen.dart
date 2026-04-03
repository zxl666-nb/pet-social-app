import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../../../providers/follow_provider.dart';
import '../../../providers/user_provider.dart';
import '../../../utils/extensions.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final String userId = 'current_user'; // 实际应用中应该从UserProvider获取

  @override
  Widget build(BuildContext context) {
    final followProvider = Provider.of<FollowProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);
    final isLoggedIn = userProvider.isLoggedIn;
    final userInfo = userProvider.userInfo;
    
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // 顶部个人信息区
              Container(
                height: 180,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage('https://picsum.photos/800/400?random=100'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (isLoggedIn) {
                                  // 跳转到个人资料编辑页
                                  Navigator.pushNamed(context, '/profile/edit');
                                } else {
                                  // 未登录，跳转到登录页
                                  Navigator.pushNamed(
                                    context, 
                                    '/login',
                                    arguments: {'returnRoute': '/profile/edit'},
                                  );
                                }
                              },
                              child: CircleAvatar(
                                radius: 40,
                                backgroundImage: isLoggedIn && userInfo.containsKey('avatar')
                                    ? NetworkImage(userInfo['avatar'])
                                    : null,
                                child: !isLoggedIn
                                    ? Icon(Icons.person, size: 40, color: Colors.grey)
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    isLoggedIn && userInfo.containsKey('nickname')
                                        ? userInfo['nickname']
                                        : '未登录',
                                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)
                                  ),
                                  const SizedBox(height: 4),
                                  if (isLoggedIn)
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text('宠主等级 Lv.5', style: TextStyle(fontSize: 14, color: Colors.white)),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        GestureDetector(
                          onTap: () {
                            if (isLoggedIn) {
                              // 跳转到积分商城页
                              Navigator.pushNamed(context, '/points/mall');
                            } else {
                              // 未登录，提示登录
                              _showLoginPrompt(context);
                            }
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                isLoggedIn ? '积分余额: 1280' : '积分余额: 0',
                                style: TextStyle(fontSize: 16, color: Colors.white)
                              ),
                              Row(
                                children: [
                                  Text('积分商城', style: TextStyle(fontSize: 14, color: Colors.white)),
                                  SizedBox(width: 4),
                                  Icon(FontAwesomeIcons.chevronRight.asIconData, size: 12, color: Colors.white),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
              // 我的账号入口
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(16),
                color: Colors.white,
                child: GestureDetector(
                  onTap: () {
                    if (isLoggedIn) {
                      // 跳转到个人资料编辑页
                      Navigator.pushNamed(context, '/profile/edit');
                    } else {
                      // 未登录，跳转到登录页
                      Navigator.pushNamed(
                        context, 
                        '/login',
                        arguments: {'returnRoute': '/profile/edit'},
                      );
                    }
                  },
                  child: Row(
                    children: [
                      Icon(FontAwesomeIcons.user.asIconData, size: 24, color: Color(0xFF666666)),
                      const SizedBox(width: 12),
                      Text('我的账号', style: TextStyle(fontSize: 16, color: Color(0xFF333333))),
                      Spacer(),
                      Icon(FontAwesomeIcons.chevronRight.asIconData, size: 16, color: Color(0xFF999999)),
                    ],
                  ),
                ),
              ),
              
              // 关注和粉丝数量
              if (isLoggedIn)
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.white,
                  child: FutureBuilder(
                    future: Future.wait([
                      followProvider.getFollowingCount(userId),
                      followProvider.getFollowersCount(userId)
                    ]),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildCountItem('关注', 0),
                            _buildCountItem('粉丝', 0),
                          ],
                        );
                      } else if (snapshot.hasData) {
                        int followingCount = snapshot.data![0];
                        int followersCount = snapshot.data![1];
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(context, '/following/list', arguments: {'userId': userId});
                              },
                              child: _buildCountItem('关注', followingCount),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(context, '/followers/list', arguments: {'userId': userId});
                              },
                              child: _buildCountItem('粉丝', followersCount),
                            ),
                          ],
                        );
                      } else {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildCountItem('关注', 0),
                            _buildCountItem('粉丝', 0),
                          ],
                        );
                      }
                    },
                  ),
                ),
              
              // 宠物档案入口
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(16),
                color: Colors.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('我的宠物', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xFF333333))),
                    GestureDetector(
                      onTap: () {
                        if (isLoggedIn) {
                          // 跳转到宠物管理页
                          Navigator.pushNamed(context, '/pet/manage');
                        } else {
                          // 未登录，提示登录
                          _showLoginPrompt(context);
                        }
                      },
                      child: Text('管理', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                    ),
                  ],
                ),
              ),
              if (isLoggedIn)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  color: Colors.white,
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          // 跳转到宠物详情页
                          Navigator.pushNamed(context, '/pet/detail', arguments: {'petId': '1'});
                        },
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundImage: NetworkImage('https://picsum.photos/200/200?random=2'),
                            ),
                            const SizedBox(height: 4),
                            Text('旺财', style: TextStyle(fontSize: 14, color: Color(0xFF333333))),
                          ],
                        ),
                      ),
                      const SizedBox(width: 24),
                      GestureDetector(
                        onTap: () {
                          // 跳转到宠物详情页
                          Navigator.pushNamed(context, '/pet/detail', arguments: {'petId': '2'});
                        },
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundImage: NetworkImage('https://picsum.photos/200/200?random=3'),
                            ),
                            const SizedBox(height: 4),
                            Text('咪咪', style: TextStyle(fontSize: 14, color: Color(0xFF333333))),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              
              // 功能入口区
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(16),
                color: Colors.white,
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 2,
                  ),
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    List<String> titles = ['我的发布', '我的活动', '我的订单', '我的收藏', '云养宠'];
                    List<IconData> icons = [
                      FontAwesomeIcons.feather.asIconData,
                      FontAwesomeIcons.calendar.asIconData,
                      FontAwesomeIcons.bagShopping.asIconData,
                      FontAwesomeIcons.heart.asIconData,
                      FontAwesomeIcons.cloud.asIconData,
                    ];
                    List<String> routes = [
                      '/publish',
                      '/activity/list',
                      '/order/list',
                      '',
                      '/cloud/pet',
                    ];
                    return _buildFunctionItem(context, icons[index], titles[index], routes[index], isLoggedIn);
                  },
                ),
              ),
              
              // 设置入口
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(16),
                color: Colors.white,
                child: GestureDetector(
                  onTap: () {
                    // 跳转到设置页，不需要登录
                    Navigator.pushNamed(context, '/settings');
                  },
                  child: Row(
                    children: [
                      Icon(FontAwesomeIcons.gear.asIconData, size: 24, color: Color(0xFF666666)),
                      const SizedBox(width: 12),
                      Text('设置', style: TextStyle(fontSize: 16, color: Color(0xFF333333))),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 100), // 为底部导航栏留出空间
            ],
          ),
        ),
      ),
    );
  }
  
  void _showLoginPrompt(BuildContext context) {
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
              },
              child: Text('取消'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushNamed(
                  context, 
                  '/login',
                  arguments: {'returnRoute': null},
                );
              },
              child: Text('去登录'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildFunctionItem(BuildContext context, IconData icon, String title, String route, bool isLoggedIn) {
    return GestureDetector(
      onTap: () {
        if (isLoggedIn) {
          if (route.isNotEmpty) {
            Navigator.pushNamed(context, route);
          }
        } else {
          // 未登录，提示登录
          _showLoginPrompt(context);
        }
      },
      child: Container(
        width: 160,
        height: 80,
        decoration: BoxDecoration(
          color: Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 24, color: Color(0xFF666666)),
            const SizedBox(height: 8),
            Text(title, style: TextStyle(fontSize: 14, color: Color(0xFF333333))),
          ],
        ),
      ),
    );
  }

  Widget _buildCountItem(String title, int count) {
    return Column(
      children: [
        Text(count.toString(), style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
        const SizedBox(height: 4),
        Text(title, style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
      ],
    );
  }
}