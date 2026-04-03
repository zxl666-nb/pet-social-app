import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../../providers/follow_provider.dart';
import '../../utils/extensions.dart';

class FollowersListScreen extends StatefulWidget {
  final String userId;
  
  const FollowersListScreen({super.key, required this.userId});

  @override
  _FollowersListScreenState createState() => _FollowersListScreenState();
}

class _FollowersListScreenState extends State<FollowersListScreen> {
  final String currentUserId = 'current_user'; // 实际应用中应该从UserProvider获取

  @override
  Widget build(BuildContext context) {
    final followProvider = Provider.of<FollowProvider>(context);
    
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text('粉丝'),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: followProvider.getFollowersList(widget.userId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else if (snapshot.hasData) {
            List<Map<String, dynamic>> followersList = snapshot.data!;
            
            if (followersList.isEmpty) {
              return Center(
                child: Text('还没有粉丝'),
              );
            }
            
            return ListView.builder(
              itemCount: followersList.length,
              itemBuilder: (context, index) {
                Map<String, dynamic> user = followersList[index];
                String userId = user['id'];
                String userName = user['name'] ?? '未知用户';
                String userAvatar = user['avatar'] ?? 'https://picsum.photos/200/200?random=1';
                
                return FutureBuilder<bool>(
                  future: followProvider.isFollowing(currentUserId, userId),
                  builder: (context, followSnapshot) {
                    bool isFollowing = followSnapshot.data ?? false;
                    
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(userAvatar),
                        radius: 24,
                      ),
                      title: Text(userName),
                      trailing: ElevatedButton(
                        onPressed: () async {
                          if (isFollowing) {
                            await followProvider.unfollowUser(currentUserId, userId);
                          } else {
                            await followProvider.followUser(currentUserId, userId);
                          }
                        },
                        child: Text(isFollowing ? '已关注' : '关注'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isFollowing ? Colors.grey : Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        ),
                      ),
                      onTap: () {
                        // 跳转到用户主页
                        Navigator.pushNamed(context, '/friend/home', arguments: {'userId': userId});
                      },
                    );
                  },
                );
              },
            );
          } else {
            return Center(
              child: Text('获取粉丝列表失败'),
            );
          }
        },
      ),
    );
  }
}
