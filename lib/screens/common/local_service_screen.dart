import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class LocalServiceScreen extends StatelessWidget {
  const LocalServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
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
                  child: Text('本地服务', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
              SizedBox(width: 48), // 为了让标题居中
            ],
          ),
        ),
        // 服务分类
        Container(
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
          ),
          child: GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 10,
              mainAxisSpacing: 15,
              childAspectRatio: 0.8,
            ),
            itemCount: 8,
            itemBuilder: (context, index) {
              return _buildServiceItem(index);
            },
          ),
        ),
        // 推荐服务商
        Expanded(
          child: Container(
            padding: EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('推荐服务商', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 15),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: List.generate(3, (index) => _buildServiceProvider()),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildServiceItem(int index) {
    List<String> services = ['宠物美容', '宠物医疗', '宠物寄养', '宠物训练', '宠物摄影', '宠物殡葬', '宠物托运', '宠物配种'];
    List<IconData> icons = [
      FontAwesomeIcons.scissors.asIconData,
      FontAwesomeIcons.stethoscope.asIconData,
      FontAwesomeIcons.hotel.asIconData,
      FontAwesomeIcons.graduationCap.asIconData,
      FontAwesomeIcons.camera.asIconData,
      FontAwesomeIcons.cross.asIconData,
      FontAwesomeIcons.truck.asIconData,
      FontAwesomeIcons.heart.asIconData,
    ];
    
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.blue.shade100,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Icon(icons[index], color: Colors.blue, size: 30),
        ),
        SizedBox(height: 5),
        Text(services[index], style: TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _buildServiceProvider() {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            spreadRadius: 1,
            blurRadius: 3,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage('https://picsum.photos/200/200?random=70'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('宠物乐园美容中心', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                Row(
                  children: [
                    Icon(FontAwesomeIcons.star.asIconData, size: 14, color: Colors.yellow),
                    Icon(FontAwesomeIcons.star.asIconData, size: 14, color: Colors.yellow),
                    Icon(FontAwesomeIcons.star.asIconData, size: 14, color: Colors.yellow),
                    Icon(FontAwesomeIcons.star.asIconData, size: 14, color: Colors.yellow),
                    Icon(FontAwesomeIcons.star.asIconData, size: 14, color: Colors.grey),
                    SizedBox(width: 5),
                    Text('4.5', style: TextStyle(fontSize: 14)),
                  ],
                ),
                SizedBox(height: 5),
                Text('宠物美容、寄养、训练', style: TextStyle(fontSize: 14, color: Colors.grey)),
                SizedBox(height: 5),
                Text('距离: 1.2km', style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}