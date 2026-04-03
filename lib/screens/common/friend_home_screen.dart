import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:pet_social_app/providers/follow_provider.dart';
import 'package:pet_social_app/utils/extensions.dart';

class FriendHomeScreen extends StatefulWidget {
  const FriendHomeScreen({super.key});

  @override
  _FriendHomeScreenState createState() => _FriendHomeScreenState();
}

class _FriendHomeScreenState extends State<FriendHomeScreen> {
  final String currentUserId = 'current_user'; // 实际应用中应该从UserProvider获取
  final String targetUserId = 'friend_user'; // 实际应用中应该从路由参数获取

  @override
  Widget build(BuildContext context) {
    final followProvider = Provider.of<FollowProvider>(context);
    
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Column(
        children: [
          // 顶部标题栏
          Container(
            padding: EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
                Expanded(
                  child: Center(
                    child: Text('宠友主页', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.more_vert),
                  onPressed: () => _showMoreOptions(context),
                ),
              ],
            ),
          ),
          // 内容
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // 宠友信息区
                  Container(
                    padding: EdgeInsets.all(20),
                    color: Colors.white,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 40,
                              backgroundImage: NetworkImage('https://picsum.photos/200/200?random=1'),
                            ),
                            SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text('宠物爱好者', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                      SizedBox(width: 8),
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: Colors.blue.shade100,
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: Text('宠主 Lv.5', style: TextStyle(fontSize: 14, color: Colors.blue)),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 8),
                                  Text('喜欢宠物，热爱生活，希望认识更多宠友', style: TextStyle(fontSize: 14, color: Colors.grey)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        FutureBuilder<bool>(
                          future: followProvider.isFollowing(currentUserId, targetUserId),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState == ConnectionState.waiting) {
                              return Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: null,
                                      child: SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                        ),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        padding: EdgeInsets.symmetric(vertical: 10),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed: () {
                                        Navigator.pushNamed(context, '/chat', arguments: {'friendId': '123456'});
                                      },
                                      child: Text('私信'),
                                      style: OutlinedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        padding: EdgeInsets.symmetric(vertical: 10),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            } else if (snapshot.hasData) {
                              bool isFollowing = snapshot.data!;
                              return Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        if (isFollowing) {
                                          await followProvider.unfollowUser(currentUserId, targetUserId);
                                        } else {
                                          await followProvider.followUser(currentUserId, targetUserId);
                                        }
                                      },
                                      child: Text(isFollowing ? '已关注' : '关注'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: isFollowing ? Colors.grey : Colors.blue,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        padding: EdgeInsets.symmetric(vertical: 10),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed: () {
                                        Navigator.pushNamed(context, '/chat', arguments: {'friendId': '123456'});
                                      },
                                      child: Text('私信'),
                                      style: OutlinedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        padding: EdgeInsets.symmetric(vertical: 10),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            } else {
                              return Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        await followProvider.followUser(currentUserId, targetUserId);
                                      },
                                      child: Text('关注'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        padding: EdgeInsets.symmetric(vertical: 10),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed: () {
                                        Navigator.pushNamed(context, '/chat', arguments: {'friendId': '123456'});
                                      },
                                      child: Text('私信'),
                                      style: OutlinedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        padding: EdgeInsets.symmetric(vertical: 10),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  
                  // 宠物信息区
                  Container(
                    margin: EdgeInsets.only(top: 10),
                    padding: EdgeInsets.all(16),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('我的宠物', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 16),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(3, (index) => _buildPetCard(context, index)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // 宠友动态区
                  Container(
                    margin: EdgeInsets.only(top: 10),
                    padding: EdgeInsets.all(16),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('TA 的动态', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 16),
                        Column(
                          children: List.generate(3, (index) => _buildDynamicCard(context, index)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // 底部互动按钮
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _showWalkRequestPopup(context),
                    child: Text('约遛宠'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                IconButton(
                  icon: Icon(FontAwesomeIcons.share.asIconData, size: 24),
                  onPressed: () => _showSharePopup(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPetCard(BuildContext context, int index) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/pet_profile', arguments: {'petId': 'pet_$index'});
      },
      child: Container(
        margin: EdgeInsets.only(right: 12),
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          image: DecorationImage(
            image: NetworkImage('https://picsum.photos/200/200?random=20$index'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _buildDynamicCard(BuildContext context, int index) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/dynamic_detail', arguments: {'dynamicId': 'dynamic_$index'});
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 16),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('今天带狗狗去公园玩，它超级开心！', style: TextStyle(fontSize: 16)),
            SizedBox(height: 10),
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: NetworkImage('https://picsum.photos/600/400?random=10$index'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  children: [
                    Icon(FontAwesomeIcons.heart.asIconData, size: 18, color: Colors.grey),
                    SizedBox(width: 5),
                    Text('128', style: TextStyle(fontSize: 14)),
                  ],
                ),
                Row(
                  children: [
                    Icon(FontAwesomeIcons.comment.asIconData, size: 18, color: Colors.grey),
                    SizedBox(width: 5),
                    Text('32', style: TextStyle(fontSize: 14)),
                  ],
                ),
                Row(
                  children: [
                    Icon(FontAwesomeIcons.bookmark.asIconData, size: 18, color: Colors.grey),
                    SizedBox(width: 5),
                    Text('收藏', style: TextStyle(fontSize: 14)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showMoreOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.report, color: Colors.red),
                title: Text('举报'),
                onTap: () {
                  Navigator.pop(context);
                  // 处理举报逻辑
                },
              ),
              ListTile(
                leading: Icon(Icons.block, color: Colors.grey),
                title: Text('拉黑'),
                onTap: () {
                  Navigator.pop(context);
                  // 处理拉黑逻辑
                },
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text('取消'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade200,
                  foregroundColor: Colors.black,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showWalkRequestPopup(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('遛宠邀约', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  labelText: '时间',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                decoration: InputDecoration(
                  labelText: '地点',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  // 处理发送邀约逻辑
                },
                child: Text('发送'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showSharePopup(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('分享', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Icon(FontAwesomeIcons.weixin.asIconData, size: 40, color: Colors.green),
                      SizedBox(height: 8),
                      Text('微信'),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(FontAwesomeIcons.qq.asIconData, size: 40, color: Colors.blue),
                      SizedBox(height: 8),
                      Text('QQ'),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(FontAwesomeIcons.weibo.asIconData, size: 40, color: Colors.red),
                      SizedBox(height: 8),
                      Text('微博'),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(FontAwesomeIcons.copy.asIconData, size: 40, color: Colors.grey),
                      SizedBox(height: 8),
                      Text('复制链接'),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text('取消'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade200,
                  foregroundColor: Colors.black,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}