import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class ArMapScreen extends StatelessWidget {
  const ArMapScreen({super.key});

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
                  child: Text('AR遛宠地图', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
              SizedBox(width: 48), // 为了让标题居中
            ],
          ),
        ),
        // 内容
        Expanded(
          child: Stack(
            children: [
              // 地图背景
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage('https://picsum.photos/1000/1000?random=60'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // AR按钮
              Positioned(
                bottom: 20,
                left: 20,
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        spreadRadius: 2,
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: Icon(FontAwesomeIcons.camera.asIconData, size: 30, color: Colors.blue),
                ),
              ),
              // 定位按钮
              Positioned(
                bottom: 20,
                right: 20,
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        spreadRadius: 2,
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: Icon(FontAwesomeIcons.locationCrosshairs.asIconData, size: 30, color: Colors.blue),
                ),
              ),
              // 附近宠物点
              Positioned(
                top: 200,
                left: 100,
                child: _buildPetPoint(),
              ),
              Positioned(
                top: 300,
                right: 150,
                child: _buildPetPoint(),
              ),
              Positioned(
                bottom: 200,
                left: 200,
                child: _buildPetPoint(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPetPoint() {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Icon(Icons.pets, color: Colors.white),
    );
  }
}