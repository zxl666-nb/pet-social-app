import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class KnowledgeDetailScreen extends StatelessWidget {
  const KnowledgeDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // 顶部标题栏
          Container(
            padding: EdgeInsets.all(16),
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
                    child: Text('养宠知识详情', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                SizedBox(width: 48), // 为了让标题居中
              ],
            ),
          ),
          // 文章标题和信息
          Container(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('春季宠物过敏预防指南', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 15),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: NetworkImage('https://picsum.photos/200/200?random=2'),
                    ),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('宠物健康专家', style: TextStyle(fontWeight: FontWeight.bold)),
                        Text('2024-03-15 10:00', style: TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade100,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text('宠物健康', style: TextStyle(fontSize: 12, color: Colors.blue)),
                    ),
                    SizedBox(width: 10),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text('春季护理', style: TextStyle(fontSize: 12, color: Colors.green)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // 文章内容
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: NetworkImage('https://picsum.photos/600/400?random=20'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text('春季是宠物过敏的高发季节，以下是一些预防措施：', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                SizedBox(height: 15),
                Text('1. 定期梳理宠物毛发，减少过敏原的积累', style: TextStyle(fontSize: 16)),
                SizedBox(height: 10),
                Text('2. 保持室内清洁，定期打扫和通风', style: TextStyle(fontSize: 16)),
                SizedBox(height: 10),
                Text('3. 注意饮食健康，增强宠物免疫力', style: TextStyle(fontSize: 16)),
                SizedBox(height: 10),
                Text('4. 避免接触花粉等过敏原', style: TextStyle(fontSize: 16)),
                SizedBox(height: 10),
                Text('5. 如有过敏症状，及时就医', style: TextStyle(fontSize: 16)),
                SizedBox(height: 20),
                Text('过敏症状包括：皮肤瘙痒、打喷嚏、流鼻涕、眼睛红肿等。如果发现宠物出现这些症状，应及时带往宠物医院就诊。', style: TextStyle(fontSize: 16)),
                SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  height: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: NetworkImage('https://picsum.photos/600/300?random=21'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text('预防宠物过敏，从日常生活做起，让您的宠物健康快乐地度过春天！', style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
          SizedBox(height: 30),
          // 互动区域
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  children: [
                    Icon(FontAwesomeIcons.heart.asIconData, size: 24, color: Colors.grey),
                    SizedBox(width: 5),
                    Text('156', style: TextStyle(fontSize: 16)),
                  ],
                ),
                Row(
                  children: [
                    Icon(FontAwesomeIcons.comment.asIconData, size: 24, color: Colors.grey),
                    SizedBox(width: 5),
                    Text('42', style: TextStyle(fontSize: 16)),
                  ],
                ),
                Row(
                  children: [
                    Icon(FontAwesomeIcons.bookmark.asIconData, size: 24, color: Colors.grey),
                    SizedBox(width: 5),
                    Text('收藏', style: TextStyle(fontSize: 16)),
                  ],
                ),
                Row(
                  children: [
                    Icon(FontAwesomeIcons.share.asIconData, size: 24, color: Colors.grey),
                    SizedBox(width: 5),
                    Text('分享', style: TextStyle(fontSize: 16)),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 30),
          // 相关推荐
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('相关推荐', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 15),
                Column(
                  children: List.generate(3, (index) => _buildRelatedArticle()),
                ),
              ],
            ),
          ),
          SizedBox(height: 80), // 为底部导航栏留出空间
        ],
      ),
    );
  }

  Widget _buildRelatedArticle() {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          Container(
            width: 100,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage('https://picsum.photos/200/160?random=30'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('夏季宠物防暑降温指南', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                Text('宠物健康专家', style: TextStyle(fontSize: 12, color: Colors.grey)),
                SizedBox(height: 5),
                Text('2024-05-20', style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}